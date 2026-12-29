package black.com.android.internal.telephony;

import top.niunaijun.blackreflection.BlackReflection;
import top.niunaijun.blackreflection.utils.ClassUtil;

/* JADX INFO: loaded from: classes.dex */
public class BRITelephony {
    public static ITelephonyStatic getWithException() {
        return (ITelephonyStatic) BlackReflection.create(ITelephonyStatic.class, null, true);
    }

    public static ITelephonyStatic get() {
        return (ITelephonyStatic) BlackReflection.create(ITelephonyStatic.class, null, false);
    }

    public static ITelephonyContext getWithException(Object obj) {
        return (ITelephonyContext) BlackReflection.create(ITelephonyContext.class, obj, true);
    }

    public static ITelephonyContext get(Object obj) {
        return (ITelephonyContext) BlackReflection.create(ITelephonyContext.class, obj, false);
    }

    public static Class getRealClass() {
        return ClassUtil.classReady((Class<?>) ITelephonyContext.class);
    }
}
