package com.example.grad_test

import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MethodChannelHelper(flutterEngine: FlutterEngine) {

    private val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "focus_mvp_channel")

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "blockApp" -> {
                    val pkg = call.argument<String>("package")
                    // You can trigger blocking manually if needed
                    result.success("Blocking $pkg triggered.")
                }
                else -> result.notImplemented()
            }
        }
    }
}
