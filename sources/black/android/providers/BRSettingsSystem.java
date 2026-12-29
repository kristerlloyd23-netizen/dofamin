package black.android.providers;

import top.niunaijun.blackreflection.BlackReflection;
import top.niunaijun.blackreflection.utils.ClassUtil;

/* JADX INFO: loaded from: classes.dex */
public class BRSettingsSystem {
    public static SettingsSystemStatic getWithException() {
        return (SettingsSystemStatic) BlackReflection.create(SettingsSystemStatic.class, null, true);
    }

    public static SettingsSystemStatic get() {
        return (SettingsSystemStatic) BlackReflection.create(SettingsSystemStatic.class, null, false);
    }

    public static SettingsSystemContext getWithException(Object obj) {
        return (SettingsSystemContext) BlackReflection.create(SettingsSystemContext.class, obj, true);
    }

    public static SettingsSystemContext get(Object obj) {
        return (SettingsSystemContext) BlackReflection.create(SettingsSystemContext.class, obj, false);
    }

    public static Class getRealClass() {
        return ClassUtil.classReady((Class<?>) SettingsSystemContext.class);
    }
}
