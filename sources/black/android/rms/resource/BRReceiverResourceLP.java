package black.android.rms.resource;

import top.niunaijun.blackreflection.BlackReflection;
import top.niunaijun.blackreflection.utils.ClassUtil;

/* JADX INFO: loaded from: classes.dex */
public class BRReceiverResourceLP {
    public static ReceiverResourceLPStatic getWithException() {
        return (ReceiverResourceLPStatic) BlackReflection.create(ReceiverResourceLPStatic.class, null, true);
    }

    public static ReceiverResourceLPStatic get() {
        return (ReceiverResourceLPStatic) BlackReflection.create(ReceiverResourceLPStatic.class, null, false);
    }

    public static ReceiverResourceLPContext getWithException(Object obj) {
        return (ReceiverResourceLPContext) BlackReflection.create(ReceiverResourceLPContext.class, obj, true);
    }

    public static ReceiverResourceLPContext get(Object obj) {
        return (ReceiverResourceLPContext) BlackReflection.create(ReceiverResourceLPContext.class, obj, false);
    }

    public static Class getRealClass() {
        return ClassUtil.classReady((Class<?>) ReceiverResourceLPContext.class);
    }
}
