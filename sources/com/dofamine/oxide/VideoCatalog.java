package com.dofamine.oxide;

import android.content.ContentUris;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.media.MediaScannerConnection;
import android.media.ThumbnailUtils;
import android.net.Uri;
import android.os.Build;
import android.provider.MediaStore;
import android.util.Size;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
final class VideoCatalog {

    static final class Clip {
        final long date;
        final long duration;
        final File file;
        final String name;
        final long size;
        final Uri uri;

        Clip(Uri uri, String str, long j, long j2, long j3, File file) {
            this.uri = uri;
            this.name = str;
            this.size = j;
            this.duration = j2;
            this.date = j3;
            this.file = file;
        }
    }

    VideoCatalog() {
    }

    static List<Clip> list(Context context) throws IOException {
        ArrayList arrayList = new ArrayList();
        if (Build.VERSION.SDK_INT >= 29) {
            Cursor cursorQuery = context.getContentResolver().query(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, new String[]{"_id", "_display_name", "_size", "duration", "date_added"}, "relative_path=? AND _display_name LIKE ? AND is_pending=0 AND owner_package_name=?", new String[]{"Movies/Dofamine/", "Dofamine_%", context.getPackageName()}, "date_added DESC");
            if (cursorQuery != null) {
                while (cursorQuery.moveToNext() && arrayList.size() < 200) {
                    try {
                        String string = cursorQuery.getString(1);
                        if (string.matches("Dofamine_[0-9_]+\\.mp4")) {
                            arrayList.add(new Clip(ContentUris.withAppendedId(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, cursorQuery.getLong(0)), string, cursorQuery.getLong(2), cursorQuery.getLong(3), cursorQuery.getLong(4) * 1000, null));
                        }
                    } catch (Throwable th) {
                        if (cursorQuery == null) {
                            throw th;
                        }
                        try {
                            cursorQuery.close();
                            throw th;
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                            throw th;
                        }
                    }
                }
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        } else {
            File canonicalFile = RecordedVideoProvider.directory().getCanonicalFile();
            File[] fileArrListFiles = canonicalFile.listFiles();
            if (fileArrListFiles == null) {
                return arrayList;
            }
            Arrays.sort(fileArrListFiles, new Comparator() { // from class: com.dofamine.oxide.VideoCatalog$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return Long.compare(((File) obj2).lastModified(), ((File) obj).lastModified());
                }
            });
            String string2 = context.getSharedPreferences("recording", 0).getString("pending_path", "");
            for (File file : fileArrListFiles) {
                if (arrayList.size() >= 200) {
                    break;
                }
                if (file.getName().matches("Dofamine_[0-9_]+\\.mp4") && file.isFile() && !Files.isSymbolicLink(file.toPath()) && canonicalFile.equals(file.getCanonicalFile().getParentFile()) && !file.getAbsolutePath().equals(string2)) {
                    arrayList.add(new Clip(RecordedVideoProvider.uri(file), file.getName(), file.length(), 0L, file.lastModified(), file));
                }
            }
        }
        return arrayList;
    }

    static Bitmap thumbnail(Context context, Clip clip) {
        if (clip.file != null) {
            return ThumbnailUtils.createVideoThumbnail(clip.file.getAbsolutePath(), 1);
        }
        try {
            return context.getContentResolver().loadThumbnail(clip.uri, new Size(320, 180), null);
        } catch (IOException | RuntimeException e) {
            return null;
        }
    }

    static void delete(Context context, Clip clip) throws IOException {
        if (ScreenRecordService.SESSION.busy()) {
            throw new IOException("Stop recording before deleting videos");
        }
        if (clip.file != null) {
            File canonicalFile = RecordedVideoProvider.directory().getCanonicalFile();
            File canonicalFile2 = clip.file.getCanonicalFile();
            if (Files.isSymbolicLink(clip.file.toPath()) || !canonicalFile2.equals(clip.file.getAbsoluteFile()) || !canonicalFile.equals(canonicalFile2.getParentFile()) || !canonicalFile2.getName().matches("Dofamine_[0-9_]+\\.mp4") || !canonicalFile2.delete()) {
                throw new IOException("Cannot delete recording");
            }
            MediaScannerConnection.scanFile(context, new String[]{canonicalFile2.getAbsolutePath()}, null, null);
        } else if (context.getContentResolver().delete(clip.uri, "_display_name=? AND relative_path=? AND owner_package_name=? AND is_pending=0", new String[]{clip.name, "Movies/Dofamine/", context.getPackageName()}) != 1) {
            throw new IOException("Recording not found or cannot be deleted");
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences("recording", 0);
        if (clip.uri.toString().equals(sharedPreferences.getString("last_uri", ""))) {
            sharedPreferences.edit().remove("last_uri").apply();
        }
    }
}
