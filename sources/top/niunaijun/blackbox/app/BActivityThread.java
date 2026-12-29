package top.niunaijun.blackbox.app;

import android.app.Activity;
import android.app.Application;
import android.app.Instrumentation;
import android.app.Service;
import android.app.job.JobService;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.ProviderInfo;
import android.content.pm.ServiceInfo;
import android.os.Binder;
import android.os.Build;
import android.os.ConditionVariable;
import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.RemoteException;
import android.os.StrictMode;
import android.text.TextUtils;
import black.android.app.ActivityThreadAppBindDataContext;
import black.android.app.BRActivity;
import black.android.app.BRActivityManagerNative;
import black.android.app.BRActivityThread;
import black.android.app.BRActivityThreadActivityClientRecord;
import black.android.app.BRActivityThreadAppBindData;
import black.android.app.BRActivityThreadNMR1;
import black.android.app.BRActivityThreadQ;
import black.android.app.BRContextImpl;
import black.android.app.BRLoadedApk;
import black.android.app.BRService;
import black.android.content.BRBroadcastReceiver;
import black.android.content.BRContentProviderClient;
import black.android.graphics.BRCompatibility;
import black.android.security.net.config.BRNetworkSecurityConfigProvider;
import black.com.android.internal.content.BRReferrerIntent;
import black.dalvik.system.BRVMRuntime;
import com.dofamine.oxide.WebViewBootstrap;
import java.io.File;
import java.lang.reflect.Method;
import java.security.Security;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import top.canyie.pine.xposed.PineXposed;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.app.configuration.AppLifecycleCallback;
import top.niunaijun.blackbox.app.dispatcher.AppServiceDispatcher;
import top.niunaijun.blackbox.core.CrashHandler;
import top.niunaijun.blackbox.core.IBActivityThread;
import top.niunaijun.blackbox.core.IOCore;
import top.niunaijun.blackbox.core.NativeCore;
import top.niunaijun.blackbox.core.env.VirtualRuntime;
import top.niunaijun.blackbox.core.system.user.BUserHandle;
import top.niunaijun.blackbox.entity.AppConfig;
import top.niunaijun.blackbox.entity.am.ReceiverData;
import top.niunaijun.blackbox.entity.pm.InstalledModule;
import top.niunaijun.blackbox.fake.delegate.AppInstrumentation;
import top.niunaijun.blackbox.fake.delegate.ContentProviderDelegate;
import top.niunaijun.blackbox.fake.frameworks.BXposedManager;
import top.niunaijun.blackbox.fake.hook.HookManager;
import top.niunaijun.blackbox.fake.service.HCallbackProxy;
import top.niunaijun.blackbox.utils.Reflector;
import top.niunaijun.blackbox.utils.Slog;
import top.niunaijun.blackbox.utils.compat.ActivityManagerCompat;
import top.niunaijun.blackbox.utils.compat.BuildCompat;
import top.niunaijun.blackbox.utils.compat.ContextCompat;
import top.niunaijun.blackbox.utils.compat.StrictModeCompat;
import top.niunaijun.blackboxa.importer.ActivityIntentCompat;
import top.niunaijun.blackboxa.importer.CallerIdentity;
import top.niunaijun.blackboxa.importer.LocaleServiceCompat;
import top.niunaijun.blackboxa.importer.VirtualDeviceId;

/* JADX INFO: loaded from: classes2.dex */
public class BActivityThread extends IBActivityThread.Stub {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TAG = "BActivityThread";
    private static final Object mConfigLock = new Object();
    private static BActivityThread sBActivityThread;
    private AppConfig mAppConfig;
    private AppBindData mBoundApplication;
    private Application mInitialApplication;
    private final List<ProviderInfo> mProviders = new ArrayList();
    private final Handler mH = BlackBoxCore.get().getHandler();

    public static class AppBindData {
        ApplicationInfo appInfo;
        Object info;
        String processName;
        List<ProviderInfo> providers;
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public void handleNewIntent(IBinder iBinder, Intent intent) {
        ActivityIntentCompat.schedule(iBinder, intent);
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public void restartJobService(String str) throws RemoteException {
    }

    public static boolean isThreadInit() {
        return sBActivityThread != null;
    }

    public static BActivityThread currentActivityThread() {
        if (sBActivityThread == null) {
            synchronized (BActivityThread.class) {
                if (sBActivityThread == null) {
                    sBActivityThread = new BActivityThread();
                }
            }
        }
        return sBActivityThread;
    }

    public static AppConfig getAppConfig() {
        AppConfig appConfig;
        synchronized (mConfigLock) {
            appConfig = currentActivityThread().mAppConfig;
        }
        return appConfig;
    }

    public static List<ProviderInfo> getProviders() {
        return currentActivityThread().mProviders;
    }

    public static String getAppProcessName() {
        if (getAppConfig() != null) {
            return getAppConfig().processName;
        }
        if (currentActivityThread().mBoundApplication != null) {
            return currentActivityThread().mBoundApplication.processName;
        }
        return null;
    }

    public static String getAppPackageName() {
        if (getAppConfig() != null) {
            return getAppConfig().packageName;
        }
        if (currentActivityThread().mInitialApplication != null) {
            return currentActivityThread().mInitialApplication.getPackageName();
        }
        return null;
    }

    public static Application getApplication() {
        return currentActivityThread().mInitialApplication;
    }

    public static int getAppPid() {
        if (getAppConfig() == null) {
            return -1;
        }
        return getAppConfig().bpid;
    }

    public static int getBUid() {
        if (getAppConfig() == null) {
            return 10000;
        }
        return getAppConfig().buid;
    }

    public static int getBAppId() {
        return BUserHandle.getAppId(getBUid());
    }

    public static int getCallingBUid() {
        return getAppConfig() == null ? BlackBoxCore.getHostUid() : getAppConfig().callingBUid;
    }

    public static int getUid() {
        if (getAppConfig() == null) {
            return -1;
        }
        return getAppConfig().uid;
    }

    public static int getUserId() {
        if (getAppConfig() == null) {
            return 0;
        }
        return getAppConfig().userId;
    }

    public void initProcess(AppConfig appConfig) {
        synchronized (mConfigLock) {
            if (this.mAppConfig != null && !this.mAppConfig.packageName.equals(appConfig.packageName)) {
                throw new RuntimeException("reject init process: " + appConfig.processName + ", this process is : " + this.mAppConfig.processName);
            }
            this.mAppConfig = appConfig;
            CallerIdentity.register();
            LocaleServiceCompat.install();
            VirtualDeviceId.prepare();
            final IBinder iBinderAsBinder = asBinder();
            try {
                iBinderAsBinder.linkToDeath(new IBinder.DeathRecipient() { // from class: top.niunaijun.blackbox.app.BActivityThread.1
                    @Override // android.os.IBinder.DeathRecipient
                    public void binderDied() {
                        synchronized (BActivityThread.mConfigLock) {
                            try {
                                iBinderAsBinder.linkToDeath(this, 0);
                            } catch (RemoteException unused) {
                            }
                            BActivityThread.this.mAppConfig = null;
                        }
                    }
                }, 0);
            } catch (RemoteException e) {
                e.printStackTrace();
            }
        }
    }

    public boolean isInit() {
        return this.mBoundApplication != null;
    }

    public Service createService(ServiceInfo serviceInfo, IBinder iBinder) {
        if (!currentActivityThread().isInit()) {
            currentActivityThread().bindApplication(serviceInfo.packageName, serviceInfo.processName);
        }
        try {
            Service service = (Service) BRLoadedApk.get(this.mBoundApplication.info).getClassLoader().loadClass(serviceInfo.name).newInstance();
            try {
                Context contextCreatePackageContext = BlackBoxCore.getContext().createPackageContext(serviceInfo.packageName, 3);
                BRContextImpl.get(contextCreatePackageContext).setOuterContext(service);
                BRService.get(service).attach(contextCreatePackageContext, BlackBoxCore.mainThread(), serviceInfo.name, iBinder, this.mInitialApplication, BRActivityManagerNative.get().getDefault());
                ContextCompat.fix(contextCreatePackageContext);
                service.onCreate();
                return service;
            } catch (Exception e) {
                throw new RuntimeException("Unable to create service " + serviceInfo.name + ": " + e.toString(), e);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
            Slog.e(TAG, "Unable to instantiate service " + serviceInfo.name + ": " + e2.toString());
            return null;
        }
    }

    public JobService createJobService(ServiceInfo serviceInfo) {
        if (!currentActivityThread().isInit()) {
            currentActivityThread().bindApplication(serviceInfo.packageName, serviceInfo.processName);
        }
        try {
            JobService jobService = (JobService) BRLoadedApk.get(this.mBoundApplication.info).getClassLoader().loadClass(serviceInfo.name).newInstance();
            try {
                Context contextCreatePackageContext = BlackBoxCore.getContext().createPackageContext(serviceInfo.packageName, 3);
                BRContextImpl.get(contextCreatePackageContext).setOuterContext(jobService);
                BRService.get(jobService).attach(contextCreatePackageContext, BlackBoxCore.mainThread(), serviceInfo.name, currentActivityThread().getActivityThread(), this.mInitialApplication, BRActivityManagerNative.get().getDefault());
                ContextCompat.fix(contextCreatePackageContext);
                jobService.onCreate();
                jobService.onBind(null);
                return jobService;
            } catch (Exception e) {
                throw new RuntimeException("Unable to create JobService " + serviceInfo.name + ": " + e.toString(), e);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
            Slog.e(TAG, "Unable to create JobService " + serviceInfo.name + ": " + e2.toString());
            return null;
        }
    }

    public void bindApplication(final String str, final String str2) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            final ConditionVariable conditionVariable = new ConditionVariable();
            BlackBoxCore.get().getHandler().post(new Runnable() { // from class: top.niunaijun.blackbox.app.-$$Lambda$BActivityThread$pBUJvxPfdekrFcDP3EZEUZdrgko
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$bindApplication$0$BActivityThread(str, str2, conditionVariable);
                }
            });
            conditionVariable.block();
            return;
        }
        handleBindApplication(str, str2);
    }

    public /* synthetic */ void lambda$bindApplication$0$BActivityThread(String str, String str2, ConditionVariable conditionVariable) {
        handleBindApplication(str, str2);
        conditionVariable.open();
    }

    public synchronized void handleBindApplication(String str, String str2) {
        if (isInit()) {
            return;
        }
        try {
            CrashHandler.create();
        } catch (Throwable unused) {
        }
        PackageInfo packageInfo = BlackBoxCore.getBPackageManager().getPackageInfo(str, 8, getUserId());
        ApplicationInfo applicationInfo = packageInfo.applicationInfo;
        if (packageInfo.providers == null) {
            packageInfo.providers = new ProviderInfo[0];
        }
        this.mProviders.addAll(Arrays.asList(packageInfo.providers));
        Object objMBoundApplication = BRActivityThread.get(BlackBoxCore.mainThread()).mBoundApplication();
        Context contextCreatePackageContext = createPackageContext(applicationInfo);
        Object objMPackageInfo = BRContextImpl.get(contextCreatePackageContext).mPackageInfo();
        BRLoadedApk.get(objMPackageInfo)._set_mSecurityViolation(false);
        BRLoadedApk.get(objMPackageInfo)._set_mApplicationInfo(applicationInfo);
        int i = applicationInfo.targetSdkVersion;
        if (i < 9) {
            StrictMode.setThreadPolicy(new StrictMode.ThreadPolicy.Builder(StrictMode.getThreadPolicy()).permitNetwork().build());
        }
        if (Build.VERSION.SDK_INT >= 24 && i < 24) {
            StrictModeCompat.disableDeathOnFileUriExposure();
        }
        if (Build.VERSION.SDK_INT >= 28) {
            WebViewBootstrap.guest(getUserId() + ":" + str + ":" + str2);
        }
        VirtualRuntime.setupRuntime(str2, applicationInfo);
        BRVMRuntime.get(BRVMRuntime.get().getRuntime()).setTargetSdkVersion(applicationInfo.targetSdkVersion);
        if (BuildCompat.isS()) {
            BRCompatibility.get().setTargetSdkVersion(applicationInfo.targetSdkVersion);
        }
        NativeCore.init(Build.VERSION.SDK_INT);
        IOCore.get().enableRedirect(contextCreatePackageContext);
        AppBindData appBindData = new AppBindData();
        appBindData.appInfo = applicationInfo;
        appBindData.processName = str2;
        appBindData.info = objMPackageInfo;
        appBindData.providers = this.mProviders;
        ActivityThreadAppBindDataContext activityThreadAppBindDataContext = BRActivityThreadAppBindData.get(objMBoundApplication);
        activityThreadAppBindDataContext._set_instrumentationName(new ComponentName(appBindData.appInfo.packageName, Instrumentation.class.getName()));
        activityThreadAppBindDataContext._set_appInfo(appBindData.appInfo);
        activityThreadAppBindDataContext._set_info(appBindData.info);
        activityThreadAppBindDataContext._set_processName(appBindData.processName);
        activityThreadAppBindDataContext._set_providers(appBindData.providers);
        this.mBoundApplication = appBindData;
        if (BRNetworkSecurityConfigProvider.getRealClass() != null) {
            Security.removeProvider("AndroidNSSP");
            BRNetworkSecurityConfigProvider.get().install(contextCreatePackageContext);
        }
        try {
            onBeforeCreateApplication(str, str2, contextCreatePackageContext);
            Application applicationMakeApplication = BRLoadedApk.getWithException(objMPackageInfo).makeApplication(false, null);
            this.mInitialApplication = applicationMakeApplication;
            BRActivityThread.get(BlackBoxCore.mainThread())._set_mInitialApplication(this.mInitialApplication);
            ContextCompat.fix((Context) BRActivityThread.get(BlackBoxCore.mainThread()).getSystemContext());
            ContextCompat.fix(this.mInitialApplication);
            installProviders(this.mInitialApplication, appBindData.processName, appBindData.providers);
            onBeforeApplicationOnCreate(str, str2, applicationMakeApplication);
            AppInstrumentation.get().callApplicationOnCreate(applicationMakeApplication);
            onAfterApplicationOnCreate(str, str2, applicationMakeApplication);
            HookManager.get().checkEnv(HCallbackProxy.class);
        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Unable to makeApplication", e);
        }
    }

    public static Context createPackageContext(ApplicationInfo applicationInfo) {
        try {
            return BlackBoxCore.getContext().createPackageContext(applicationInfo.packageName, 3);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    private void installProviders(Context context, String str, List<ProviderInfo> list) {
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            for (ProviderInfo providerInfo : list) {
                try {
                    if (str.equals(providerInfo.processName) || providerInfo.processName.equals(context.getPackageName()) || providerInfo.multiprocess) {
                        installProvider(BlackBoxCore.mainThread(), context, providerInfo, null);
                    }
                } catch (Throwable unused) {
                }
            }
        } finally {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
            ContentProviderDelegate.init();
        }
    }

    public Object getPackageInfo() {
        return this.mBoundApplication.info;
    }

    public static void installProvider(Object obj, Context context, ProviderInfo providerInfo, Object obj2) throws Throwable {
        Method methodFindMethodByFirstName = Reflector.findMethodByFirstName(obj.getClass(), "installProvider");
        if (methodFindMethodByFirstName != null) {
            methodFindMethodByFirstName.setAccessible(true);
            methodFindMethodByFirstName.invoke(obj, context, obj2, providerInfo, false, true, true);
        }
    }

    public void loadXposed(Context context) {
        String appPackageName = getAppPackageName();
        String appProcessName = getAppProcessName();
        if (!TextUtils.isEmpty(appPackageName) && !TextUtils.isEmpty(appProcessName) && BXposedManager.get().isXPEnable()) {
            boolean zEquals = appPackageName.equals(appProcessName);
            for (InstalledModule installedModule : BXposedManager.get().getInstalledModules()) {
                if (installedModule.enable) {
                    try {
                        PineXposed.loadModule(new File(installedModule.getApplication().sourceDir));
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
            }
            try {
                PineXposed.onPackageLoad(appPackageName, appProcessName, context.getApplicationInfo(), zEquals, context.getClassLoader());
            } catch (Throwable unused) {
            }
        }
        if (BlackBoxCore.get().isHideXposed()) {
            NativeCore.hideXposed();
        }
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public IBinder getActivityThread() {
        return BRActivityThread.get(BlackBoxCore.mainThread()).getApplicationThread();
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public void bindApplication() {
        if (isInit()) {
            return;
        }
        bindApplication(getAppPackageName(), getAppProcessName());
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public void stopService(Intent intent) {
        AppServiceDispatcher.get().stopService(intent);
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public IBinder acquireContentProviderClient(ProviderInfo providerInfo) throws RemoteException {
        if (!isInit()) {
            bindApplication(getAppConfig().packageName, getAppConfig().processName);
        }
        for (String str : providerInfo.authority.split(";")) {
            IInterface iInterfaceMContentProvider = BRContentProviderClient.get(BlackBoxCore.getContext().getContentResolver().acquireContentProviderClient(str)).mContentProvider();
            if (iInterfaceMContentProvider != null) {
                return iInterfaceMContentProvider.asBinder();
            }
        }
        return null;
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public IBinder peekService(Intent intent) {
        return AppServiceDispatcher.get().peekService(intent);
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public void finishActivity(final IBinder iBinder) {
        this.mH.post(new Runnable() { // from class: top.niunaijun.blackbox.app.-$$Lambda$BActivityThread$mBrFCcBuce8w8mRhuRNI9wJwLts
            @Override // java.lang.Runnable
            public final void run() {
                BActivityThread.lambda$finishActivity$1(iBinder);
            }
        });
    }

    static /* synthetic */ void lambda$finishActivity$1(IBinder iBinder) {
        Map<IBinder, Object> mapMActivities = BRActivityThread.get(BlackBoxCore.mainThread()).mActivities();
        if (mapMActivities.isEmpty() || mapMActivities.get(iBinder) == null) {
            return;
        }
        Activity activityByToken = getActivityByToken(iBinder);
        while (activityByToken.getParent() != null) {
            activityByToken = activityByToken.getParent();
        }
        ActivityManagerCompat.finishActivity(iBinder, BRActivity.get(activityByToken).mResultCode().intValue(), BRActivity.get(activityByToken).mResultData());
        BRActivity.get(activityByToken)._set_mFinished(true);
    }

    static /* synthetic */ void lambda$handleNewIntent$2(Intent intent, IBinder iBinder) {
        if (Build.VERSION.SDK_INT >= 22) {
            intent = BRReferrerIntent.get()._new(intent, BlackBoxCore.getHostPkg());
        }
        Object objMainThread = BlackBoxCore.mainThread();
        if (BRActivityThread.get(BlackBoxCore.mainThread())._check_performNewIntents(null, null) != null) {
            BRActivityThread.get(objMainThread).performNewIntents(iBinder, Collections.singletonList(intent));
        } else if (BRActivityThreadNMR1.get(objMainThread)._check_performNewIntents(null, null, false) != null) {
            BRActivityThreadNMR1.get(objMainThread).performNewIntents(iBinder, Collections.singletonList(intent), true);
        } else if (BRActivityThreadQ.get(objMainThread)._check_handleNewIntent(null, null) != null) {
            BRActivityThreadQ.get(objMainThread).handleNewIntent(iBinder, Collections.singletonList(intent));
        }
    }

    @Override // top.niunaijun.blackbox.core.IBActivityThread
    public void scheduleReceiver(final ReceiverData receiverData) throws RemoteException {
        if (!isInit()) {
            bindApplication();
        }
        this.mH.post(new Runnable() { // from class: top.niunaijun.blackbox.app.-$$Lambda$BActivityThread$MyRhPh4tGuumVz_Cwv75BCIFEnE
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$scheduleReceiver$3$BActivityThread(receiverData);
            }
        });
    }

    public /* synthetic */ void lambda$scheduleReceiver$3$BActivityThread(ReceiverData receiverData) {
        Intent intent = receiverData.intent;
        ActivityInfo activityInfo = receiverData.activityInfo;
        BroadcastReceiver.PendingResult pendingResultBuild = receiverData.data.build();
        BroadcastReceiver broadcastReceiver = null;
        try {
            Context baseContext = this.mInitialApplication.getBaseContext();
            ClassLoader classLoader = baseContext.getClassLoader();
            intent.setExtrasClassLoader(classLoader);
            BroadcastReceiver broadcastReceiver2 = (BroadcastReceiver) classLoader.loadClass(activityInfo.name).newInstance();
            try {
                BRBroadcastReceiver.get(broadcastReceiver2).setPendingResult(pendingResultBuild);
                broadcastReceiver2.onReceive(baseContext, intent);
                BroadcastReceiver.PendingResult pendingResult = BRBroadcastReceiver.get(broadcastReceiver2).getPendingResult();
                if (pendingResult != null) {
                    pendingResult.finish();
                }
                BlackBoxCore.getBActivityManager().finishBroadcast(receiverData.data);
            } catch (Throwable th) {
                th = th;
                broadcastReceiver = broadcastReceiver2;
                th.printStackTrace();
                Slog.e(TAG, "Error receiving broadcast " + intent + " in " + broadcastReceiver);
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public static Activity getActivityByToken(IBinder iBinder) {
        return BRActivityThreadActivityClientRecord.get(BRActivityThread.get(BlackBoxCore.mainThread()).mActivities().get(iBinder)).activity();
    }

    private void onBeforeCreateApplication(String str, String str2, Context context) {
        Iterator<AppLifecycleCallback> it = BlackBoxCore.get().getAppLifecycleCallbacks().iterator();
        while (it.hasNext()) {
            it.next().beforeCreateApplication(str, str2, context, getUserId());
        }
    }

    private void onBeforeApplicationOnCreate(String str, String str2, Application application) {
        Iterator<AppLifecycleCallback> it = BlackBoxCore.get().getAppLifecycleCallbacks().iterator();
        while (it.hasNext()) {
            it.next().beforeApplicationOnCreate(str, str2, application, getUserId());
        }
    }

    private void onAfterApplicationOnCreate(String str, String str2, Application application) {
        Iterator<AppLifecycleCallback> it = BlackBoxCore.get().getAppLifecycleCallbacks().iterator();
        while (it.hasNext()) {
            it.next().afterApplicationOnCreate(str, str2, application, getUserId());
        }
    }
}
