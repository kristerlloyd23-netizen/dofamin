package com.dofamine.oxide;

import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import java.io.IOException;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicBoolean;
import top.niunaijun.blackbox.core.GmsCore;
import top.niunaijun.blackbox.utils.compat.AccountManagerCompat;

/* JADX INFO: loaded from: classes3.dex */
final class VirtualGoogleLogin {
    private static final String DESCRIPTOR = "android.accounts.IAccountManagerResponse";
    private static Object pendingResponse;

    VirtualGoogleLogin() {
    }

    static String start() throws Exception {
        Class<?> cls = Class.forName(DESCRIPTOR);
        CompletableFuture completableFuture = new CompletableFuture();
        AtomicBoolean atomicBoolean = new AtomicBoolean();
        final Callback callback = new Callback(completableFuture, atomicBoolean);
        Object objNewProxyInstance = Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, new InvocationHandler() { // from class: com.dofamine.oxide.VirtualGoogleLogin$$ExternalSyntheticLambda0
            @Override // java.lang.reflect.InvocationHandler
            public final Object invoke(Object obj, Method method, Object[] objArr) {
                return VirtualGoogleLogin.lambda$start$0(callback, obj, method, objArr);
            }
        });
        callback.attachInterface((IInterface) objNewProxyInstance, DESCRIPTOR);
        pendingResponse = objNewProxyInstance;
        Object objCall = UnifiedBridge.call(Class.forName("top.niunaijun.blackbox.fake.frameworks.BAccountManager").getMethod("get", new Class[0]).invoke(null, new Object[0]), "getService", new Class[0], new Object[0]);
        if (objCall == null) {
            throw new IOException("Виртуальная служба аккаунтов недоступна");
        }
        Bundle bundle = new Bundle();
        bundle.putString(AccountManagerCompat.KEY_ANDROID_PACKAGE_NAME, UnifiedBridge.host().getPackageName());
        UnifiedBridge.call(objCall, "addAccount", new Class[]{cls, String.class, String.class, String[].class, Boolean.TYPE, Bundle.class, Integer.TYPE}, objNewProxyInstance, "com.google", null, null, true, bundle, 0);
        try {
            try {
                String str = (String) completableFuture.get(25L, TimeUnit.SECONDS);
                pendingResponse = null;
                return str;
            } catch (ExecutionException e) {
                throw new IOException(e.getCause().getMessage(), e.getCause());
            } catch (TimeoutException e2) {
                atomicBoolean.set(true);
                throw new IOException("Google не открыл экран входа за 25 секунд", e2);
            }
        } catch (Throwable th) {
            pendingResponse = null;
            throw th;
        }
    }

    static /* synthetic */ Object lambda$start$0(Callback callback, Object obj, Method method, Object[] objArr) throws Throwable {
        if (method.getName().equals("asBinder")) {
            return callback;
        }
        if (method.getName().equals("onResult")) {
            callback.result((Bundle) objArr[0]);
            return null;
        }
        if (!method.getName().equals("onError")) {
            return null;
        }
        callback.error(((Integer) objArr[0]).intValue(), (String) objArr[1]);
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Callback extends Binder {
        final AtomicBoolean cancelled;
        final CompletableFuture<String> opened;

        Callback(CompletableFuture<String> completableFuture, AtomicBoolean atomicBoolean) {
            this.opened = completableFuture;
            this.cancelled = atomicBoolean;
        }

        void result(Bundle bundle) {
            if (this.cancelled.get() || bundle == null) {
                if (bundle == null) {
                    error(-1, "Пустой ответ Google");
                    return;
                }
                return;
            }
            bundle.setClassLoader(Intent.class.getClassLoader());
            final Intent intent = (Intent) bundle.getParcelable("intent");
            if (intent == null) {
                if (bundle.getInt("errorCode", 0) != 0) {
                    error(bundle.getInt("errorCode"), bundle.getString("errorMessage"));
                    return;
                } else if (!bundle.containsKey("authAccount") || !"com.google".equals(bundle.getString("accountType"))) {
                    error(-1, "Google не подтвердил вход");
                    return;
                } else {
                    this.opened.complete("Аккаунт Google добавлен в виртуалку");
                    return;
                }
            }
            if (intent.getComponent() == null) {
                try {
                    ResolveInfo resolveInfo = (ResolveInfo) UnifiedBridge.call(Class.forName("top.niunaijun.blackbox.fake.frameworks.BPackageManager").getMethod("get", new Class[0]).invoke(null, new Object[0]), "resolveActivity", new Class[]{Intent.class, Integer.TYPE, String.class, Integer.TYPE}, intent, 0, null, 0);
                    if (resolveInfo != null && resolveInfo.activityInfo != null && GmsCore.GMS_PKG.equals(resolveInfo.activityInfo.packageName)) {
                        intent.setComponent(new ComponentName(resolveInfo.activityInfo.packageName, resolveInfo.activityInfo.name));
                    }
                } catch (Exception e) {
                    error(-1, "Не удалось определить экран Google");
                    return;
                }
            }
            if (intent.getComponent() == null || !GmsCore.GMS_PKG.equals(intent.getComponent().getPackageName())) {
                error(-1, "Неожиданный экран входа Google: " + intent.getAction() + " / " + intent.getComponent());
            } else {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.dofamine.oxide.VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m134lambda$result$0$comdofamineoxideVirtualGoogleLogin$Callback(intent);
                    }
                });
            }
        }

        /* JADX INFO: renamed from: lambda$result$0$com-dofamine-oxide-VirtualGoogleLogin$Callback, reason: not valid java name */
        /* synthetic */ void m134lambda$result$0$comdofamineoxideVirtualGoogleLogin$Callback(Intent intent) {
            if (this.cancelled.get()) {
                return;
            }
            try {
                UnifiedBridge.launchIntent(intent);
                this.opened.complete("Открыт вход Google внутри виртуалки");
            } catch (Exception e) {
                this.opened.completeExceptionally(e);
            }
        }

        void error(int i, String str) {
            if (this.cancelled.get()) {
                return;
            }
            this.opened.completeExceptionally(new IOException("Google: " + str + " (" + i + ")"));
        }

        @Override // android.os.Binder
        protected boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i == 1598968902) {
                if (parcel2 != null) {
                    parcel2.writeString(VirtualGoogleLogin.DESCRIPTOR);
                }
                return true;
            }
            if (i == 1) {
                parcel.enforceInterface(VirtualGoogleLogin.DESCRIPTOR);
                result(parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                if (parcel2 != null) {
                    parcel2.writeNoException();
                }
                return true;
            }
            if (i != 2) {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            parcel.enforceInterface(VirtualGoogleLogin.DESCRIPTOR);
            error(parcel.readInt(), parcel.readString());
            if (parcel2 != null) {
                parcel2.writeNoException();
            }
            return true;
        }
    }
}
