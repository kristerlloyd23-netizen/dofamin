package top.niunaijun.blackboxa.importer;

import android.os.Binder;
import android.os.Process;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public final class CallerIdentity {
    private static native void configureNative(String str, int i, int i2);

    private static native int resolveNative(int i, int i2);

    private static File directory() throws Exception {
        return new File((File) Class.forName("top.niunaijun.blackbox.core.env.BEnvironment").getMethod("getVirtualRoot", new Class[0]).invoke(null, new Object[0]), "runtime/callers");
    }

    private static String start(int i) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new FileReader("/proc/" + i + "/stat"));
        try {
            String line = bufferedReader.readLine();
            int iLastIndexOf = line == null ? -1 : line.lastIndexOf(41);
            if (iLastIndexOf < 0) {
                throw new IOException("No process stat");
            }
            String[] strArrSplit = line.substring(iLastIndexOf + 2).split(" +");
            if (strArrSplit.length < 20) {
                throw new IOException("Short process stat");
            }
            String str = strArrSplit[19];
            bufferedReader.close();
            return str;
        } catch (Throwable th) {
            try {
                bufferedReader.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static int virtualUid() throws Exception {
        return ((Integer) Class.forName("top.niunaijun.blackbox.app.BActivityThread").getMethod("getBUid", new Class[0]).invoke(null, new Object[0])).intValue();
    }

    static int readIdentity(String str, String str2) {
        if (str == null || str2 == null) {
            return -1;
        }
        String[] strArrSplit = str.split(":");
        if (strArrSplit.length != 2 || !strArrSplit[0].equals(str2)) {
            return -1;
        }
        try {
            int i = Integer.parseInt(strArrSplit[1]);
            if (i >= 10000) {
                return i;
            }
            return -1;
        } catch (NumberFormatException e) {
            return -1;
        }
    }

    private static void disableUidCache() {
        try {
            Class.forName("android.app.ApplicationPackageManager").getDeclaredMethod("disableGetPackagesForUidCache", new Class[0]).invoke(null, new Object[0]);
        } catch (NoSuchMethodException e) {
        } catch (Exception e2) {
            Log.w("BBCallerIdentity", "Cannot disable UID cache", e2);
        }
    }

    public static void register() {
        disableUidCache();
        try {
            File fileDirectory = directory();
            if (!fileDirectory.isDirectory() && !fileDirectory.mkdirs()) {
                throw new IOException("No caller directory");
            }
            int iMyPid = Process.myPid();
            File file = new File(fileDirectory, iMyPid + ".part");
            File file2 = new File(fileDirectory, iMyPid + ".uid");
            FileWriter fileWriter = new FileWriter(file);
            try {
                fileWriter.write(start(iMyPid) + ":" + virtualUid());
                fileWriter.close();
                if (!file.renameTo(file2)) {
                    throw new IOException("Cannot publish caller identity");
                }
                Class.forName("top.niunaijun.blackbox.core.NativeCore");
                configureNative(fileDirectory.getAbsolutePath(), ((Integer) Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getHostUid", new Class[0]).invoke(null, new Object[0])).intValue(), virtualUid());
            } catch (Throwable th) {
                try {
                    fileWriter.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception e) {
            Log.w("BBCallerIdentity", "Cannot register process", e);
        }
    }

    public static int resolve(int i) {
        try {
            if (i != ((Integer) Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getHostUid", new Class[0]).invoke(null, new Object[0])).intValue()) {
                return i;
            }
            int callingPid = Binder.getCallingPid();
            if (callingPid == Process.myPid()) {
                return virtualUid();
            }
            int iLookup = CallerIdentityService.lookup(callingPid);
            if (iLookup >= 10000) {
                return iLookup;
            }
            int iResolveNative = resolveNative(i, callingPid);
            if (iResolveNative != i) {
                return iResolveNative;
            }
            BufferedReader bufferedReader = new BufferedReader(new FileReader(new File(directory(), callingPid + ".uid")));
            try {
                int identity = readIdentity(bufferedReader.readLine(), start(callingPid));
                if (identity >= 10000) {
                    bufferedReader.close();
                    return identity;
                }
                bufferedReader.close();
            } catch (Throwable th) {
                try {
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception e) {
            Log.w("BBCallerIdentity", "Sender resolution failed", e);
        }
        return i;
    }
}
