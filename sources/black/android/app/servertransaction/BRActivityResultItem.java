package black.android.app.servertransaction;

import top.niunaijun.blackreflection.BlackReflection;
import top.niunaijun.blackreflection.utils.ClassUtil;

/* JADX INFO: loaded from: classes.dex */
public class BRActivityResultItem {
    public static ActivityResultItemStatic getWithException() {
        return (ActivityResultItemStatic) BlackReflection.create(ActivityResultItemStatic.class, null, true);
    }

    public static ActivityResultItemStatic get() {
        return (ActivityResultItemStatic) BlackReflection.create(ActivityResultItemStatic.class, null, false);
    }

    public static ActivityResultItemContext getWithException(Object obj) {
        return (ActivityResultItemContext) BlackReflection.create(ActivityResultItemContext.class, obj, true);
    }

    public static ActivityResultItemContext get(Object obj) {
        return (ActivityResultItemContext) BlackReflection.create(ActivityResultItemContext.class, obj, false);
    }

    public static Class getRealClass() {
        return ClassUtil.classReady((Class<?>) ActivityResultItemContext.class);
    }
}
