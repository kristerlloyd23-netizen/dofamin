package black.android.content;

import top.niunaijun.blackreflection.BlackReflection;
import top.niunaijun.blackreflection.utils.ClassUtil;

/* JADX INFO: loaded from: classes.dex */
public class BRBroadcastReceiver {
    public static BroadcastReceiverStatic getWithException() {
        return (BroadcastReceiverStatic) BlackReflection.create(BroadcastReceiverStatic.class, null, true);
    }

    public static BroadcastReceiverStatic get() {
        return (BroadcastReceiverStatic) BlackReflection.create(BroadcastReceiverStatic.class, null, false);
    }

    public static BroadcastReceiverContext getWithException(Object obj) {
        return (BroadcastReceiverContext) BlackReflection.create(BroadcastReceiverContext.class, obj, true);
    }

    public static BroadcastReceiverContext get(Object obj) {
        return (BroadcastReceiverContext) BlackReflection.create(BroadcastReceiverContext.class, obj, false);
    }

    public static Class getRealClass() {
        return ClassUtil.classReady((Class<?>) BroadcastReceiverContext.class);
    }
}
