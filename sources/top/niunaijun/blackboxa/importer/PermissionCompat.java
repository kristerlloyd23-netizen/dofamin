package top.niunaijun.blackboxa.importer;

import android.os.Binder;
import android.util.Log;
import java.lang.reflect.Method;
import top.niunaijun.blackbox.core.GmsCore;

/* JADX INFO: loaded from: classes3.dex */
public final class PermissionCompat {
    public static Integer accountServicePermission(Object[] objArr) {
        if (objArr == null || objArr.length < 3 || !"android.permission.ACCOUNT_MANAGER".equals(objArr[0])) {
            return null;
        }
        try {
            Class<?> cls = Class.forName("top.niunaijun.blackbox.BlackBoxCore");
            Class<?> cls2 = Class.forName("top.niunaijun.blackbox.app.BActivityThread");
            int iIntValue = ((Integer) cls.getMethod("getHostUid", new Class[0]).invoke(null, new Object[0])).intValue();
            if (GmsCore.GMS_PKG.equals(cls2.getMethod("getAppPackageName", new Class[0]).invoke(null, new Object[0])) && Integer.valueOf(iIntValue).equals(objArr[2]) && Binder.getCallingUid() == iIntValue) {
                return 0;
            }
        } catch (Exception e) {
        }
        return null;
    }

    public static void remap(Method method, Object[] objArr) {
        if (objArr != null) {
            if (objArr.length < 2) {
                return;
            }
            String name = method.getName();
            if (name.equals("checkPermission") || name.equals("checkUidPermission") || name.equals("checkPermissionForDevice")) {
                try {
                    Class<?> cls = Class.forName("top.niunaijun.blackbox.BlackBoxCore");
                    Class<?> cls2 = Class.forName("top.niunaijun.blackbox.app.BActivityThread");
                    if (name.equals("checkPermission") && (objArr[1] instanceof String)) {
                        Object objInvoke = cls2.getMethod("getAppPackageName", new Class[0]).invoke(null, new Object[0]);
                        for (int i = 0; i < 2; i++) {
                            if (objArr[i] != null && objArr[i].equals(objInvoke)) {
                                objArr[i] = cls.getMethod("getHostPkg", new Class[0]).invoke(null, new Object[0]);
                            }
                        }
                        return;
                    }
                    int i2 = name.equals("checkUidPermission") ? 1 : 2;
                    if (i2 < objArr.length && (objArr[i2] instanceof Integer)) {
                        int iIntValue = ((Integer) objArr[i2]).intValue();
                        int iIntValue2 = ((Integer) cls2.getMethod("getBAppId", new Class[0]).invoke(null, new Object[0])).intValue();
                        int iIntValue3 = ((Integer) cls2.getMethod("getBUid", new Class[0]).invoke(null, new Object[0])).intValue();
                        if (iIntValue > 0) {
                            if (iIntValue == iIntValue2 || iIntValue == iIntValue3) {
                                objArr[i2] = cls.getMethod("getHostUid", new Class[0]).invoke(null, new Object[0]);
                            }
                        }
                    }
                } catch (Exception e) {
                    Log.w("BlackBoxPermission", "Cannot map virtual permission identity", e);
                }
            }
        }
    }
}
