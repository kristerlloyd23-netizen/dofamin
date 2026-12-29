package black.android.app;

import top.niunaijun.blackreflection.BlackReflection;
import top.niunaijun.blackreflection.utils.ClassUtil;

/* JADX INFO: loaded from: classes.dex */
public class BRAppOpsManager {
    public static AppOpsManagerStatic getWithException() {
        return (AppOpsManagerStatic) BlackReflection.create(AppOpsManagerStatic.class, null, true);
    }

    public static AppOpsManagerStatic get() {
        return (AppOpsManagerStatic) BlackReflection.create(AppOpsManagerStatic.class, null, false);
    }

    public static AppOpsManagerContext getWithException(Object obj) {
        return (AppOpsManagerContext) BlackReflection.create(AppOpsManagerContext.class, obj, true);
    }

    public static AppOpsManagerContext get(Object obj) {
        return (AppOpsManagerContext) BlackReflection.create(AppOpsManagerContext.class, obj, false);
    }

    public static Class getRealClass() {
        return ClassUtil.classReady((Class<?>) AppOpsManagerContext.class);
    }
}
