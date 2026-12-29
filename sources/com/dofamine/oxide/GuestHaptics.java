package com.dofamine.oxide;

import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes3.dex */
public final class GuestHaptics {
    private GuestHaptics() {
    }

    public static boolean suppress(String str, Method method) {
        if (!"com.catsbit.oxidesurvivalisland".equals(str) || method == null) {
            return false;
        }
        String name = method.getName();
        return name.equals("vibrate") || name.equals("performHapticFeedback") || name.equals("performHapticFeedbackAsync") || name.equals("setAlwaysOnEffect");
    }

    public static Object result(Method method) {
        Class<?> returnType = method.getReturnType();
        if (returnType == Boolean.TYPE) {
            return false;
        }
        if (returnType == Integer.TYPE) {
            return 0;
        }
        return returnType == Long.TYPE ? 0L : null;
    }
}
