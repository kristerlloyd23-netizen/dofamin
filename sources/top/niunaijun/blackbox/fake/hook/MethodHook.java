package top.niunaijun.blackbox.fake.hook;

import java.lang.reflect.Method;
import top.niunaijun.blackbox.BlackBoxCore;

/* JADX INFO: loaded from: classes2.dex */
public abstract class MethodHook {
    protected Object afterHook(Object obj) throws Throwable {
        return obj;
    }

    protected Object beforeHook(Object obj, Method method, Object[] objArr) throws Throwable {
        return null;
    }

    protected String getMethodName() {
        return null;
    }

    protected abstract Object hook(Object obj, Method method, Object[] objArr) throws Throwable;

    protected boolean isEnable() {
        return BlackBoxCore.get().isBlackProcess();
    }
}
