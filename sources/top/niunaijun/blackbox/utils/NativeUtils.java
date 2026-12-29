package top.niunaijun.blackbox.utils;

import android.os.Build;
import android.util.Log;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Enumeration;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/* JADX INFO: loaded from: classes2.dex */
public class NativeUtils {
    public static final String TAG = "VirtualM";

    public static void copyNativeLib(File file, File file2) throws Exception {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (!file2.exists()) {
            file2.mkdirs();
        }
        try {
            ZipFile zipFile = new ZipFile(file.getAbsolutePath());
            try {
                if (!findAndCopyNativeLib(zipFile, Build.CPU_ABI, file2)) {
                    findAndCopyNativeLib(zipFile, "armeabi", file2);
                    zipFile.close();
                    Log.d(TAG, "Done! +" + (System.currentTimeMillis() - jCurrentTimeMillis) + "ms");
                    return;
                }
                zipFile.close();
                Log.d(TAG, "Done! +" + (System.currentTimeMillis() - jCurrentTimeMillis) + "ms");
                return;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    try {
                        zipFile.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                    throw th2;
                }
            }
        } catch (Throwable th4) {
            Log.d(TAG, "Done! +" + (System.currentTimeMillis() - jCurrentTimeMillis) + "ms");
            throw th4;
        }
        Log.d(TAG, "Done! +" + (System.currentTimeMillis() - jCurrentTimeMillis) + "ms");
        throw th4;
    }

    private static boolean findAndCopyNativeLib(ZipFile zipFile, String str, File file) throws Exception {
        Log.d(TAG, "Try to copy plugin's cup arch: " + str);
        String str2 = "lib/" + str + "/";
        Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
        boolean z = false;
        byte[] bArr = null;
        boolean z2 = false;
        while (enumerationEntries.hasMoreElements()) {
            ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
            String name = zipEntryNextElement.getName();
            if (z || name.startsWith("lib/")) {
                if (name.endsWith(".so") && name.startsWith(str2)) {
                    if (bArr == null) {
                        Log.d(TAG, "Found plugin's cup arch dir: " + str);
                        bArr = new byte[8192];
                        z2 = true;
                    }
                    String strSubstring = name.substring(name.lastIndexOf(47) + 1);
                    Log.d(TAG, "verify so " + strSubstring);
                    File file2 = new File(file, strSubstring);
                    if (file2.exists() && file2.length() == zipEntryNextElement.getSize()) {
                        Log.d(TAG, strSubstring + " skip copy");
                    } else {
                        FileOutputStream fileOutputStream = new FileOutputStream(file2);
                        Log.d(TAG, "copy so " + zipEntryNextElement.getName() + " of " + str);
                        copySo(bArr, zipFile.getInputStream(zipEntryNextElement), fileOutputStream);
                    }
                }
                z = true;
            }
        }
        if (z) {
            return z2;
        }
        Log.d(TAG, "Fast skip all!");
        return true;
    }

    private static void copySo(byte[] bArr, InputStream inputStream, OutputStream outputStream) throws IOException {
        BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStream);
        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(outputStream);
        while (true) {
            int i = bufferedInputStream.read(bArr);
            if (i > 0) {
                bufferedOutputStream.write(bArr, 0, i);
            } else {
                bufferedOutputStream.flush();
                bufferedOutputStream.close();
                outputStream.close();
                bufferedInputStream.close();
                inputStream.close();
                return;
            }
        }
    }
}
