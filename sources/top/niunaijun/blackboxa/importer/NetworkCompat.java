package top.niunaijun.blackboxa.importer;

import android.util.Log;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes3.dex */
public final class NetworkCompat {
    public static void remap(Method method, Object[] objArr) {
        if (objArr == null) {
            return;
        }
        try {
            Class<?> cls = Class.forName("top.niunaijun.blackbox.BlackBoxCore");
            Class<?> cls2 = Class.forName("top.niunaijun.blackbox.app.BActivityThread");
            String str = (String) cls2.getMethod("getAppPackageName", new Class[0]).invoke(null, new Object[0]);
            if (str == null) {
                return;
            }
            String str2 = (String) cls.getMethod("getHostPkg", new Class[0]).invoke(null, new Object[0]);
            for (int i = 0; i < objArr.length; i++) {
                if ((objArr[i] instanceof String) && str.equals(objArr[i])) {
                    objArr[i] = str2;
                }
            }
            String name = method.getName();
            int i2 = name.equals("getActiveNetworkForUid") ? 0 : name.equals("getNetworkInfoForUid") ? 1 : -1;
            if (i2 < 0 || objArr.length <= i2 || !(objArr[i2] instanceof Integer) || ((Integer) objArr[i2]).intValue() != ((Integer) cls2.getMethod("getBUid", new Class[0]).invoke(null, new Object[0])).intValue()) {
                return;
            }
            objArr[i2] = cls.getMethod("getHostUid", new Class[0]).invoke(null, new Object[0]);
        } catch (Exception e) {
            Log.w("BBNetwork", "Cannot attribute network request", e);
        }
    }
}
