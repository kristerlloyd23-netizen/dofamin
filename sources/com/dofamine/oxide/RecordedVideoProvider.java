package com.dofamine.oxide;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public final class RecordedVideoProvider extends ContentProvider {
    static File directory() {
        return new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MOVIES), "Dofamine");
    }

    static Uri uri(File file) {
        return new Uri.Builder().scheme("content").authority("top.niunaijun.blackboxa64.importer.recordings").appendPath("clips").appendPath(file.getName()).build();
    }

    private File resolve(Uri uri) throws FileNotFoundException {
        if (!"top.niunaijun.blackboxa64.importer.recordings".equals(uri.getAuthority()) || uri.getPathSegments().size() != 2 || !"clips".equals(uri.getPathSegments().get(0))) {
            throw new FileNotFoundException("Invalid recording URI");
        }
        String lastPathSegment = uri.getLastPathSegment();
        if (lastPathSegment == null || !lastPathSegment.matches("Dofamine_[0-9_]+\\.mp4")) {
            throw new FileNotFoundException("Invalid recording name");
        }
        try {
            File canonicalFile = directory().getCanonicalFile();
            File canonicalFile2 = new File(canonicalFile, lastPathSegment).getCanonicalFile();
            if (canonicalFile.equals(canonicalFile2.getParentFile()) && canonicalFile2.isFile()) {
                return canonicalFile2;
            }
            throw new FileNotFoundException("Recording not found");
        } catch (IOException e) {
            throw new FileNotFoundException(e.getMessage());
        }
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return "video/mp4";
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String str) throws FileNotFoundException {
        if ("r".equals(str)) {
            return ParcelFileDescriptor.open(resolve(uri), 268435456);
        }
        throw new FileNotFoundException("Read only");
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        try {
            File fileResolve = resolve(uri);
            if (strArr == null) {
                strArr = new String[]{"_display_name", "_size"};
            }
            MatrixCursor matrixCursor = new MatrixCursor(strArr, 1);
            Object[] objArr = new Object[strArr.length];
            for (int i = 0; i < strArr.length; i++) {
                if ("_display_name".equals(strArr[i])) {
                    objArr[i] = fileResolve.getName();
                } else if ("_size".equals(strArr[i])) {
                    objArr[i] = Long.valueOf(fileResolve.length());
                }
            }
            matrixCursor.addRow(objArr);
            return matrixCursor;
        } catch (FileNotFoundException e) {
            throw new IllegalArgumentException(e);
        }
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        throw new UnsupportedOperationException("Read only recordings provider");
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        throw new UnsupportedOperationException("Read only recordings provider");
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        throw new UnsupportedOperationException("Read only recordings provider");
    }
}
