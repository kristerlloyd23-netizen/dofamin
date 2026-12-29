package top.niunaijun.blackboxa.importer;

import android.content.Intent;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.util.Log;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class ActivityIntentCompat {
    public static void schedule(final IBinder iBinder, final Intent intent) {
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: top.niunaijun.blackboxa.importer.ActivityIntentCompat$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ActivityIntentCompat.lambda$schedule$0(intent, iBinder);
            }
        });
    }

    static /* synthetic */ void lambda$schedule$0(Intent intent, IBinder iBinder) {
        try {
            Class<?> cls = Class.forName("top.niunaijun.blackbox.BlackBoxCore");
            Object objInvoke = cls.getMethod("mainThread", new Class[0]).invoke(null, new Object[0]);
            String str = (String) cls.getMethod("getHostPkg", new Class[0]).invoke(null, new Object[0]);
            Constructor<?> declaredConstructor = Class.forName("com.android.internal.content.ReferrerIntent").getDeclaredConstructor(Intent.class, String.class);
            declaredConstructor.setAccessible(true);
            List listSingletonList = Collections.singletonList(declaredConstructor.newInstance(intent, str));
            Field declaredField = objInvoke.getClass().getDeclaredField("mActivities");
            declaredField.setAccessible(true);
            Object obj = ((Map) declaredField.get(objInvoke)).get(iBinder);
            if (obj == null) {
                throw new IllegalStateException("Missing activity for returned intent");
            }
            for (Method method : objInvoke.getClass().getDeclaredMethods()) {
                Class<?>[] parameterTypes = method.getParameterTypes();
                if (method.getName().equals("handleNewIntent") && parameterTypes.length == 2 && parameterTypes[0].isInstance(obj) && List.class.isAssignableFrom(parameterTypes[1])) {
                    method.setAccessible(true);
                    method.invoke(objInvoke, obj, listSingletonList);
                    return;
                }
            }
            for (Method method2 : objInvoke.getClass().getDeclaredMethods()) {
                String name = method2.getName();
                Class<?>[] parameterTypes2 = method2.getParameterTypes();
                if ((name.equals("performNewIntents") || name.equals("handleNewIntent")) && parameterTypes2.length >= 2 && parameterTypes2[0].isInstance(iBinder) && List.class.isAssignableFrom(parameterTypes2[1])) {
                    method2.setAccessible(true);
                    if (parameterTypes2.length == 2) {
                        method2.invoke(objInvoke, iBinder, listSingletonList);
                        return;
                    } else if (parameterTypes2.length == 3 && parameterTypes2[2] == Boolean.TYPE) {
                        method2.invoke(objInvoke, iBinder, listSingletonList, true);
                        return;
                    }
                }
            }
            throw new NoSuchMethodException("ActivityThread new-intent API");
        } catch (Exception e) {
            Log.e("BBActivityIntent", "Cannot deliver returned app intent", e);
        }
    }
}
