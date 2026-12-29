package black.dalvik.system;

import top.niunaijun.blackreflection.BlackReflection;
import top.niunaijun.blackreflection.utils.ClassUtil;

/* JADX INFO: loaded from: classes.dex */
public class BRVMRuntime {
    public static VMRuntimeStatic getWithException() {
        return (VMRuntimeStatic) BlackReflection.create(VMRuntimeStatic.class, null, true);
    }

    public static VMRuntimeStatic get() {
        return (VMRuntimeStatic) BlackReflection.create(VMRuntimeStatic.class, null, false);
    }

    public static VMRuntimeContext getWithException(Object obj) {
        return (VMRuntimeContext) BlackReflection.create(VMRuntimeContext.class, obj, true);
    }

    public static VMRuntimeContext get(Object obj) {
        return (VMRuntimeContext) BlackReflection.create(VMRuntimeContext.class, obj, false);
    }

    public static Class getRealClass() {
        return ClassUtil.classReady((Class<?>) VMRuntimeContext.class);
    }
}
