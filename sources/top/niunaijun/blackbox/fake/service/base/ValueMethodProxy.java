package top.niunaijun.blackbox.fake.service.base;

import java.lang.reflect.Method;
import top.niunaijun.blackbox.fake.hook.MethodHook;

/* JADX INFO: loaded from: classes2.dex */
public class ValueMethodProxy extends MethodHook {
    String mName;
    Object mValue;

    public ValueMethodProxy(String str, Object obj) {
        this.mValue = obj;
        this.mName = str;
    }

    @Override // top.niunaijun.blackbox.fake.hook.MethodHook
    protected String getMethodName() {
        return this.mName;
    }

    @Override // top.niunaijun.blackbox.fake.hook.MethodHook
    protected Object hook(Object obj, Method method, Object[] objArr) throws Throwable {
        return this.mValue;
    }
}
