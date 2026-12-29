package top.niunaijun.blackboxa.importer;

import android.content.ComponentName;
import android.os.IBinder;
import android.os.RemoteException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes3.dex */
public final class ServiceConnectionCompat {
    private static volatile Method callback;

    private ServiceConnectionCompat() {
    }

    static Method find(Class<?> cls) throws NoSuchMethodException {
        Method[] declaredMethods = cls.getDeclaredMethods();
        int length = declaredMethods.length;
        Method method = null;
        int i = 0;
        while (true) {
            boolean z = true;
            if (i >= length) {
                break;
            }
            Method method2 = declaredMethods[i];
            if (method2.getName().equals("connected") && method2.getReturnType() == Void.TYPE) {
                Class<?>[] parameterTypes = method2.getParameterTypes();
                if (parameterTypes.length >= 2 && parameterTypes[0] == ComponentName.class && parameterTypes[1] == IBinder.class) {
                    if (parameterTypes.length != 2 && ((parameterTypes.length != 3 || parameterTypes[2] != Boolean.TYPE) && (parameterTypes.length != 4 || !parameterTypes[2].getName().equals("android.app.IBinderSession") || parameterTypes[3] != Boolean.TYPE))) {
                        z = false;
                    }
                    if (z && (method == null || parameterTypes.length > method.getParameterTypes().length)) {
                        method = method2;
                    }
                }
            }
            i++;
        }
        if (method == null) {
            throw new NoSuchMethodException("Unsupported IServiceConnection.connected signature");
        }
        method.setAccessible(true);
        return method;
    }

    static void deliver(Method method, Object obj, ComponentName componentName, IBinder iBinder, Object obj2, boolean z) throws RemoteException {
        Object[] objArr;
        int length = method.getParameterTypes().length;
        if (length == 4) {
            objArr = new Object[]{componentName, iBinder, obj2, Boolean.valueOf(z)};
        } else {
            objArr = length == 3 ? new Object[]{componentName, iBinder, Boolean.valueOf(z)} : new Object[]{componentName, iBinder};
        }
        try {
            method.invoke(obj, objArr);
        } catch (IllegalAccessException e) {
            throw new IllegalStateException("Service callback inaccessible", e);
        } catch (InvocationTargetException e2) {
            Throwable cause = e2.getCause();
            if (cause instanceof RemoteException) {
                throw ((RemoteException) cause);
            }
            if (cause instanceof RuntimeException) {
                throw ((RuntimeException) cause);
            }
            if (!(cause instanceof Error)) {
                throw new IllegalStateException("Service callback failed", cause);
            }
            throw ((Error) cause);
        }
    }

    public static void connected(Object obj, ComponentName componentName, IBinder iBinder, Object obj2, boolean z) throws RemoteException {
        Method methodFind = callback;
        if (methodFind == null) {
            try {
                methodFind = find(Class.forName("android.app.IServiceConnection"));
                callback = methodFind;
            } catch (ReflectiveOperationException e) {
                throw new IllegalStateException("Cannot resolve service callback for this Android", e);
            }
        }
        deliver(methodFind, obj, componentName, iBinder, obj2, z);
    }
}
