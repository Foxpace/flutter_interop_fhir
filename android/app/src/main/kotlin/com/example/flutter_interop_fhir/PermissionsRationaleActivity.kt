package com.example.flutter_interop_fhir

import android.os.Bundle
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import androidx.activity.ComponentActivity

class PermissionsRationaleActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val padding = (24 * resources.displayMetrics.density).toInt()

        val titleView = TextView(this).apply {
            text = "Health Connect permission usage"
            textSize = 22f
        }

        val bodyView = TextView(this).apply {
            text = "This demo reads FHIR R4 Patient, laboratory, and vital-sign records from Health Connect to display them in the app through the JNI integration."
            textSize = 16f
        }

        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(padding, padding, padding, padding)
            addView(titleView)
            addView(bodyView)
        }

        setContentView(ScrollView(this).apply { addView(container) })
    }
}