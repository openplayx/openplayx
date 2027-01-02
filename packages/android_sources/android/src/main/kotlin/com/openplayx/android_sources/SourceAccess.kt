package com.openplayx.android_sources

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.io.FileInputStream
import java.io.IOException
import java.nio.ByteBuffer
import java.util.concurrent.Executors

/**
 * Persistent local folder access on Android via Storage Access Framework
 * (`openplayx/source_access`), mirroring iOS `SourceAccess.swift`.
 *
 * Android 11+ Scoped Storage hides other apps' media files from direct
 * `dart:io Directory.list()` calls on `/storage/emulated/0/...` even after a
 * folder picker returns a physical path. Keeping the SAF tree `content://` URI
 * with a persisted read permission lets the app browse directories, scan media,
 * read sidecar subtitles/artwork, and stream arbitrary byte ranges without
 * requesting broad storage permissions.
 */
internal class SourceAccess(
    private val context: Context,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler, PluginRegistry.ActivityResultListener {
    /** Shows the folder picker; null in an engine without a page. */
    var activity: Activity? = null
    private val channel = MethodChannel(messenger, "openplayx/source_access")
    private val worker = Executors.newCachedThreadPool()
    private val mainHandler = Handler(Looper.getMainLooper())
    private var pendingPick: MethodChannel.Result? = null

    init {
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "pickDirectory" -> pickDirectory(result)
            "verifyTree" -> {
                val treeUri = call.arguments as? String
                if (treeUri.isNullOrEmpty()) {
                    result.error("invalid_arguments", "Expected a tree URI string", null)
                    return
                }
                worker.execute {
                    try {
                        verifyTreeUri(Uri.parse(treeUri))
                        postSuccess(result, true)
                    } catch (e: SecurityException) {
                        postDenied(result)
                    } catch (e: Exception) {
                        postError(result, "io_error", e.message ?: "Unable to verify folder")
                    }
                }
            }
            "listChildren" -> {
                val treeUriStr = call.argument<String>("treeUri")
                val docUriStr = call.argument<String>("documentUri")
                if (treeUriStr.isNullOrEmpty()) {
                    result.error("invalid_arguments", "Expected treeUri", null)
                    return
                }
                worker.execute {
                    try {
                        val entries = listChildrenSync(Uri.parse(treeUriStr), docUriStr)
                        postSuccess(result, entries)
                    } catch (e: SecurityException) {
                        postDenied(result)
                    } catch (e: IllegalArgumentException) {
                        postError(result, "notFound", e.message ?: "Folder not found")
                    } catch (e: Exception) {
                        postError(result, "io_error", e.message ?: "Unable to list folder")
                    }
                }
            }
            "statDocument" -> {
                val uriStr = call.arguments as? String
                if (uriStr.isNullOrEmpty()) {
                    result.error("invalid_arguments", "Expected a document URI string", null)
                    return
                }
                worker.execute {
                    try {
                        val stat = statDocumentSync(Uri.parse(uriStr))
                        postSuccess(result, stat)
                    } catch (e: SecurityException) {
                        postDenied(result)
                    } catch (e: IllegalArgumentException) {
                        postError(result, "notFound", e.message ?: "Document not found")
                    } catch (e: Exception) {
                        postError(result, "io_error", e.message ?: "Unable to inspect document")
                    }
                }
            }
            "readRange" -> {
                val uriStr = call.argument<String>("uri")
                val offset = call.argument<Number>("offset")?.toLong()
                val length = call.argument<Number>("length")?.toInt()
                if (uriStr.isNullOrEmpty() || offset == null || length == null || offset < 0 || length < 0) {
                    result.error("invalid_arguments", "Expected uri, non-negative offset and length", null)
                    return
                }
                if (length > MAX_READ_BYTES) {
                    result.error("invalid_arguments", "Requested read exceeds limit", null)
                    return
                }
                worker.execute {
                    try {
                        val bytes = readRangeSync(Uri.parse(uriStr), offset, length)
                        postSuccess(result, bytes)
                    } catch (e: SecurityException) {
                        postDenied(result)
                    } catch (e: Exception) {
                        postError(result, "io_error", e.message ?: "Unable to read document")
                    }
                }
            }
            "releaseAll" -> result.success(null)
            else -> result.notImplemented()
        }
    }

    private fun pickDirectory(result: MethodChannel.Result) {
        val activity = activity
        if (activity == null) {
            result.error("picker_unavailable", "Choosing a folder needs an open page", null)
            return
        }
        if (pendingPick != null) {
            result.error("busy", "A folder selection is already in progress", null)
            return
        }
        pendingPick = result
        try {
            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
                addFlags(
                    Intent.FLAG_GRANT_READ_URI_PERMISSION or
                        Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION or
                        Intent.FLAG_GRANT_PREFIX_URI_PERMISSION,
                )
            }
            if (onlyStubsHandle(intent)) {
                pendingPick = null
                result.error("picker_unavailable", "This system has no folder picker", null)
                return
            }
            activity.startActivityForResult(intent, PICK_DIRECTORY)
        } catch (e: Exception) {
            pendingPick = null
            result.error("picker_unavailable", "Unable to open folder picker", null)
        }
    }

    /**
     * Android TV without a file manager answers the picker intent with a
     * placeholder (`com.android.tv.frameworkpackagestubs`) that reports
     * "cancelled" at once. When nothing is listed the
     * intent is still started: the system says by itself that it cannot open.
     */
    private fun onlyStubsHandle(intent: Intent): Boolean {
        val handlers = context.packageManager.queryIntentActivities(intent, 0)
        return handlers.isNotEmpty() &&
            handlers.all { it.activityInfo.packageName.endsWith(".frameworkpackagestubs") }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != PICK_DIRECTORY) return false
        val result = pendingPick ?: return true
        pendingPick = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return true
        }
        try {
            val flags = (data.flags and Intent.FLAG_GRANT_READ_URI_PERMISSION)
                .let { if (it == 0) Intent.FLAG_GRANT_READ_URI_PERMISSION else it }
            context.contentResolver.takePersistableUriPermission(uri, flags)
        } catch (_: SecurityException) {
            // Some providers do not support persistable grants; session read still works
            // until the app restarts, and verifyTree will catch revocation later.
        }
        result.success(uri.toString())
        return true
    }

    private fun verifyTreeUri(treeUri: Uri) {
        val docId = DocumentsContract.getTreeDocumentId(treeUri)
        val rootDocUri = DocumentsContract.buildDocumentUriUsingTree(treeUri, docId)
        val cursor = context.contentResolver.query(
            rootDocUri,
            arrayOf(DocumentsContract.Document.COLUMN_DOCUMENT_ID),
            null,
            null,
            null,
        ) ?: throw SecurityException("Permission denied for tree URI")
        cursor.use {
            if (!it.moveToFirst()) {
                throw IllegalArgumentException("Folder does not exist")
            }
        }
    }

    private fun listChildrenSync(treeUri: Uri, documentUriStr: String?): List<Map<String, Any?>> {
        val parentDocId = if (documentUriStr.isNullOrEmpty() || documentUriStr == treeUri.toString()) {
            DocumentsContract.getTreeDocumentId(treeUri)
        } else {
            val parsed = Uri.parse(documentUriStr)
            if (DocumentsContract.isDocumentUri(context, parsed)) {
                DocumentsContract.getDocumentId(parsed)
            } else {
                DocumentsContract.getTreeDocumentId(parsed)
            }
        }
        val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(treeUri, parentDocId)
        val projection = arrayOf(
            DocumentsContract.Document.COLUMN_DOCUMENT_ID,
            DocumentsContract.Document.COLUMN_DISPLAY_NAME,
            DocumentsContract.Document.COLUMN_MIME_TYPE,
            DocumentsContract.Document.COLUMN_SIZE,
        )
        val cursor = context.contentResolver.query(childrenUri, projection, null, null, null)
            ?: throw SecurityException("Unable to query folder children")
        val entries = ArrayList<Map<String, Any?>>()
        cursor.use { c ->
            val idIdx = c.getColumnIndex(DocumentsContract.Document.COLUMN_DOCUMENT_ID)
            val nameIdx = c.getColumnIndex(DocumentsContract.Document.COLUMN_DISPLAY_NAME)
            val mimeIdx = c.getColumnIndex(DocumentsContract.Document.COLUMN_MIME_TYPE)
            val sizeIdx = c.getColumnIndex(DocumentsContract.Document.COLUMN_SIZE)
            while (c.moveToNext()) {
                if (idIdx < 0) continue
                val childDocId = c.getString(idIdx) ?: continue
                val name = if (nameIdx >= 0) c.getString(nameIdx) else null
                if (name.isNullOrEmpty()) continue
                val mime = if (mimeIdx >= 0) c.getString(mimeIdx) else null
                val isFolder = mime == DocumentsContract.Document.MIME_TYPE_DIR
                val size: Long? = if (!isFolder && sizeIdx >= 0 && !c.isNull(sizeIdx)) {
                    c.getLong(sizeIdx)
                } else {
                    null
                }
                val childUri = DocumentsContract.buildDocumentUriUsingTree(treeUri, childDocId)
                entries.add(
                    mapOf(
                        "id" to childUri.toString(),
                        "docId" to childDocId,
                        "name" to name,
                        "isFolder" to isFolder,
                        "size" to size,
                    ),
                )
            }
        }
        return entries
    }

    private fun statDocumentSync(docUri: Uri): Map<String, Any?> {
        val projection = arrayOf(
            DocumentsContract.Document.COLUMN_DISPLAY_NAME,
            DocumentsContract.Document.COLUMN_MIME_TYPE,
            DocumentsContract.Document.COLUMN_SIZE,
        )
        val cursor = context.contentResolver.query(docUri, projection, null, null, null)
            ?: throw SecurityException("Unable to inspect document")
        cursor.use { c ->
            if (!c.moveToFirst()) {
                throw IllegalArgumentException("Document not found")
            }
            val nameIdx = c.getColumnIndex(DocumentsContract.Document.COLUMN_DISPLAY_NAME)
            val mimeIdx = c.getColumnIndex(DocumentsContract.Document.COLUMN_MIME_TYPE)
            val sizeIdx = c.getColumnIndex(DocumentsContract.Document.COLUMN_SIZE)
            val name = (if (nameIdx >= 0) c.getString(nameIdx) else null) ?: "media"
            val mime = if (mimeIdx >= 0) c.getString(mimeIdx) else null
            val isFolder = mime == DocumentsContract.Document.MIME_TYPE_DIR
            var size: Long? = if (!isFolder && sizeIdx >= 0 && !c.isNull(sizeIdx)) {
                c.getLong(sizeIdx)
            } else {
                null
            }
            if (!isFolder && (size == null || size < 0)) {
                size = context.contentResolver.openFileDescriptor(docUri, "r")?.use { pfd ->
                    pfd.statSize.takeIf { it >= 0 }
                }
            }
            return mapOf(
                "name" to name,
                "isFolder" to isFolder,
                "size" to size,
            )
        }
    }

    private fun readRangeSync(docUri: Uri, offset: Long, length: Int): ByteArray {
        if (length == 0) return ByteArray(0)
        // Prefer positional FileChannel read for O(1) seeking on large videos.
        try {
            context.contentResolver.openFileDescriptor(docUri, "r")?.use { pfd ->
                FileInputStream(pfd.fileDescriptor).use { fis ->
                    val channel = fis.channel
                    val buffer = ByteBuffer.allocate(length)
                    var pos = offset
                    while (buffer.hasRemaining()) {
                        val read = channel.read(buffer, pos)
                        if (read <= 0) break
                        pos += read
                    }
                    val total = buffer.position()
                    return if (total == length) {
                        buffer.array()
                    } else {
                        buffer.array().copyOf(total)
                    }
                }
            }
        } catch (_: IOException) {
            // Fall through to stream-based skip for non-seekable document providers.
        }
        val input = context.contentResolver.openInputStream(docUri)
            ?: throw IOException("Unable to open document stream")
        input.use { stream ->
            var toSkip = offset
            while (toSkip > 0) {
                val skipped = stream.skip(toSkip)
                if (skipped <= 0) {
                    if (stream.read() == -1) return ByteArray(0)
                    toSkip -= 1
                } else {
                    toSkip -= skipped
                }
            }
            val out = ByteArray(length)
            var total = 0
            while (total < length) {
                val read = stream.read(out, total, length - total)
                if (read <= 0) break
                total += read
            }
            return if (total == length) out else out.copyOf(total)
        }
    }

    private fun postSuccess(result: MethodChannel.Result, value: Any?) {
        mainHandler.post { result.success(value) }
    }

    private fun postDenied(result: MethodChannel.Result) {
        mainHandler.post {
            result.error("permissionDenied", "Please select the folder again to restore access.", null)
        }
    }

    private fun postError(result: MethodChannel.Result, code: String, message: String) {
        mainHandler.post { result.error(code, message, null) }
    }

    fun dispose() {
        channel.setMethodCallHandler(null)
        pendingPick = null
        worker.shutdown()
    }

    companion object {
        private const val PICK_DIRECTORY = 4702
        private const val MAX_READ_BYTES = 2 * 1024 * 1024
    }
}
