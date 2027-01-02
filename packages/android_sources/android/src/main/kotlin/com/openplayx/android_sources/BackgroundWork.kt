package com.openplayx.android_sources

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import androidx.concurrent.futures.CallbackToFutureAdapter
import androidx.startup.Initializer
import androidx.work.Configuration
import androidx.work.ListenableWorker
import androidx.work.WorkManager
import androidx.work.WorkerFactory
import androidx.work.WorkerParameters
import com.google.common.util.concurrent.ListenableFuture

/** Work in the background, one Flutter engine at a time, see [EngineQueue]. */
internal object BackgroundWork {
    val handler = Handler(Looper.getMainLooper())
    val queue = EngineQueue { delay, block -> handler.postDelayed(block, delay) }
}

/**
 * Replaces the initializer of WorkManager in the manifest of the App. The
 * factory sees every task, also those an older version of the App registered.
 */
class BackgroundWorkInitializer : Initializer<WorkManager> {
    override fun create(context: Context): WorkManager {
        WorkManager.initialize(
            context,
            Configuration.Builder().setWorkerFactory(QueuedWorkerFactory()).build(),
        )
        return WorkManager.getInstance(context)
    }

    override fun dependencies() = emptyList<Class<out Initializer<*>>>()
}

private class QueuedWorkerFactory : WorkerFactory() {
    override fun createWorker(
        appContext: Context,
        workerClassName: String,
        workerParameters: WorkerParameters,
    ): ListenableWorker? {
        if (workerClassName != FLUTTER_WORKER) return null
        // As WorkManager does it. This package does not depend on the plugin.
        val worker = Class.forName(workerClassName)
            .asSubclass(ListenableWorker::class.java)
            .getDeclaredConstructor(Context::class.java, WorkerParameters::class.java)
            .newInstance(appContext, workerParameters)
        return QueuedWorker(appContext, workerParameters, worker)
    }

    private companion object {
        /** Of the workmanager plugin. It starts an engine for each task. */
        const val FLUTTER_WORKER = "dev.fluttercommunity.workmanager.BackgroundWorker"
    }
}

/** Starts [worker] when its turn comes and passes on its result. */
private class QueuedWorker(
    context: Context,
    parameters: WorkerParameters,
    private val worker: ListenableWorker,
) : ListenableWorker(context, parameters), EngineQueue.Task {
    private lateinit var completer: CallbackToFutureAdapter.Completer<Result>

    /** An upload is short, a batch of metadata can take minutes. */
    override val urgent = parameters.inputData.getString(TASK_KEY) == UPLOAD_TASK

    override fun startWork(): ListenableFuture<Result> =
        CallbackToFutureAdapter.getFuture {
            completer = it
            BackgroundWork.handler.post {
                if (!isStopped) BackgroundWork.queue.add(this)
            }
            "QueuedWorker"
        }

    override fun start() {
        try {
            val result = worker.startWork()
            result.addListener({
                try {
                    completer.set(result.get())
                } catch (error: Exception) {
                    completer.setException(error)
                }
                BackgroundWork.queue.end(this)
            }, { BackgroundWork.handler.post(it) })
        } catch (error: Exception) {
            completer.setException(error)
            BackgroundWork.queue.end(this)
        }
    }

    override fun onStopped() {
        BackgroundWork.handler.post { BackgroundWork.queue.stop(this) }
    }

    // WorkManager only stops the worker it knows, which is this one.
    @SuppressLint("RestrictedApi")
    override fun stop() = worker.stop(stopReason)

    private companion object {
        const val TASK_KEY = "dev.fluttercommunity.workmanager.DART_TASK"
        const val UPLOAD_TASK = "openplayx.space.upload"
    }
}
