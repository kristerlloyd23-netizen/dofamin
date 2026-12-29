package black.com.android.internal.telephony;

import top.niunaijun.blackreflection.BlackReflection;
import top.niunaijun.blackreflection.utils.ClassUtil;

/* JADX INFO: loaded from: classes.dex */
public class BRISms {
    public static ISmsStatic getWithException() {
        return (ISmsStatic) BlackReflection.create(ISmsStatic.class, null, true);
    }

    public static ISmsStatic get() {
        return (ISmsStatic) BlackReflection.create(ISmsStatic.class, null, false);
    }

    public static ISmsContext getWithException(Object obj) {
        return (ISmsContext) BlackReflection.create(ISmsContext.class, obj, true);
    }

    public static ISmsContext get(Object obj) {
        return (ISmsContext) BlackReflection.create(ISmsContext.class, obj, false);
    }

    public static Class getRealClass() {
        return ClassUtil.classReady((Class<?>) ISmsContext.class);
    }
}
