package com.campuspilot.campuspilot_app

import android.app.Activity
import android.content.ContentResolver
import android.content.Intent
import android.database.Cursor
import android.net.Uri
import android.provider.DocumentsContract
import android.provider.OpenableColumns
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream

/**
 * Opens the Android Storage Access Framework picker directly in Downloads.
 *
 * `file_picker` does not expose EXTRA_INITIAL_URI for picking, which made the
 * system picker open on an empty "Recent" view.
 */
class DocumentPickerPlugin(private val activity: Activity) :
    MethodChannel.MethodCallHandler {

    companion object {
        private const val CHANNEL = "campuspilot/document_picker"
        private const val REQUEST_CODE = 9002
        private const val DOCUMENTS_AUTHORITY = "com.android.externalstorage.documents"
        private const val DOWNLOADS_DOCUMENT_ID = "primary:Download"
    }

    private var pendingResult: MethodChannel.Result? = null

    fun register(messenger: BinaryMessenger) {
        MethodChannel(messenger, CHANNEL).setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method != "pickDocuments") {
            result.notImplemented()
            return
        }

        pendingResult = result
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            try {
                putExtra(
                    DocumentsContract.EXTRA_INITIAL_URI,
                    DocumentsContract.buildDocumentUri(
                        DOCUMENTS_AUTHORITY,
                        DOWNLOADS_DOCUMENT_ID,
                    ),
                )
            } catch (_: Exception) {
                // Some devices do not expose a Downloads document root; the
                // picker still works, it simply starts on Recent.
            }
        }
        activity.startActivityForResult(intent, REQUEST_CODE)
    }

    /** Returns true when this plugin consumed the activity result. */
    fun handleActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST_CODE) return false
        val result = pendingResult ?: return true
        pendingResult = null

        if (resultCode != Activity.RESULT_OK || data == null) {
            result.success(emptyList<String>())
            return true
        }

        val uris = mutableListOf<Uri>()
        data.clipData?.let { clip ->
            for (index in 0 until clip.itemCount) uris.add(clip.getItemAt(index).uri)
        } ?: data.data?.let { uris.add(it) }

        val paths = mutableListOf<String>()
        val resolver = activity.contentResolver
        val stamp = System.currentTimeMillis()
        for ((index, uri) in uris.withIndex()) {
            val displayName = queryDisplayName(resolver, uri) ?: "file_$index"
            val safeName = displayName.replace(Regex("[^A-Za-z0-9._-]"), "_")
            val target = File(
                activity.cacheDir,
                "picked_${stamp}_${index}_$safeName",
            )
            try {
                resolver.openInputStream(uri)?.use { input ->
                    FileOutputStream(target).use { output -> input.copyTo(output) }
                }
                paths.add(target.absolutePath)
            } catch (_: Exception) {
                // Skip files that cannot be read rather than failing the batch.
            }
        }

        result.success(paths)
        return true
    }

    private fun queryDisplayName(resolver: ContentResolver, uri: Uri): String? {
        val cursor: Cursor? = resolver.query(
            uri,
            arrayOf(OpenableColumns.DISPLAY_NAME),
            null,
            null,
            null,
        )
        return cursor?.use {
            if (it.moveToFirst()) it.getString(it.getColumnIndexOrThrow(OpenableColumns.DISPLAY_NAME))
            else null
        }
    }
}
