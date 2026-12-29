package de.robv.android.xposed;

import android.content.SharedPreferences;
import android.os.StrictMode;
import android.util.Log;
import com.android.internal.util.XmlUtils;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public final class XSharedPreferences implements SharedPreferences {
    private static final String TAG = "XSharedPreferences";
    private final File mFile;
    private long mFileSize;
    private long mLastModified;
    private boolean mLoaded;
    private Map<String, Object> mMap;

    public XSharedPreferences(File file) {
        this.mLoaded = false;
        this.mFile = file;
        startLoadFromDisk();
    }

    public XSharedPreferences(String str) {
        this(str, str + "_preferences");
    }

    public XSharedPreferences(String str, String str2) {
        this.mLoaded = false;
        this.mFile = getXSharedPreferences(str, str2);
        startLoadFromDisk();
    }

    public boolean makeWorldReadable() {
        if (this.mFile.exists()) {
            return this.mFile.setReadable(true, false);
        }
        return false;
    }

    public File getFile() {
        return this.mFile;
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [de.robv.android.xposed.XSharedPreferences$1] */
    private void startLoadFromDisk() {
        synchronized (this) {
            this.mLoaded = false;
        }
        new Thread("XSharedPreferences-load") { // from class: de.robv.android.xposed.XSharedPreferences.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                synchronized (XSharedPreferences.this) {
                    XSharedPreferences.this.loadFromDiskLocked();
                }
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:41:0x005d  */
    /* JADX WARN: Code duplicated, block: B:42:0x006a  */
    /* JADX WARN: Code duplicated, block: B:47:0x0046 A[EXC_TOP_SPLITTER, PHI: r3
      0x0046: PHI (r3v4 java.io.BufferedInputStream) = (r3v3 java.io.BufferedInputStream), (r3v5 java.io.BufferedInputStream) binds: [B:27:0x0044, B:37:0x0055] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:51:0x0050 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Not initialized variable reg: 3, insn: 0x004d: MOVE (r2 I:??[OBJECT, ARRAY]) = (r3 I:??[OBJECT, ARRAY]), block:B:32:0x004d */
    public void loadFromDiskLocked() throws Throwable {
        BufferedInputStream bufferedInputStream;
        BufferedInputStream bufferedInputStream2;
        Map<String, Object> mapXml;
        if (this.mLoaded) {
            return;
        }
        long jLastModified = this.mFile.lastModified();
        BufferedInputStream bufferedInputStream3 = null;
        map = null;
        map = null;
        map = null;
        Map<String, Object> map = null;
        BufferedInputStream bufferedInputStream4 = null;
        try {
            try {
                if (jLastModified != this.mLastModified) {
                    bufferedInputStream = new BufferedInputStream(new FileInputStream(this.mFile), 4096);
                    try {
                        mapXml = XmlUtils.readMapXml(bufferedInputStream);
                        bufferedInputStream4 = bufferedInputStream;
                    } catch (FileNotFoundException unused) {
                        if (bufferedInputStream != null) {
                            try {
                                bufferedInputStream.close();
                            } catch (IOException unused2) {
                            }
                        }
                    } catch (IOException e) {
                        e = e;
                        Log.w(TAG, "getSharedPreferences", e);
                        if (bufferedInputStream != null) {
                            bufferedInputStream.close();
                        }
                    } catch (XmlPullParserException e2) {
                        e = e2;
                        Log.w(TAG, "getSharedPreferences", e);
                        if (bufferedInputStream != null) {
                            bufferedInputStream.close();
                        }
                    }
                } else {
                    mapXml = this.mMap;
                }
                if (bufferedInputStream4 != null) {
                    try {
                        bufferedInputStream4.close();
                    } catch (IOException unused3) {
                    }
                }
                map = mapXml;
            } catch (Throwable th) {
                th = th;
                bufferedInputStream3 = bufferedInputStream2;
                if (bufferedInputStream3 != null) {
                    try {
                        bufferedInputStream3.close();
                    } catch (IOException unused4) {
                    }
                }
                throw th;
            }
        } catch (FileNotFoundException unused5) {
            bufferedInputStream = null;
        } catch (IOException e3) {
            e = e3;
            bufferedInputStream = null;
            Log.w(TAG, "getSharedPreferences", e);
            if (bufferedInputStream != null) {
                bufferedInputStream.close();
            }
            this.mLoaded = true;
            if (map != null) {
                this.mMap = map;
                this.mLastModified = jLastModified;
                this.mFileSize = this.mFile.length();
            } else {
                this.mMap = new HashMap();
            }
            notifyAll();
        } catch (XmlPullParserException e4) {
            e = e4;
            bufferedInputStream = null;
            Log.w(TAG, "getSharedPreferences", e);
            if (bufferedInputStream != null) {
                bufferedInputStream.close();
            }
            this.mLoaded = true;
            if (map != null) {
                this.mMap = map;
                this.mLastModified = jLastModified;
                this.mFileSize = this.mFile.length();
            } else {
                this.mMap = new HashMap();
            }
            notifyAll();
        } catch (Throwable th2) {
            th = th2;
            if (bufferedInputStream3 != null) {
                bufferedInputStream3.close();
            }
            throw th;
        }
        this.mLoaded = true;
        if (map != null) {
            this.mMap = map;
            this.mLastModified = jLastModified;
            this.mFileSize = this.mFile.length();
        } else {
            this.mMap = new HashMap();
        }
        notifyAll();
    }

    public synchronized void reload() {
        if (hasFileChanged()) {
            startLoadFromDisk();
        }
    }

    public synchronized boolean hasFileChanged() {
        StrictMode.ThreadPolicy threadPolicyAllowThreadDiskReads = StrictMode.allowThreadDiskReads();
        try {
            boolean z = true;
            if (!this.mFile.exists()) {
                StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
                return true;
            }
            if (this.mFile.lastModified() == this.mLastModified && this.mFile.length() == this.mFileSize) {
                z = false;
            }
            StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
            return z;
        } catch (Throwable th) {
            StrictMode.setThreadPolicy(threadPolicyAllowThreadDiskReads);
            throw th;
        }
    }

    private void awaitLoadedLocked() {
        while (!this.mLoaded) {
            try {
                wait();
            } catch (InterruptedException unused) {
            }
        }
    }

    @Override // android.content.SharedPreferences
    public Map<String, ?> getAll() {
        HashMap map;
        synchronized (this) {
            awaitLoadedLocked();
            map = new HashMap(this.mMap);
        }
        return map;
    }

    @Override // android.content.SharedPreferences
    public String getString(String str, String str2) {
        synchronized (this) {
            awaitLoadedLocked();
            String str3 = (String) this.mMap.get(str);
            if (str3 != null) {
                str2 = str3;
            }
        }
        return str2;
    }

    @Override // android.content.SharedPreferences
    public Set<String> getStringSet(String str, Set<String> set) {
        synchronized (this) {
            awaitLoadedLocked();
            Set<String> set2 = (Set) this.mMap.get(str);
            if (set2 != null) {
                set = set2;
            }
        }
        return set;
    }

    @Override // android.content.SharedPreferences
    public int getInt(String str, int i) {
        synchronized (this) {
            awaitLoadedLocked();
            Integer num = (Integer) this.mMap.get(str);
            if (num != null) {
                i = num.intValue();
            }
        }
        return i;
    }

    @Override // android.content.SharedPreferences
    public long getLong(String str, long j) {
        synchronized (this) {
            awaitLoadedLocked();
            Long l = (Long) this.mMap.get(str);
            if (l != null) {
                j = l.longValue();
            }
        }
        return j;
    }

    @Override // android.content.SharedPreferences
    public float getFloat(String str, float f) {
        synchronized (this) {
            awaitLoadedLocked();
            Float f2 = (Float) this.mMap.get(str);
            if (f2 != null) {
                f = f2.floatValue();
            }
        }
        return f;
    }

    @Override // android.content.SharedPreferences
    public boolean getBoolean(String str, boolean z) {
        synchronized (this) {
            awaitLoadedLocked();
            Boolean bool = (Boolean) this.mMap.get(str);
            if (bool != null) {
                z = bool.booleanValue();
            }
        }
        return z;
    }

    @Override // android.content.SharedPreferences
    public boolean contains(String str) {
        boolean zContainsKey;
        synchronized (this) {
            awaitLoadedLocked();
            zContainsKey = this.mMap.containsKey(str);
        }
        return zContainsKey;
    }

    @Override // android.content.SharedPreferences
    @Deprecated
    public SharedPreferences.Editor edit() {
        throw new UnsupportedOperationException("read-only implementation");
    }

    @Override // android.content.SharedPreferences
    @Deprecated
    public void registerOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener) {
        throw new UnsupportedOperationException("listeners are not supported in this implementation");
    }

    @Override // android.content.SharedPreferences
    @Deprecated
    public void unregisterOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener) {
        throw new UnsupportedOperationException("listeners are not supported in this implementation");
    }

    public static File getXSharedPreferences(String str, String str2) {
        try {
            Method declaredMethod = XSharedPreferences.class.getClassLoader().loadClass("top.niunaijun.blackbox.core.env.BEnvironment").getDeclaredMethod("getXSharedPreferences", String.class, String.class);
            declaredMethod.setAccessible(true);
            return (File) declaredMethod.invoke(null, str, str2);
        } catch (Throwable unused) {
            return null;
        }
    }
}
