package com.iacula.app

import android.os.Bundle
import androidx.activity.enableEdgeToEdge
import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity : FlutterFragmentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        // Draw behind the system bars on every Android version, not only 15+,
        // so the layout matches what SDK 35 enforces. Flutter passes the bar
        // insets to the app through MediaQuery padding.
        enableEdgeToEdge()
        super.onCreate(savedInstanceState)
    }
}
