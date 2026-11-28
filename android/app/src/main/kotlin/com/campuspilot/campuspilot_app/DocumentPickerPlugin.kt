package com.campuspilot.campuspilot_app

import android.app.Activity
import android.content.ContentResolver
import android.content.Intent
import android.database.Cursor
import android.net.Uri
import android.os.Environment
import android.provider.DocumentsContract
import android.provider.DocumentsContract.Document
import android.provider.OpenableColumns
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream

/**
 * Storage Access Framework bridge.
 *
 * Provides a document picker that starts in Downloads, a folder-grant picker
 * with persisted URI permission, a browser for the granted folder, and a
 * helper that copies selected content:// URIs into the app cache.
 *
 * No MANAGE_EXTERNAL_STORAGE is used: access stays inside what the user grants.
 */
class DocumentPickerPlugin(private val activity: Activity) :
    MethodChannel.MethodCallHandler {

    companion object {
        private const val CHANNEL = "campuspilot/document_picker"
        private const val REQUEST_DOCUMENTS = 9002
        private const val REQUEST_FOLDER = 9003
        private const val DOCUMENTS_AUTHORITY = "com.android.externalstorage.documents"
        private const val DOWNLOADS_DOCUMENT_ID = "primary:Download"
        private const val TAKE_FLAGS =
            Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
    }

    private var pendingResult: MethodChannel.Result? = null
    private var pendingKind: String? = null

    fun register(messenger: BinaryMessenger) {
        MethodChannel(messenger, CHANNEL).setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "pickDocuments" -> launchDocumentsPicker(result)
            "pickFolder" -> launchFolderPicker(result)
            "listFolder" -> listFolder(call, result)
            "copyDocuments" -> copyDocuments(call, result)
            "storageRoots" -> storageRoots(result)
            else -> result.notImplemented()
        }
    }

    private fun launchDocumentsPicker(result: MethodChannel.Result) {
        pendingResult = result
        pendingKind = "documents"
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
                // Provider does not expose Downloads; the picker still works.
            }
        }
        activity.startActivityForResult(intent, REQUEST_DOCUMENTS)
    }

    private fun launchFolderPicker(result: MethodChannel.Result) {
        pendingResult = result
        pendingKind = "folder"
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
            addFlags(TAKE_FLAGS)
            try {
                putExtra(
                    DocumentsContract.EXTRA_INITIAL_URI,
                    DocumentsContract.buildDocumentUri(
                        DOCUMENTS_AUTHORITY,
                        DOWNLOADS_DOCUMENT_ID,
                    ),
                )
            } catch (_: Exception) {
                // Ignore; user can browse to the desired folder.
            }
        }
        activity.startActivityForResult(intent, REQUEST_FOLDER)
    }

    private fun listFolder(call: MethodCall, result: MethodChannel.Result) {
        val treeUriString = call.argument<String>("treeUri")
        if (treeUriString.isNullOrEmpty()) {
            result.error("invalid_argument", "treeUri is required", null)
            return
        }
        try {
            val treeUri = Uri.parse(treeUriString)
            val parentId = call.argument<String>("parentId")
                ?.takeIf { it.isNotEmpty() }
                ?: DocumentsContract.getTreeDocumentId(treeUri)
            val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(
                treeUri,
                parentId,
            )
            val projection = arrayOf(
                Document.COLUMN_DOCUMENT_ID,
                Document.COLUMN_DISPLAY_NAME,
                Document.COLUMN_MIME_TYPE,
                Document.COLUMN_SIZE,
                Document.COLUMN_LAST_MODIFIED,
            )
            val entries = mutableListOf<Map<String, Any?>>()
            activity.contentResolver.query(
                childrenUri,
                projection,
                null,
                null,
                "${Document.COLUMN_DISPLAY_NAME} ASC",
            )?.use { cursor: Cursor ->
                val idIndex = cursor.getColumnIndex(Document.COLUMN_DOCUMENT_ID)
                val nameIndex = cursor.getColumnIndex(Document.COLUMN_DISPLAY_NAME)
                val mimeIndex = cursor.getColumnIndex(Document.COLUMN_MIME_TYPE)
                val sizeIndex = cursor.getColumnIndex(Document.COLUMN_SIZE)
                val modifiedIndex = cursor.getColumnIndex(Document.COLUMN_LAST_MODIFIED)
                while (cursor.moveToNext()) {
                    val id = cursor.getString(idIndex)
                    entries.add(
                        mapOf(
                            "id" to id,
                            "name" to cursor.getString(nameIndex),
                            "uri" to DocumentsContract
                                .buildDocumentUriUsingTree(treeUri, id)
                                .toString(),
                            "isDirectory" to (
                                cursor.getString(mimeIndex) == Document.MIME_TYPE_DIR
                                ),
                            "size" to (
                                if (sizeIndex >= 0 && !cursor.isNull(sizeIndex))
                                    cursor.getLong(sizeIndex)
                                else 0L
                                ),
                            "modifiedTime" to (
                                if (modifiedIndex >= 0 && !cursor.isNull(modifiedIndex))
                                    cursor.getLong(modifiedIndex)
                                else 0L
                                ),
                            "mimeType" to (
                                if (mimeIndex >= 0) cursor.getString(mimeIndex) else null
                                ),
                        ),
                    )
                }
            }
            result.success(entries)
        } catch (security: SecurityException) {
            result.error("permission_denied", security.message ?: "Access denied", null)
        } catch (e: Exception) {
            result.error("io_error", e.message ?: "Could not list folder", null)
        }
    }

    @Suppress("DEPRECATION")
    private fun storageRoots(result: MethodChannel.Result) {
        val roots = linkedMapOf<String, String>()
        fun add(label: String, type: String?) {
            try {
                val dir = if (type == null) {
                    Environment.getExternalStorageDirectory()
                } else {
                    Environment.getExternalStoragePublicDirectory(type)
                }
                if (dir.exists()) roots[label] = dir.absolutePath
            } catch (_: Exception) {
                // Root not available on this device.
            }
        }
        add("Internal storage", null)
        add("Download", Environment.DIRECTORY_DOWNLOADS)
        add("Documents", Environment.DIRECTORY_DOCUMENTS)
        add("Pictures", Environment.DIRECTORY_PICTURES)
        add("DCIM", Environment.DIRECTORY_DCIM)
        add("Music", Environment.DIRECTORY_MUSIC)
        add("Movies", Environment.DIRECTORY_MOVIES)
        result.success(roots)
    }

    private fun copyDocuments(call: MethodCall, result: MethodChannel.Result) {
        @Suppress("UNCHECKED_CAST")
        val uris = call.arguments as? List<String>
        if (uris == null) {
            result.error("invalid_argument", "uri list is required", null)
            return
        }
        try {
            val paths = uris.mapIndexedNotNull { index, uriString ->
                copyUriToCache(Uri.parse(uriString), index)
            }
            result.success(paths)
        } catch (e: Exception) {
            result.error("io_error", e.message ?: "Could not copy files", null)
        }
    }

    /** Returns true when this plugin consumed the activity result. */
    fun handleActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST_DOCUMENTS && requestCode != REQUEST_FOLDER) return false
        val result = pendingResult ?: return true
        pendingResult = null

        if (resultCode != Activity.RESULT_OK || data == null) {
            result.success(if (requestCode == REQUEST_FOLDER) null else emptyList<String>())
            pendingKind = null
            return true
        }

        if (requestCode == REQUEST_FOLDER) {
            val treeUri = data.data ?: run {
                result.success(null)
                pendingKind = null
                return true
            }
            try {
                activity.contentResolver.takePersistableUriPermission(treeUri, TAKE_FLAGS)
            } catch (_: SecurityException) {
                // Some providers do not allow persistable grants; browsing still
                // works for this session.
            }
            result.success(treeUri.toString())
            pendingKind = null
            return true
        }

        val uris = mutableListOf<Uri>()
        data.clipData?.let { clip ->
            for (index in 0 until clip.itemCount) uris.add(clip.getItemAt(index).uri)
        } ?: data.data?.let { uris.add(it) }

        val paths = uris.mapIndexedNotNull { index, uri ->
            try {
                copyUriToCache(uri, index)
            } catch (_: Exception) {
                null
            }
        }
        result.success(paths)
        pendingKind = null
        return true
    }

    private fun copyUriToCache(uri: Uri, index: Int): String? {
        val resolver: ContentResolver = activity.contentResolver
        val displayName = queryDisplayName(resolver, uri) ?: "file_$index"
        val safeName = displayName.replace(Regex("[^A-Za-z0-9._-]"), "_")
        val target = File(
            activity.cacheDir,
            "picked_${System.currentTimeMillis()}_${index}_$safeName",
        )
        resolver.openInputStream(uri)?.use { input ->
            FileOutputStream(target).use { output -> input.copyTo(output) }
        } ?: return null
        return target.absolutePath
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
            if (it.moveToFirst()) {
                it.getString(it.getColumnIndexOrThrow(OpenableColumns.DISPLAY_NAME))
            } else null
        }
    }
}
