package sn.smartgym.smartgym221

import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// FlutterFragmentActivity est exigée par local_auth (empreinte digitale).
class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "smartgym/device")
            .setMethodCallHandler { call, result ->
                if (call.method == "info") {
                    result.success(
                        mapOf(
                            "id" to Settings.Secure.getString(
                                contentResolver, Settings.Secure.ANDROID_ID
                            ),
                            "model" to "${Build.MANUFACTURER} ${Build.MODEL}"
                        )
                    )
                } else {
                    result.notImplemented()
                }
            }
    }
}
