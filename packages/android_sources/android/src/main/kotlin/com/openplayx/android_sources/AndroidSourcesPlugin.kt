package com.openplayx.android_sources

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding

/**
 * Registers the channels media sources depend on. Metadata is collected by
 * WorkManager in an engine of its own, which has the registered plugins but
 * nothing `MainActivity` sets up: a channel missing there made each source
 * that needs it look disconnected.
 */
class AndroidSourcesPlugin : FlutterPlugin, ActivityAware {
    private var access: SourceAccess? = null
    private var network: NetworkPolicy? = null
    private var activity: ActivityPluginBinding? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        access = SourceAccess(binding.applicationContext, binding.binaryMessenger)
        network = NetworkPolicy(binding.applicationContext, binding.binaryMessenger)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        access?.dispose()
        access = null
        network?.dispose()
        network = null
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding
        access?.let {
            it.activity = binding.activity
            binding.addActivityResultListener(it)
        }
    }

    override fun onDetachedFromActivity() {
        access?.let {
            activity?.removeActivityResultListener(it)
            it.activity = null
        }
        activity = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) =
        onAttachedToActivity(binding)

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()
}
