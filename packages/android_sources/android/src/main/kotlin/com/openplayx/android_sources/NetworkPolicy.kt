package com.openplayx.android_sources

import android.content.Context
import android.net.ConnectivityManager
import android.net.LinkProperties
import android.net.Network
import android.net.NetworkCapabilities
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** Network changes and the cellular check (`openplayx/network_policy`). */
internal class NetworkPolicy(context: Context, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "openplayx/network_policy")
    private val connectivity =
        context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
    private val mainHandler = Handler(Looper.getMainLooper())
    private var disposed = false

    private val callback = object : ConnectivityManager.NetworkCallback() {
        private fun changed() {
            mainHandler.post { if (!disposed) channel.invokeMethod("networkChanged", null) }
        }

        override fun onAvailable(network: Network) = changed()

        override fun onLost(network: Network) = changed()

        override fun onLinkPropertiesChanged(network: Network, properties: LinkProperties) = changed()
    }

    init {
        channel.setMethodCallHandler { call, result ->
            if (call.method != "usingCellular") {
                result.notImplemented()
            } else {
                val caps = connectivity.getNetworkCapabilities(connectivity.activeNetwork)
                if (caps == null || (caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN) &&
                        !caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) &&
                        !caps.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR) &&
                        !caps.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET))
                ) {
                    result.error("network_unknown", "Unable to determine the active network", null)
                } else {
                    result.success(caps.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR))
                }
            }
        }
        connectivity.registerDefaultNetworkCallback(callback)
    }

    fun dispose() {
        disposed = true
        connectivity.unregisterNetworkCallback(callback)
        channel.setMethodCallHandler(null)
    }
}
