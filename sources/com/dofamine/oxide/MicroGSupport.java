package com.dofamine.oxide;

import android.content.pm.PackageInfo;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.security.MessageDigest;
import java.util.Locale;
import kotlin.UByte;

/* JADX INFO: loaded from: classes3.dex */
final class MicroGSupport {
    static final String CERT = "9bd06727e62796c0130eb6dab39b73157451582cbd138e86c468acc395d14165";
    static final String COMPANION = "com.android.vending";
    static final String CORE = "com.google.android.gms";
    static final String[] PACKAGES = {"com.google.android.gms", "com.android.vending"};
    static final String[] ASSETS = {"microg/com.google.android.gms-252432036.apk", "microg/com.android.vending-84022636.apk"};
    static final String[] DIGESTS = {"1094fa60ace2367ac52bd08d1bd4f33fa8144ba930e355121b28234b8ebbf382", "3f1bde2f72bca746fbb53b61a32c2a85fcb026f886ee96d6fe9a05de9a6c6d5b"};

    MicroGSupport() {
    }

    static String digest(byte[] bArr) throws Exception {
        byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(bArr);
        StringBuilder sb = new StringBuilder();
        for (byte b : bArrDigest) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
        }
        return sb.toString();
    }

    static PackageInfo info(String str) throws Exception {
        return (PackageInfo) UnifiedBridge.call(Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getBPackageManager", new Class[0]).invoke(null, new Object[0]), "getPackageInfo", new Class[]{String.class, Integer.TYPE, Integer.TYPE}, str, 64, 0);
    }

    static boolean official(PackageInfo packageInfo) throws Exception {
        if (packageInfo == null) {
            return false;
        }
        if (packageInfo.applicationInfo != null && packageInfo.applicationInfo.sourceDir != null && packageInfo.applicationInfo.sourceDir.contains("/blackbox/data/app/")) {
            packageInfo = UnifiedBridge.host().getPackageManager().getPackageArchiveInfo(packageInfo.applicationInfo.sourceDir, 64);
        }
        return packageInfo != null && packageInfo.signatures != null && packageInfo.signatures.length == 1 && CERT.equals(digest(packageInfo.signatures[0].toByteArray()));
    }

    static boolean ready() {
        try {
            return official(info("com.google.android.gms")) && official(info("com.android.vending"));
        } catch (Exception e) {
            return false;
        }
    }

    static synchronized void ensureReady() throws Exception {
        if (ready()) {
            return;
        }
        Log.i("DofamineStartup", "Preparing bundled Google services before guest launch");
        install();
        Log.i("DofamineStartup", "Bundled Google services ready");
    }

    static synchronized String start() throws Exception {
        ensureReady();
        return VirtualGoogleLogin.start();
    }

    private static File env(String str, String str2) throws Exception {
        return (File) Class.forName("top.niunaijun.blackbox.core.env.BEnvironment").getMethod(str, String.class, Integer.TYPE).invoke(null, str2, 0);
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0104 */
    /* JADX WARN: Code duplicated, block: B:121:0x0287  */
    /* JADX WARN: Code duplicated, block: B:123:0x0297  */
    /* JADX WARN: Code duplicated, block: B:151:0x02d3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:178:0x02c9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:179:? A[LOOP:5: B:119:0x0281->B:179:?, LOOP_END, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    private static void install() throws java.lang.Exception {
        /*
            Method dump skipped, instruction units count: 754
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.dofamine.oxide.MicroGSupport.install():void");
    }

    private static void installApk(File file) throws Exception {
        Object objCall = UnifiedBridge.call(UnifiedBridge.core(), "installPackageAsUser", new Class[]{File.class, Integer.TYPE}, file, 0);
        if (!objCall.getClass().getField("success").getBoolean(objCall)) {
            throw new IOException(String.valueOf(objCall.getClass().getField(NotificationCompat.CATEGORY_MESSAGE).get(objCall)));
        }
    }

    private static void copy(File file, File file2) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                byte[] bArr = new byte[262144];
                while (true) {
                    int i = fileInputStream.read(bArr);
                    if (i == -1) {
                        fileOutputStream.close();
                        fileInputStream.close();
                        return;
                    }
                    fileOutputStream.write(bArr, 0, i);
                    try {
                        fileInputStream.close();
                    } catch (Throwable th) {
                        th.addSuppressed(th);
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (Throwable th4) {
            fileInputStream.close();
            throw th4;
        }
    }
}
