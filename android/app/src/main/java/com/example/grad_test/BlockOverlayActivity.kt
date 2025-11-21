package com.example.grad_test

import android.app.Activity
import android.os.Bundle
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

class BlockOverlayActivity : Activity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        window.addFlags(
            WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON or
            WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
            WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
        )

        val layout = LinearLayout(this)
        layout.orientation = LinearLayout.VERTICAL
        layout.setPadding(50, 200, 50, 200)

        val text = TextView(this)
        text.text = "This app is blocked."
        text.textSize = 22f

        val btn = Button(this)
        btn.text = "Go Back"
        btn.setOnClickListener { finish() }

        layout.addView(text)
        layout.addView(btn)

        setContentView(layout)
    }

    override fun onBackPressed() {
        // prevent back to blocked app
        finish()
    }
}
