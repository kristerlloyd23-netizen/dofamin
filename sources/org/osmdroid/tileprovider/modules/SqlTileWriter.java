package org.osmdroid.tileprovider.modules;

import android.content.ContentValues;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.database.sqlite.SQLiteFullException;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.Log;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collection;
import org.osmdroid.api.IMapView;
import org.osmdroid.config.Configuration;
import org.osmdroid.tileprovider.ExpirableBitmapDrawable;
import org.osmdroid.tileprovider.tilesource.ITileSource;
import org.osmdroid.tileprovider.util.Counters;
import org.osmdroid.tileprovider.util.StreamUtils;
import org.osmdroid.util.GarbageCollector;
import org.osmdroid.util.MapTileIndex;
import org.osmdroid.util.SplashScreenable;

/* JADX INFO: loaded from: classes.dex */
public class SqlTileWriter implements IFilesystemCache, SplashScreenable {
    public static final String COLUMN_EXPIRES_INDEX = "expires_index";
    public static final String DATABASE_FILENAME = "cache.db";
    private static boolean cleanOnStartup = true;
    protected static File db_file = null;
    protected static SQLiteDatabase mDb = null;
    private static final String primaryKey = "key=? and provider=?";
    private static final Object mLock = new Object();
    static boolean hasInited = false;
    public static final String COLUMN_EXPIRES = "expires";
    private static final String[] queryColumns = {DatabaseFileArchive.COLUMN_TILE, COLUMN_EXPIRES};
    private static final String[] expireQueryColumn = {COLUMN_EXPIRES};
    protected long lastSizeCheck = 0;
    private final GarbageCollector garbageCollector = new GarbageCollector(new Runnable() { // from class: org.osmdroid.tileprovider.modules.SqlTileWriter.1
        @Override // java.lang.Runnable
        public void run() {
            SqlTileWriter.this.runCleanupOperation();
        }
    });

    public static long getIndex(long j, long j2, long j3) {
        int i = (int) j3;
        return (((j3 << i) + j) << i) + j2;
    }

    public static String getPrimaryKey() {
        return primaryKey;
    }

    @Override // org.osmdroid.tileprovider.modules.IFilesystemCache
    public void onDetach() {
    }

    public static void setCleanupOnStart(boolean z) {
        cleanOnStartup = z;
    }

    public SqlTileWriter() {
        getDb();
        if (hasInited) {
            return;
        }
        hasInited = true;
        if (cleanOnStartup) {
            this.garbageCollector.gc();
        }
    }

    public void runCleanupOperation() {
        SQLiteDatabase db = getDb();
        if (db == null || !db.isOpen()) {
            if (Configuration.getInstance().isDebugMode()) {
                Log.d(IMapView.LOGTAG, "Finished init thread, aborted due to null database reference");
            }
        } else {
            createIndex(db);
            long length = db_file.length();
            if (length <= Configuration.getInstance().getTileFileSystemCacheMaxBytes()) {
                return;
            }
            runCleanupOperation(length - Configuration.getInstance().getTileFileSystemCacheTrimBytes(), Configuration.getInstance().getTileGCBulkSize(), Configuration.getInstance().getTileGCBulkPauseInMillis(), true);
        }
    }

    @Override // org.osmdroid.tileprovider.modules.IFilesystemCache
    public boolean saveFile(ITileSource iTileSource, long j, InputStream inputStream, Long l) throws Throwable {
        SQLiteDatabase db = getDb();
        if (db == null || !db.isOpen()) {
            Log.d(IMapView.LOGTAG, "Unable to store cached tile from " + iTileSource.name() + " " + MapTileIndex.toString(j) + ", database not available.");
            Counters.fileCacheSaveErrors = Counters.fileCacheSaveErrors + 1;
            return false;
        }
        ByteArrayOutputStream byteArrayOutputStream = null;
        try {
            try {
                try {
                    ContentValues contentValues = new ContentValues();
                    long index = getIndex(j);
                    contentValues.put(DatabaseFileArchive.COLUMN_PROVIDER, iTileSource.name());
                    byte[] bArr = new byte[512];
                    ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                    while (true) {
                        try {
                            int i = inputStream.read(bArr);
                            if (i == -1) {
                                break;
                            }
                            byteArrayOutputStream2.write(bArr, 0, i);
                        } catch (SQLiteFullException e) {
                            e = e;
                            byteArrayOutputStream = byteArrayOutputStream2;
                            Log.e(IMapView.LOGTAG, "SQLiteFullException while saving tile.", e);
                            this.garbageCollector.gc();
                            catchException(e);
                            byteArrayOutputStream.close();
                        } catch (Exception e2) {
                            e = e2;
                            byteArrayOutputStream = byteArrayOutputStream2;
                            StringBuilder sb = new StringBuilder();
                            sb.append("Unable to store cached tile from ");
                            sb.append(iTileSource.name());
                            sb.append(" ");
                            sb.append(MapTileIndex.toString(j));
                            sb.append(" db is ");
                            sb.append(db == null ? "null" : "not null");
                            Log.e(IMapView.LOGTAG, sb.toString(), e);
                            Counters.fileCacheSaveErrors++;
                            catchException(e);
                            byteArrayOutputStream.close();
                        } catch (Throwable th) {
                            th = th;
                            byteArrayOutputStream = byteArrayOutputStream2;
                            try {
                                byteArrayOutputStream.close();
                            } catch (IOException unused) {
                            }
                            throw th;
                        }
                    }
                    byte[] byteArray = byteArrayOutputStream2.toByteArray();
                    contentValues.put(DatabaseFileArchive.COLUMN_KEY, Long.valueOf(index));
                    contentValues.put(DatabaseFileArchive.COLUMN_TILE, byteArray);
                    if (l != null) {
                        contentValues.put(COLUMN_EXPIRES, l);
                    }
                    db.replaceOrThrow("tiles", null, contentValues);
                    if (Configuration.getInstance().isDebugMode()) {
                        Log.d(IMapView.LOGTAG, "tile inserted " + iTileSource.name() + MapTileIndex.toString(j));
                    }
                    if (System.currentTimeMillis() > this.lastSizeCheck + Configuration.getInstance().getTileGCFrequencyInMillis()) {
                        this.lastSizeCheck = System.currentTimeMillis();
                        this.garbageCollector.gc();
                    }
                    byteArrayOutputStream2.close();
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (SQLiteFullException e3) {
                e = e3;
            } catch (Exception e4) {
                e = e4;
            }
        } catch (IOException unused2) {
        }
        return false;
    }

    public boolean exists(String str, long j) {
        return 1 == getRowCount(primaryKey, getPrimaryKeyParameters(getIndex(j), str));
    }

    @Override // org.osmdroid.tileprovider.modules.IFilesystemCache
    public boolean exists(ITileSource iTileSource, long j) {
        return exists(iTileSource.name(), j);
    }

    public boolean purgeCache() {
        SQLiteDatabase db = getDb();
        if (db == null || !db.isOpen()) {
            return false;
        }
        try {
            db.delete("tiles", null, null);
            return true;
        } catch (Exception e) {
            Log.w(IMapView.LOGTAG, "Error purging the db", e);
            catchException(e);
            return false;
        }
    }

    public boolean purgeCache(String str) {
        SQLiteDatabase db = getDb();
        if (db != null && db.isOpen()) {
            try {
                db.delete("tiles", "provider = ?", new String[]{str});
                return true;
            } catch (Exception e) {
                Log.w(IMapView.LOGTAG, "Error purging the db", e);
                catchException(e);
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:106:0x0238  */
    /* JADX WARN: Code duplicated, block: B:107:0x023b  */
    public int[] importFromFileCache(boolean z) {
        File[] fileArrListFiles;
        int[] iArr;
        File[] fileArrListFiles2;
        String str;
        String str2;
        int i;
        File[] fileArr;
        int i2;
        String str3;
        SQLiteDatabase db = getDb();
        int[] iArr2 = {0, 0, 0, 0};
        File osmdroidTileCache = Configuration.getInstance().getOsmdroidTileCache();
        if (osmdroidTileCache.exists() && (fileArrListFiles = osmdroidTileCache.listFiles()) != null) {
            int i3 = 0;
            while (i3 < fileArrListFiles.length) {
                if (!fileArrListFiles[i3].isDirectory() || fileArrListFiles[i3].isHidden()) {
                    iArr = iArr2;
                } else {
                    File[] fileArrListFiles3 = fileArrListFiles[i3].listFiles();
                    String str4 = "Unable to delete directory from ";
                    String str5 = IMapView.LOGTAG;
                    if (fileArrListFiles3 != null) {
                        int i4 = 0;
                        while (i4 < fileArrListFiles3.length) {
                            if (fileArrListFiles3[i4].isDirectory() && !fileArrListFiles3[i4].isHidden() && (fileArrListFiles2 = fileArrListFiles3[i4].listFiles()) != null) {
                                int i5 = 0;
                                while (i5 < fileArrListFiles2.length) {
                                    if (fileArrListFiles2[i5].isDirectory() && !fileArrListFiles2[i5].isHidden()) {
                                        File[] fileArrListFiles4 = fileArrListFiles2[i5].listFiles();
                                        if (fileArrListFiles2 != null) {
                                            int i6 = 0;
                                            while (i6 < fileArrListFiles4.length) {
                                                if (fileArrListFiles4[i6].isHidden() || fileArrListFiles4[i6].isDirectory()) {
                                                    iArr2 = iArr2;
                                                    fileArrListFiles3 = fileArrListFiles3;
                                                    str2 = str4;
                                                    str5 = str5;
                                                    i = i4;
                                                    fileArr = fileArrListFiles2;
                                                    i2 = i5;
                                                } else {
                                                    try {
                                                        ContentValues contentValues = new ContentValues();
                                                        i = i4;
                                                        try {
                                                            long j = Long.parseLong(fileArrListFiles2[i5].getName());
                                                            str2 = str4;
                                                            try {
                                                                fileArr = fileArrListFiles2;
                                                                try {
                                                                    int i7 = i5;
                                                                    try {
                                                                        long j2 = Long.parseLong(fileArrListFiles4[i6].getName().substring(0, fileArrListFiles4[i6].getName().indexOf(".")));
                                                                        fileArrListFiles3 = fileArrListFiles3;
                                                                        i2 = i7;
                                                                        try {
                                                                            long j3 = Long.parseLong(fileArrListFiles3[i].getName());
                                                                            long index = getIndex(j, j2, j3);
                                                                            iArr2 = iArr2;
                                                                            try {
                                                                                contentValues.put(DatabaseFileArchive.COLUMN_PROVIDER, fileArrListFiles[i3].getName());
                                                                                String str6 = str5;
                                                                                try {
                                                                                    if (exists(fileArrListFiles[i3].getName(), MapTileIndex.getTileIndex((int) j3, (int) j, (int) j2))) {
                                                                                        str5 = str6;
                                                                                    } else {
                                                                                        BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(fileArrListFiles4[i6]));
                                                                                        ArrayList arrayList = new ArrayList();
                                                                                        while (true) {
                                                                                            int i8 = bufferedInputStream.read();
                                                                                            if (i8 == -1) {
                                                                                                break;
                                                                                            }
                                                                                            arrayList.add(Byte.valueOf((byte) i8));
                                                                                        }
                                                                                        byte[] bArr = new byte[arrayList.size()];
                                                                                        for (int i9 = 0; i9 < arrayList.size(); i9++) {
                                                                                            bArr[i9] = ((Byte) arrayList.get(i9)).byteValue();
                                                                                        }
                                                                                        contentValues.put(DatabaseFileArchive.COLUMN_KEY, Long.valueOf(index));
                                                                                        contentValues.put(DatabaseFileArchive.COLUMN_TILE, bArr);
                                                                                        if (db.insert("tiles", null, contentValues) > 0) {
                                                                                            if (Configuration.getInstance().isDebugMode()) {
                                                                                                str5 = str6;
                                                                                                try {
                                                                                                    Log.d(str5, "tile inserted " + fileArrListFiles[i3].getName() + "/" + j3 + "/" + j + "/" + j2);
                                                                                                } catch (Exception e) {
                                                                                                    e = e;
                                                                                                    StringBuilder sb = new StringBuilder();
                                                                                                    sb.append("Unable to store cached tile from ");
                                                                                                    sb.append(fileArrListFiles[i3].getName());
                                                                                                    sb.append(" db is ");
                                                                                                    if (db == null) {
                                                                                                        str3 = "null";
                                                                                                    } else {
                                                                                                        str3 = "not null";
                                                                                                    }
                                                                                                    sb.append(str3);
                                                                                                    Log.e(str5, sb.toString(), e);
                                                                                                    iArr2[1] = iArr2[1] + 1;
                                                                                                    catchException(e);
                                                                                                }
                                                                                            } else {
                                                                                                str5 = str6;
                                                                                            }
                                                                                            iArr2[0] = iArr2[0] + 1;
                                                                                            if (z) {
                                                                                                try {
                                                                                                    fileArrListFiles4[i6].delete();
                                                                                                    iArr2[2] = iArr2[2] + 1;
                                                                                                } catch (Exception unused) {
                                                                                                    iArr2[3] = iArr2[3] + 1;
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            str5 = str6;
                                                                                            Log.w(str5, "tile NOT inserted " + fileArrListFiles[i3].getName() + "/" + j3 + "/" + j + "/" + j2);
                                                                                        }
                                                                                    }
                                                                                } catch (Exception e2) {
                                                                                    e = e2;
                                                                                    str5 = str6;
                                                                                }
                                                                            } catch (Exception e3) {
                                                                                e = e3;
                                                                                str5 = str5;
                                                                                StringBuilder sb2 = new StringBuilder();
                                                                                sb2.append("Unable to store cached tile from ");
                                                                                sb2.append(fileArrListFiles[i3].getName());
                                                                                sb2.append(" db is ");
                                                                                if (db == null) {
                                                                                    str3 = "null";
                                                                                } else {
                                                                                    str3 = "not null";
                                                                                }
                                                                                sb2.append(str3);
                                                                                Log.e(str5, sb2.toString(), e);
                                                                                iArr2[1] = iArr2[1] + 1;
                                                                                catchException(e);
                                                                                i6++;
                                                                                str5 = str5;
                                                                                fileArrListFiles2 = fileArr;
                                                                                iArr2 = iArr2;
                                                                                i4 = i;
                                                                                str4 = str2;
                                                                                fileArrListFiles3 = fileArrListFiles3;
                                                                                i5 = i2;
                                                                            }
                                                                        } catch (Exception e4) {
                                                                            e = e4;
                                                                            iArr2 = iArr2;
                                                                        }
                                                                    } catch (Exception e5) {
                                                                        e = e5;
                                                                        iArr2 = iArr2;
                                                                        fileArrListFiles3 = fileArrListFiles3;
                                                                        i2 = i7;
                                                                    }
                                                                } catch (Exception e6) {
                                                                    e = e6;
                                                                    iArr2 = iArr2;
                                                                    fileArrListFiles3 = fileArrListFiles3;
                                                                    str5 = str5;
                                                                    i2 = i5;
                                                                    StringBuilder sb3 = new StringBuilder();
                                                                    sb3.append("Unable to store cached tile from ");
                                                                    sb3.append(fileArrListFiles[i3].getName());
                                                                    sb3.append(" db is ");
                                                                    if (db == null) {
                                                                        str3 = "null";
                                                                    } else {
                                                                        str3 = "not null";
                                                                    }
                                                                    sb3.append(str3);
                                                                    Log.e(str5, sb3.toString(), e);
                                                                    iArr2[1] = iArr2[1] + 1;
                                                                    catchException(e);
                                                                    i6++;
                                                                    str5 = str5;
                                                                    fileArrListFiles2 = fileArr;
                                                                    iArr2 = iArr2;
                                                                    i4 = i;
                                                                    str4 = str2;
                                                                    fileArrListFiles3 = fileArrListFiles3;
                                                                    i5 = i2;
                                                                }
                                                            } catch (Exception e7) {
                                                                e = e7;
                                                                fileArr = fileArrListFiles2;
                                                                i2 = i5;
                                                                StringBuilder sb4 = new StringBuilder();
                                                                sb4.append("Unable to store cached tile from ");
                                                                sb4.append(fileArrListFiles[i3].getName());
                                                                sb4.append(" db is ");
                                                                if (db == null) {
                                                                    str3 = "null";
                                                                } else {
                                                                    str3 = "not null";
                                                                }
                                                                sb4.append(str3);
                                                                Log.e(str5, sb4.toString(), e);
                                                                iArr2[1] = iArr2[1] + 1;
                                                                catchException(e);
                                                                i6++;
                                                                str5 = str5;
                                                                fileArrListFiles2 = fileArr;
                                                                iArr2 = iArr2;
                                                                i4 = i;
                                                                str4 = str2;
                                                                fileArrListFiles3 = fileArrListFiles3;
                                                                i5 = i2;
                                                            }
                                                        } catch (Exception e8) {
                                                            e = e8;
                                                            str2 = str4;
                                                        }
                                                    } catch (Exception e9) {
                                                        e = e9;
                                                        iArr2 = iArr2;
                                                        fileArrListFiles3 = fileArrListFiles3;
                                                        str2 = str4;
                                                        i = i4;
                                                    }
                                                }
                                                i6++;
                                                str5 = str5;
                                                fileArrListFiles2 = fileArr;
                                                iArr2 = iArr2;
                                                i4 = i;
                                                str4 = str2;
                                                fileArrListFiles3 = fileArrListFiles3;
                                                i5 = i2;
                                            }
                                        }
                                    }
                                    int[] iArr3 = iArr2;
                                    File[] fileArr2 = fileArrListFiles3;
                                    String str7 = str4;
                                    String str8 = str5;
                                    int i10 = i4;
                                    File[] fileArr3 = fileArrListFiles2;
                                    int i11 = i5;
                                    if (z) {
                                        try {
                                            fileArr3[i11].delete();
                                        } catch (Exception e10) {
                                            StringBuilder sb5 = new StringBuilder();
                                            str = str7;
                                            sb5.append(str);
                                            sb5.append(fileArr3[i11].getAbsolutePath());
                                            Log.e(str8, sb5.toString(), e10);
                                            iArr3[3] = iArr3[3] + 1;
                                        }
                                    }
                                    str = str7;
                                    i5 = i11 + 1;
                                    str5 = str8;
                                    str4 = str;
                                    fileArrListFiles2 = fileArr3;
                                    iArr2 = iArr3;
                                    i4 = i10;
                                    fileArrListFiles3 = fileArr2;
                                }
                            }
                            int[] iArr4 = iArr2;
                            File[] fileArr4 = fileArrListFiles3;
                            String str9 = str4;
                            String str10 = str5;
                            int i12 = i4;
                            if (z) {
                                try {
                                    fileArr4[i12].delete();
                                } catch (Exception e11) {
                                    Log.e(str10, str9 + fileArr4[i12].getAbsolutePath(), e11);
                                    iArr4[3] = iArr4[3] + 1;
                                }
                            }
                            i4 = i12 + 1;
                            str5 = str10;
                            str4 = str9;
                            iArr2 = iArr4;
                            fileArrListFiles3 = fileArr4;
                        }
                    }
                    iArr = iArr2;
                    String str11 = str4;
                    String str12 = str5;
                    if (z) {
                        try {
                            fileArrListFiles[i3].delete();
                        } catch (Exception e12) {
                            Log.e(str12, str11 + fileArrListFiles[i3].getAbsolutePath(), e12);
                            iArr[3] = iArr[3] + 1;
                        }
                    }
                }
                i3++;
                iArr2 = iArr;
            }
        }
        return iArr2;
    }

    @Override // org.osmdroid.tileprovider.modules.IFilesystemCache
    public boolean remove(ITileSource iTileSource, long j) {
        SQLiteDatabase db = getDb();
        if (db == null || !db.isOpen()) {
            Log.d(IMapView.LOGTAG, "Unable to delete cached tile from " + iTileSource.name() + " " + MapTileIndex.toString(j) + ", database not available.");
            Counters.fileCacheSaveErrors = Counters.fileCacheSaveErrors + 1;
            return false;
        }
        try {
            db.delete("tiles", primaryKey, getPrimaryKeyParameters(getIndex(j), iTileSource));
            return true;
        } catch (Exception e) {
            StringBuilder sb = new StringBuilder();
            sb.append("Unable to delete cached tile from ");
            sb.append(iTileSource.name());
            sb.append(" ");
            sb.append(MapTileIndex.toString(j));
            sb.append(" db is ");
            sb.append(db == null ? "null" : "not null");
            Log.e(IMapView.LOGTAG, sb.toString(), e);
            Counters.fileCacheSaveErrors++;
            catchException(e);
            return false;
        }
    }

    public long getRowCount(String str) {
        if (str == null) {
            return getRowCount(null, null);
        }
        return getRowCount("provider=?", new String[]{str});
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0058 A[PHI: r2
      0x0058: PHI (r2v3 android.database.Cursor) = (r2v1 android.database.Cursor), (r2v4 android.database.Cursor) binds: [B:25:0x0056, B:18:0x004c] A[DONT_GENERATE, DONT_INLINE]] */
    protected long getRowCount(String str, String[] strArr) {
        String str2;
        Cursor cursorRawQuery = null;
        try {
            try {
                SQLiteDatabase db = getDb();
                if (db != null && db.isOpen()) {
                    StringBuilder sb = new StringBuilder();
                    sb.append("select count(*) from tiles");
                    if (str == null) {
                        str2 = "";
                    } else {
                        str2 = " where " + str;
                    }
                    sb.append(str2);
                    cursorRawQuery = db.rawQuery(sb.toString(), strArr);
                    if (!cursorRawQuery.moveToFirst()) {
                        if (cursorRawQuery != null) {
                            cursorRawQuery.close();
                        }
                        return -1L;
                    }
                    long j = cursorRawQuery.getLong(0);
                    if (cursorRawQuery != null) {
                        cursorRawQuery.close();
                    }
                    return j;
                }
                return -1L;
            } catch (Exception e) {
                catchException(e);
                if (cursorRawQuery != null) {
                    cursorRawQuery.close();
                }
            }
        } catch (Throwable th) {
            if (cursorRawQuery != null) {
                cursorRawQuery.close();
            }
            throw th;
        }
    }

    public long getRowCount(String str, int i, Collection<Rect> collection, Collection<Rect> collection2) {
        StringBuilder sb = new StringBuilder();
        sb.append((Object) getWhereClause(i, collection, collection2));
        sb.append(str != null ? " and provider=?" : "");
        return getRowCount(sb.toString(), str != null ? new String[]{str} : null);
    }

    public long getSize() {
        return db_file.length();
    }

    public long getFirstExpiry() {
        SQLiteDatabase db = getDb();
        if (db != null && db.isOpen()) {
            try {
                Cursor cursorRawQuery = db.rawQuery("select min(expires) from tiles", null);
                cursorRawQuery.moveToFirst();
                long j = cursorRawQuery.getLong(0);
                cursorRawQuery.close();
                return j;
            } catch (Exception e) {
                Log.e(IMapView.LOGTAG, "Unable to query for oldest tile", e);
                catchException(e);
            }
        }
        return 0L;
    }

    protected static String extractXFromKeyInSQL(int i) {
        return "((key>>" + i + ")%" + (1 << i) + ")";
    }

    protected static String extractYFromKeyInSQL(int i) {
        return "(key%" + (1 << i) + ")";
    }

    public static long getIndex(long j) {
        return getIndex(MapTileIndex.getX(j), MapTileIndex.getY(j), MapTileIndex.getZoom(j));
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0039 A[PHI: r3
      0x0039: PHI (r3v4 android.database.Cursor) = (r3v3 android.database.Cursor), (r3v6 android.database.Cursor) binds: [B:19:0x0037, B:10:0x0024] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:25:0x0041  */
    @Override // org.osmdroid.tileprovider.modules.IFilesystemCache
    public Long getExpirationTimestamp(ITileSource iTileSource, long j) throws Throwable {
        Cursor tileCursor;
        Cursor cursor = null;
        try {
            tileCursor = getTileCursor(getPrimaryKeyParameters(getIndex(j), iTileSource), expireQueryColumn);
            try {
                try {
                    if (tileCursor.moveToNext()) {
                        Long lValueOf = Long.valueOf(tileCursor.getLong(0));
                        if (tileCursor != null) {
                            tileCursor.close();
                        }
                        return lValueOf;
                    }
                    if (tileCursor != null) {
                        tileCursor.close();
                    }
                } catch (Exception e) {
                    e = e;
                    Log.e(IMapView.LOGTAG, "error getting expiration date from the tile cache", e);
                    catchException(e);
                    if (tileCursor != null) {
                        tileCursor.close();
                    }
                }
            } catch (Throwable th) {
                th = th;
                cursor = tileCursor;
                if (cursor != null) {
                    cursor.close();
                }
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            tileCursor = null;
        } catch (Throwable th2) {
            th = th2;
            if (cursor != null) {
                cursor.close();
            }
            throw th;
        }
        return null;
    }

    public static String[] getPrimaryKeyParameters(long j, ITileSource iTileSource) {
        return getPrimaryKeyParameters(j, iTileSource.name());
    }

    public static String[] getPrimaryKeyParameters(long j, String str) {
        return new String[]{String.valueOf(j), str};
    }

    public Cursor getTileCursor(String[] strArr, String[] strArr2) {
        return getDb().query("tiles", strArr2, primaryKey, strArr, null, null, null);
    }

    @Override // org.osmdroid.tileprovider.modules.IFilesystemCache
    public Drawable loadTile(ITileSource iTileSource, long j) throws Exception {
        long j2;
        byte[] blob;
        Cursor cursor = null;
        ByteArrayInputStream byteArrayInputStream = null;
        try {
            try {
                Cursor tileCursor = getTileCursor(getPrimaryKeyParameters(getIndex(j), iTileSource), queryColumns);
                try {
                    boolean z = true;
                    if (tileCursor.moveToFirst()) {
                        blob = tileCursor.getBlob(0);
                        j2 = tileCursor.getLong(1);
                    } else {
                        j2 = 0;
                        blob = null;
                    }
                    if (blob == null) {
                        if (Configuration.getInstance().isDebugMode()) {
                            Log.d(IMapView.LOGTAG, "SqlCache - Tile doesn't exist: " + iTileSource.name() + MapTileIndex.toString(j));
                        }
                        if (tileCursor != null) {
                            tileCursor.close();
                        }
                        return null;
                    }
                    if (tileCursor != null) {
                        tileCursor.close();
                    }
                    try {
                        ByteArrayInputStream byteArrayInputStream2 = new ByteArrayInputStream(blob);
                        try {
                            Drawable drawable = iTileSource.getDrawable(byteArrayInputStream2);
                            if (j2 >= System.currentTimeMillis()) {
                                z = false;
                            }
                            if (z && drawable != null) {
                                if (Configuration.getInstance().isDebugMode()) {
                                    Log.d(IMapView.LOGTAG, "Tile expired: " + iTileSource.name() + MapTileIndex.toString(j));
                                }
                                ExpirableBitmapDrawable.setState(drawable, -2);
                            }
                            StreamUtils.closeStream(byteArrayInputStream2);
                            return drawable;
                        } catch (Throwable th) {
                            th = th;
                            byteArrayInputStream = byteArrayInputStream2;
                            if (byteArrayInputStream != null) {
                                StreamUtils.closeStream(byteArrayInputStream);
                            }
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                    }
                } catch (Exception e) {
                    e = e;
                    catchException(e);
                    throw e;
                } catch (Throwable th3) {
                    th = th3;
                    cursor = tileCursor;
                    if (cursor != null) {
                        cursor.close();
                    }
                    throw th;
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (Exception e2) {
            e = e2;
        }
    }

    public void runCleanupOperation(long j, int i, long j2, boolean z) {
        boolean z2;
        String str;
        String str2;
        StringBuilder sb = new StringBuilder();
        SQLiteDatabase db = getDb();
        long j3 = j;
        boolean z3 = true;
        while (j3 > 0) {
            if (z3) {
                z2 = false;
            } else {
                if (j2 > 0) {
                    try {
                        Thread.sleep(j2);
                    } catch (InterruptedException unused) {
                    }
                }
                z2 = z3;
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            try {
                StringBuilder sb2 = new StringBuilder();
                sb2.append("SELECT key,LENGTH(HEX(tile))/2 FROM tiles WHERE expires IS NOT NULL ");
                String str3 = "";
                if (z) {
                    str = "";
                } else {
                    str = "AND expires < " + jCurrentTimeMillis + " ";
                }
                sb2.append(str);
                sb2.append("ORDER BY ");
                sb2.append(COLUMN_EXPIRES);
                sb2.append(" ASC LIMIT ");
                sb2.append(i);
                Cursor cursorRawQuery = db.rawQuery(sb2.toString(), null);
                cursorRawQuery.moveToFirst();
                sb.setLength(0);
                sb.append("key in (");
                String str4 = "";
                while (true) {
                    str2 = str3;
                    if (cursorRawQuery.isAfterLast()) {
                        break;
                    }
                    long j4 = cursorRawQuery.getLong(0);
                    long j5 = cursorRawQuery.getLong(1);
                    cursorRawQuery.moveToNext();
                    sb.append(str4);
                    sb.append(j4);
                    str4 = ",";
                    j3 -= j5;
                    if (j3 <= 0) {
                        break;
                    } else {
                        str3 = str2;
                    }
                }
                cursorRawQuery.close();
                if (str2.equals(str4)) {
                    return;
                }
                sb.append(')');
                try {
                    db.delete("tiles", sb.toString(), null);
                } catch (SQLiteFullException e) {
                    Log.e(IMapView.LOGTAG, "SQLiteFullException while cleanup.", e);
                    catchException(e);
                } catch (Exception e2) {
                    catchException(e2);
                    return;
                }
                z3 = z2;
            } catch (Exception e3) {
                catchException(e3);
                return;
            }
        }
    }

    protected SQLiteDatabase getDb() {
        SQLiteDatabase sQLiteDatabase = mDb;
        if (sQLiteDatabase != null) {
            return sQLiteDatabase;
        }
        synchronized (mLock) {
            Configuration.getInstance().getOsmdroidTileCache().mkdirs();
            File file = new File(Configuration.getInstance().getOsmdroidTileCache().getAbsolutePath() + File.separator + DATABASE_FILENAME);
            db_file = file;
            if (mDb == null) {
                try {
                    SQLiteDatabase sQLiteDatabaseOpenOrCreateDatabase = SQLiteDatabase.openOrCreateDatabase(file, (SQLiteDatabase.CursorFactory) null);
                    mDb = sQLiteDatabaseOpenOrCreateDatabase;
                    sQLiteDatabaseOpenOrCreateDatabase.execSQL("CREATE TABLE IF NOT EXISTS tiles (key INTEGER , provider TEXT, tile BLOB, expires INTEGER, PRIMARY KEY (key, provider));");
                } catch (Exception e) {
                    Log.e(IMapView.LOGTAG, "Unable to start the sqlite tile writer. Check external storage availability.", e);
                    catchException(e);
                    return null;
                }
            }
        }
        return mDb;
    }

    public void refreshDb() {
        synchronized (mLock) {
            if (mDb != null) {
                mDb.close();
                mDb = null;
            }
        }
    }

    protected void catchException(Exception exc) {
        if (!(exc instanceof SQLiteException) || isFunctionalException((SQLiteException) exc)) {
            return;
        }
        refreshDb();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:53:0x00c1  */
    public static boolean isFunctionalException(SQLiteException sQLiteException) {
        switch (sQLiteException.getClass().getSimpleName()) {
            case "SQLiteBindOrColumnIndexOutOfRangeException":
            case "SQLiteBlobTooBigException":
            case "SQLiteConstraintException":
            case "SQLiteDatatypeMismatchException":
            case "SQLiteFullException":
            case "SQLiteMisuseException":
            case "SQLiteTableLockedException":
                return true;
            case "SQLiteAbortException":
            case "SQLiteAccessPermException":
            case "SQLiteCantOpenDatabaseException":
            case "SQLiteDatabaseCorruptException":
            case "SQLiteDatabaseLockedException":
            case "SQLiteDiskIOException":
            case "SQLiteDoneException":
            case "SQLiteOutOfMemoryException":
            case "SQLiteReadOnlyDatabaseException":
            default:
                return false;
        }
    }

    private void createIndex(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.execSQL("CREATE INDEX IF NOT EXISTS expires_index ON tiles (expires);");
    }

    @Override // org.osmdroid.util.SplashScreenable
    public void runDuringSplashScreen() {
        createIndex(getDb());
    }

    protected StringBuilder getWhereClause(int i, Rect rect) {
        long j = (1 << (i + 1)) - 1;
        long j2 = i;
        long index = getIndex(0L, 0L, j2);
        long index2 = getIndex(j, j, j2);
        String strExtractXFromKeyInSQL = extractXFromKeyInSQL(i);
        String strExtractYFromKeyInSQL = extractYFromKeyInSQL(i);
        StringBuilder sb = new StringBuilder();
        sb.append('(');
        sb.append(DatabaseFileArchive.COLUMN_KEY);
        sb.append(" between ");
        sb.append(index);
        sb.append(" and ");
        sb.append(index2);
        if (rect != null) {
            sb.append(" and ");
            if (rect.left == rect.right) {
                sb.append(strExtractXFromKeyInSQL);
                sb.append("=");
                sb.append(rect.left);
            } else {
                sb.append("(");
                sb.append(strExtractXFromKeyInSQL);
                sb.append(">=");
                sb.append(rect.left);
                sb.append(rect.left < rect.right ? " and " : " or ");
                sb.append(strExtractXFromKeyInSQL);
                sb.append("<=");
                sb.append(rect.right);
                sb.append(")");
            }
            sb.append(" and ");
            if (rect.top == rect.bottom) {
                sb.append(strExtractYFromKeyInSQL);
                sb.append("=");
                sb.append(rect.top);
            } else {
                sb.append("(");
                sb.append(strExtractYFromKeyInSQL);
                sb.append(">=");
                sb.append(rect.top);
                sb.append(rect.top >= rect.bottom ? " or " : " and ");
                sb.append(strExtractYFromKeyInSQL);
                sb.append("<=");
                sb.append(rect.bottom);
                sb.append(")");
            }
        }
        sb.append(')');
        return sb;
    }

    protected StringBuilder getWhereClause(int i, Collection<Rect> collection, Collection<Rect> collection2) {
        StringBuilder sb = new StringBuilder();
        sb.append('(');
        sb.append((CharSequence) getWhereClause(i, null));
        String str = "";
        if (collection != null && collection.size() > 0) {
            sb.append(" and (");
            String str2 = "";
            for (Rect rect : collection) {
                sb.append(str2);
                sb.append('(');
                sb.append((CharSequence) getWhereClause(i, rect));
                sb.append(')');
                str2 = " or ";
            }
            sb.append(")");
        }
        if (collection2 != null && collection2.size() > 0) {
            sb.append(" and not(");
            for (Rect rect2 : collection2) {
                sb.append(str);
                sb.append('(');
                sb.append((CharSequence) getWhereClause(i, rect2));
                sb.append(')');
                str = " or ";
            }
            sb.append(")");
        }
        sb.append(')');
        return sb;
    }

    public long delete(String str, int i, Collection<Rect> collection, Collection<Rect> collection2) {
        try {
            SQLiteDatabase db = getDb();
            if (db != null && db.isOpen()) {
                StringBuilder sb = new StringBuilder();
                sb.append((Object) getWhereClause(i, collection, collection2));
                sb.append(str != null ? " and provider=?" : "");
                return db.delete("tiles", sb.toString(), str != null ? new String[]{str} : null);
            }
            return -1L;
        } catch (Exception e) {
            catchException(e);
            return 0L;
        }
    }
}
