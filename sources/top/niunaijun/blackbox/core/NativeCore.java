package top.niunaijun.blackbox.core;

import dalvik.system.DexFile;
import java.io.File;
import java.util.Iterator;
import java.util.List;
import top.niunaijun.blackbox.core.env.BEnvironment;
import top.niunaijun.blackbox.utils.compat.DexFileCompat;
import top.niunaijun.blackboxa.importer.CallerIdentity;

/* JADX INFO: loaded from: classes2.dex */
public class NativeCore {
    public static final String TAG = "NativeCore";

    public static native void addIORule(String str, String str2);

    public static native void enableIO();

    public static int getCallingUid(int i) {
        return CallerIdentity.resolve(i);
    }

    public static native void hideXposed();

    public static native void init(int i);

    static {
        new File("");
        System.loadLibrary("blackbox");
    }

    public static void dumpDex(ClassLoader classLoader, String str) {
        Iterator<Long> it = DexFileCompat.getCookies(classLoader).iterator();
        while (it.hasNext()) {
            int i = (it.next().longValue() > 0L ? 1 : (it.next().longValue() == 0L ? 0 : -1));
        }
    }

    public static String redirectPath(String str) {
        return IOCore.get().redirectPath(str);
    }

    public static File redirectPath(File file) {
        return IOCore.get().redirectPath(file);
    }

    public static long[] loadEmptyDex() {
        try {
            List<Long> cookies = DexFileCompat.getCookies(new DexFile(BEnvironment.EMPTY_JAR));
            long[] jArr = new long[cookies.size()];
            for (int i = 0; i < cookies.size(); i++) {
                jArr[i] = cookies.get(i).longValue();
            }
            return jArr;
        } catch (Exception e) {
            e.printStackTrace();
            return new long[0];
        }
    }
}
