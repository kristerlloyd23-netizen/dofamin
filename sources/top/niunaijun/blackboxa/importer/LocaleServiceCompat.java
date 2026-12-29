package top.niunaijun.blackboxa.importer;

import android.os.Binder;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.LocaleList;
import android.util.AtomicFile;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class LocaleServiceCompat {
    private static boolean installed;

    private static Object thread(String str) throws Exception {
        return Class.forName("top.niunaijun.blackbox.app.BActivityThread").getMethod(str, new Class[0]).invoke(null, new Object[0]);
    }

    private static File settings() throws Exception {
        File file = (File) Class.forName("top.niunaijun.blackbox.core.env.BEnvironment").getMethod("getVirtualRoot", new Class[0]).invoke(null, new Object[0]);
        String str = (String) thread("getAppPackageName");
        if (str == null || !str.matches("[A-Za-z0-9_.]+")) {
            throw new IOException("Invalid guest package");
        }
        return new File(file, "runtime/locales/" + thread("getUserId") + "/" + str + ".txt");
    }

    private static LocaleList read() throws Exception {
        return read(settings());
    }

    private static LocaleList read(File file) throws Exception {
        if (!file.isFile()) {
            return LocaleList.getEmptyLocaleList();
        }
        BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
        try {
            String line = bufferedReader.readLine();
            if (line == null) {
                line = "";
            }
            LocaleList localeListForLanguageTags = LocaleList.forLanguageTags(line);
            bufferedReader.close();
            return localeListForLanguageTags;
        } catch (Throwable th) {
            try {
                bufferedReader.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static void write(LocaleList localeList) throws Exception {
        write(settings(), localeList);
    }

    private static void write(File file, LocaleList localeList) throws Exception {
        File parentFile = file.getParentFile();
        if (!parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException("Cannot create locale directory");
        }
        AtomicFile atomicFile = new AtomicFile(file);
        FileOutputStream fileOutputStreamStartWrite = atomicFile.startWrite();
        try {
            fileOutputStreamStartWrite.write(localeList.toLanguageTags().getBytes("UTF-8"));
            atomicFile.finishWrite(fileOutputStreamStartWrite);
        } catch (Exception e) {
            atomicFile.failWrite(fileOutputStreamStartWrite);
            throw e;
        }
    }

    public static synchronized void install() {
        if (installed || Build.VERSION.SDK_INT < 33) {
            return;
        }
        try {
            Class<?> cls = Class.forName("android.os.ServiceManager");
            IBinder iBinder = (IBinder) cls.getMethod("getService", String.class).invoke(null, "locale");
            if (iBinder == null) {
                return;
            }
            Class<?> cls2 = Class.forName("android.app.ILocaleManager");
            final Object objInvoke = Class.forName("android.app.ILocaleManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, iBinder);
            final Binder binder = new Binder();
            binder.attachInterface((IInterface) Proxy.newProxyInstance(cls2.getClassLoader(), new Class[]{cls2}, new InvocationHandler() { // from class: top.niunaijun.blackboxa.importer.LocaleServiceCompat$$ExternalSyntheticLambda0
                @Override // java.lang.reflect.InvocationHandler
                public final Object invoke(Object obj, Method method, Object[] objArr) {
                    return LocaleServiceCompat.lambda$install$0(binder, objInvoke, obj, method, objArr);
                }
            }), iBinder.getInterfaceDescriptor());
            Field declaredField = cls.getDeclaredField("sCache");
            declaredField.setAccessible(true);
            ((Map) declaredField.get(null)).put("locale", binder);
            installed = true;
            Log.i("BBLocale", "Guest locale service installed");
        } catch (Exception e) {
            Log.e("BBLocale", "Cannot install guest locale service", e);
        }
    }

    static /* synthetic */ Object lambda$install$0(Binder binder, Object obj, Object obj2, Method method, Object[] objArr) throws Exception {
        String name = method.getName();
        if (name.equals("asBinder")) {
            return binder;
        }
        if (objArr != null && objArr.length >= 2 && (objArr[0] instanceof String) && objArr[0].equals(thread("getAppPackageName"))) {
            if (name.equals("getApplicationLocales")) {
                return read();
            }
            if (name.equals("setApplicationLocales")) {
                write((LocaleList) objArr[2]);
                return null;
            }
            if (name.equals("getOverrideLocaleConfig")) {
                File file = new File(settings() + ".config");
                if (file.isFile()) {
                    return Class.forName("android.app.LocaleConfig").getConstructor(LocaleList.class).newInstance(read(file));
                }
                return null;
            }
            if (name.equals("setOverrideLocaleConfig")) {
                File file2 = new File(settings() + ".config");
                if (objArr[2] == null) {
                    new AtomicFile(file2).delete();
                } else {
                    write(file2, (LocaleList) objArr[2].getClass().getMethod("getSupportedLocales", new Class[0]).invoke(objArr[2], new Object[0]));
                }
                return null;
            }
        }
        try {
            return method.invoke(obj, objArr);
        } catch (InvocationTargetException e) {
            throw e.getCause();
        }
    }
}
