package com.example.grad_test

import android.accessibilityservice.AccessibilityService
import android.content.Context
import android.content.SharedPreferences
import android.graphics.PixelFormat
import android.graphics.Color
import android.util.Log
import android.view.Gravity
import android.view.WindowManager
import android.view.accessibility.AccessibilityEvent
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import org.json.JSONArray

class MyAccessibilityService : AccessibilityService() {

    private var overlayShown = false
    private var overlayLayout: LinearLayout? = null

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event == null || event.eventType != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) return

        val pkgName = event.packageName?.toString() ?: return

        // 🔍 Log which package is currently open
        Log.d("MyService", "Package detected: $pkgName")

        // ✅ Hardcoded temporary test: block Telegram directly
        if (pkgName == "org.telegram.messenger") {
            Log.d("MyService", "Blocking Telegram detected app.")
            showBlockOverlay()
            return
        }

        // 🧠 Otherwise use stored blocked apps (if any)
        val blockedApps = getBlockedApps()
        if (blockedApps.contains(pkgName)) {
            Log.d("MyService", "Blocking from prefs: $pkgName")
            showBlockOverlay()
        } else {
            removeOverlay()
        }
    }

    private fun showBlockOverlay() {
        if (overlayShown) return
        overlayShown = true

        val wm = getSystemService(Context.WINDOW_SERVICE) as WindowManager

        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                    WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL or
                    WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        )
        params.gravity = Gravity.CENTER

        val layout = LinearLayout(this)
        layout.orientation = LinearLayout.VERTICAL
        layout.setBackgroundColor(Color.argb(220, 0, 0, 0))
        layout.setPadding(100, 300, 100, 300)
        layout.gravity = Gravity.CENTER

        val text = TextView(this)
        text.text = "🚫 This app is blocked."
        text.setTextColor(Color.WHITE)
        text.textSize = 22f

        val btn = Button(this)
        btn.text = "Go Back"
        btn.setOnClickListener {
            removeOverlay()
            performGlobalAction(GLOBAL_ACTION_HOME)
        }

        layout.addView(text)
        layout.addView(btn)

        try {
            wm.addView(layout, params)
            overlayLayout = layout
        } catch (e: Exception) {
            Log.e("MyService", "Failed to show overlay: ${e.message}")
        }
    }

    private fun removeOverlay() {
        if (!overlayShown) return
        overlayShown = false
        val wm = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        try {
            overlayLayout?.let {
                wm.removeView(it)
                overlayLayout = null
            }
        } catch (e: Exception) {
            Log.e("MyService", "Failed to remove overlay: ${e.message}")
        }
    }

    private fun getBlockedApps(): List<String> {
        val prefs: SharedPreferences =
            getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
        val blockedJson = prefs.getString("flutter.blocked_apps", "[]")
        val arr = JSONArray(blockedJson)
        val list = mutableListOf<String>()
        for (i in 0 until arr.length()) list.add(arr.getString(i))
        return list
    }

    override fun onInterrupt() {}

    override fun onDestroy() {
        super.onDestroy()
        removeOverlay()
    }
}
