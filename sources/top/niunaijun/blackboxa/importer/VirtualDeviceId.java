package top.niunaijun.blackboxa.importer;

import android.database.MatrixCursor;
import android.net.Uri;
import android.os.Bundle;
import android.util.AtomicFile;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.security.SecureRandom;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class VirtualDeviceId {
    private static final String GAME = "com.catsbit.oxidesurvivalisland";
    private static final SecureRandom RANDOM = new SecureRandom();

    private static Object thread(String str) throws Exception {
        return Class.forName("top.niunaijun.blackbox.app.BActivityThread").getMethod(str, new Class[0]).invoke(null, new Object[0]);
    }

    private static File file(int i) throws Exception {
        if (i < 0 || i > 9999) {
            throw new IllegalArgumentException("Invalid virtual user");
        }
        return new File((File) Class.forName("top.niunaijun.blackbox.core.env.BEnvironment").getMethod("getSystemDir", new Class[0]).invoke(null, new Object[0]), "device-id/" + i + "/" + GAME + ".id");
    }

    static String read(int i) throws Exception {
        File file = file(i);
        if (!file.exists() && !new File(file + ".bak").exists()) {
            return null;
        }
        byte[] bArr = new byte[65];
        FileInputStream fileInputStreamOpenRead = new AtomicFile(file).openRead();
        try {
            int i2 = fileInputStreamOpenRead.read(bArr);
            if (fileInputStreamOpenRead != null) {
                fileInputStreamOpenRead.close();
            }
            String strTrim = i2 < 0 ? "" : new String(bArr, 0, i2, "US-ASCII").trim();
            if (i2 > 32 || !strTrim.matches("[0-9a-f]{16}")) {
                throw new IOException("Invalid stored virtual Android ID");
            }
            return strTrim;
        } catch (Throwable th) {
            if (fileInputStreamOpenRead != null) {
                try {
                    fileInputStreamOpenRead.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    public static synchronized String rotate(int i) throws Exception {
        StringBuilder sb;
        File file = file(i);
        File parentFile = file.getParentFile();
        if (!parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException("Cannot create virtual device identity");
        }
        byte[] bArr = new byte[8];
        RANDOM.nextBytes(bArr);
        sb = new StringBuilder(16);
        for (int i2 = 0; i2 < 8; i2++) {
            byte b = bArr[i2];
            sb.append("0123456789abcdef".charAt((b >>> 4) & 15));
            sb.append("0123456789abcdef".charAt(b & 15));
        }
        AtomicFile atomicFile = new AtomicFile(file);
        FileOutputStream fileOutputStreamStartWrite = atomicFile.startWrite();
        try {
            fileOutputStreamStartWrite.write(sb.toString().getBytes("US-ASCII"));
            atomicFile.finishWrite(fileOutputStreamStartWrite);
        } catch (IOException e) {
            atomicFile.failWrite(fileOutputStreamStartWrite);
            throw e;
        }
        return sb.toString();
    }

    private static int guestUser() {
        try {
            if (GAME.equals(thread("getAppPackageName"))) {
                return ((Integer) thread("getUserId")).intValue();
            }
            return -1;
        } catch (Exception e) {
            return -1;
        }
    }

    private static String requestedId() throws Exception {
        int iGuestUser = guestUser();
        if (iGuestUser < 0) {
            return null;
        }
        return read(iGuestUser);
    }

    private static boolean isGet(Object[] objArr) {
        if (objArr == null) {
            return false;
        }
        int i = 0;
        while (true) {
            int i2 = i + 1;
            if (i2 >= objArr.length) {
                return false;
            }
            if ("GET_secure".equals(objArr[i]) && "android_id".equals(objArr[i2])) {
                return true;
            }
            i = i2;
        }
    }

    public static Object[] intercept(Method method, Object[] objArr) {
        boolean z;
        String[] strArr;
        boolean z2 = method.getName().equals(NotificationCompat.CATEGORY_CALL) && isGet(objArr);
        if (method.getName().equals("query") && objArr != null) {
            int i = 0;
            while (true) {
                if (i >= objArr.length) {
                    z = false;
                } else if (!(objArr[i] instanceof Uri)) {
                    i++;
                } else {
                    Uri uri = (Uri) objArr[i];
                    z = "settings".equals(uri.getAuthority()) && "/secure/android_id".equals(uri.getPath());
                    int i2 = i + 1;
                    strArr = (i2 >= objArr.length || !(objArr[i2] instanceof String[])) ? null : (String[]) objArr[i2];
                }
            }
        } else {
            z = false;
        }
        if (!z2 && !z) {
            return null;
        }
        try {
            String strRequestedId = requestedId();
            if (strRequestedId == null) {
                return null;
            }
            if (z2) {
                Bundle bundle = new Bundle();
                bundle.putString("value", strRequestedId);
                return new Object[]{bundle};
            }
            if (strArr == null) {
                strArr = new String[]{"_id", "name", "value"};
            }
            Object[] objArr2 = new Object[strArr.length];
            for (int i3 = 0; i3 < strArr.length; i3++) {
                if ("_id".equals(strArr[i3])) {
                    objArr2[i3] = 0;
                } else if ("name".equals(strArr[i3])) {
                    objArr2[i3] = "android_id";
                } else {
                    if (!"value".equals(strArr[i3])) {
                        return null;
                    }
                    objArr2[i3] = strRequestedId;
                }
            }
            MatrixCursor matrixCursor = new MatrixCursor(strArr, 1);
            matrixCursor.addRow(objArr2);
            return new Object[]{matrixCursor};
        } catch (Exception e) {
            throw new IllegalStateException("Virtual Android ID unavailable", e);
        }
    }

    public static void prepare() {
        try {
            if (requestedId() == null) {
                return;
            }
            Field declaredField = Class.forName("android.provider.Settings$Secure").getDeclaredField("sNameValueCache");
            declaredField.setAccessible(true);
            Object obj = declaredField.get(null);
            if (obj == null) {
                return;
            }
            Field declaredField2 = obj.getClass().getDeclaredField("mValues");
            declaredField2.setAccessible(true);
            synchronized (obj) {
                try {
                    Object obj2 = declaredField2.get(obj);
                    if (obj2 instanceof Map) {
                        ((Map) obj2).remove("android_id");
                    }
                } catch (Throwable th) {
                    throw th;
                }
            }
        } catch (Exception e) {
            Log.w("BBVirtualId", "Could not clear cached Android ID", e);
        }
    }
}
