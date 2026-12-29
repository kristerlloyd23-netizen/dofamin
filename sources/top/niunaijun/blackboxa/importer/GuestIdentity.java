package top.niunaijun.blackboxa.importer;

import android.app.ActivityManager;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Process;
import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class GuestIdentity {
    private static Object thread(String str) throws Exception {
        return Class.forName("top.niunaijun.blackbox.app.BActivityThread").getMethod(str, new Class[0]).invoke(null, new Object[0]);
    }

    private static Object core(String str) throws Exception {
        return Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod(str, new Class[0]).invoke(null, new Object[0]);
    }

    private static String guest() throws Exception {
        String str = (String) thread("getAppPackageName");
        if (str == null || str.isEmpty() || str.equals(core("getHostPkg"))) {
            return null;
        }
        return str;
    }

    private static boolean ownUid(int i) throws Exception {
        int iIntValue = ((Integer) thread("getBUid")).intValue();
        return i >= 10000 && iIntValue >= 10000 && (i == iIntValue || i == iIntValue % 100000 || i == ((Integer) core("getHostUid")).intValue());
    }

    public static String contextPackage(Context context) {
        try {
            String strGuest = guest();
            ApplicationInfo applicationInfo = context.getApplicationInfo();
            return (strGuest == null || applicationInfo == null || !strGuest.equals(applicationInfo.packageName)) ? (String) core("getHostPkg") : strGuest;
        } catch (Exception e) {
            return context.getPackageName();
        }
    }

    public static Object[] packageCall(Method method, Object[] objArr) {
        try {
            String strGuest = guest();
            if (strGuest == null || !method.getName().equals("getNameForUid") || objArr == null || objArr.length <= 0 || !(objArr[0] instanceof Integer) || !ownUid(((Integer) objArr[0]).intValue())) {
                return null;
            }
            return new Object[]{strGuest};
        } catch (Exception e) {
            return null;
        }
    }

    public static Object packageResult(Method method, Object[] objArr, Object obj) {
        try {
            String strGuest = guest();
            if (strGuest != null && method.getName().equals("getNamesForUids") && objArr != null && objArr.length != 0) {
                if ((objArr[0] instanceof int[]) && (obj instanceof String[])) {
                    int[] iArr = (int[]) objArr[0];
                    String[] strArr = (String[]) ((String[]) obj).clone();
                    for (int i = 0; i < Math.min(iArr.length, strArr.length); i++) {
                        if (ownUid(iArr[i])) {
                            strArr[i] = strGuest;
                        }
                    }
                    return strArr;
                }
            }
            return obj;
        } catch (Exception e) {
            return obj;
        }
    }

    private static boolean belongs(ActivityManager.RunningAppProcessInfo runningAppProcessInfo, String str) {
        if (runningAppProcessInfo.pid == Process.myPid() || str.equals(runningAppProcessInfo.processName) || (runningAppProcessInfo.processName != null && runningAppProcessInfo.processName.startsWith(str + ":"))) {
            return true;
        }
        if (runningAppProcessInfo.pkgList != null) {
            for (String str2 : runningAppProcessInfo.pkgList) {
                if (str.equals(str2)) {
                    return true;
                }
            }
        }
        return false;
    }

    private static void normalize(ActivityManager.RunningAppProcessInfo runningAppProcessInfo, String str) throws Exception {
        if (belongs(runningAppProcessInfo, str)) {
            runningAppProcessInfo.uid = ((Integer) thread("getBUid")).intValue();
            runningAppProcessInfo.pkgList = new String[]{str};
            String str2 = (String) core("getHostPkg");
            if (runningAppProcessInfo.processName == null || runningAppProcessInfo.processName.equals(str2) || runningAppProcessInfo.processName.startsWith(str2 + ":")) {
                String str3 = (String) thread("getAppProcessName");
                if (str3 != null) {
                    str = str3;
                }
                runningAppProcessInfo.processName = str;
            }
        }
    }

    private static ActivityManager.RunningAppProcessInfo copy(ActivityManager.RunningAppProcessInfo runningAppProcessInfo) throws Exception {
        ActivityManager.RunningAppProcessInfo runningAppProcessInfo2 = new ActivityManager.RunningAppProcessInfo();
        for (Field field : ActivityManager.RunningAppProcessInfo.class.getFields()) {
            if (!Modifier.isStatic(field.getModifiers()) && !Modifier.isFinal(field.getModifiers())) {
                Object objClone = field.get(runningAppProcessInfo);
                if (objClone instanceof String[]) {
                    objClone = ((String[]) objClone).clone();
                }
                if (objClone instanceof byte[]) {
                    objClone = ((byte[]) objClone).clone();
                }
                field.set(runningAppProcessInfo2, objClone);
            }
        }
        return runningAppProcessInfo2;
    }

    public static Object activityResult(Method method, Object[] objArr, Object obj) {
        try {
            String strGuest = guest();
            if (strGuest == null) {
                return obj;
            }
            if (method.getName().equals("getMyMemoryState") && objArr != null && objArr.length > 0 && (objArr[0] instanceof ActivityManager.RunningAppProcessInfo)) {
                normalize((ActivityManager.RunningAppProcessInfo) objArr[0], strGuest);
            } else if (method.getName().equals("getRunningAppProcesses") && (obj instanceof List)) {
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : (List) obj) {
                    if (obj2 instanceof ActivityManager.RunningAppProcessInfo) {
                        ActivityManager.RunningAppProcessInfo runningAppProcessInfoCopy = copy((ActivityManager.RunningAppProcessInfo) obj2);
                        normalize(runningAppProcessInfoCopy, strGuest);
                        arrayList.add(runningAppProcessInfoCopy);
                    } else {
                        arrayList.add(obj2);
                    }
                }
                return arrayList;
            }
            return obj;
        } catch (Exception e) {
            Log.w("BBGuestIdentity", "Guest identity unavailable", e);
        }
    }
}
