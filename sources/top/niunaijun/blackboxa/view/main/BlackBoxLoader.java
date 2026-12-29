package top.niunaijun.blackboxa.view.main;

import android.app.Application;
import android.content.Context;
import android.content.pm.PackageManager;
import android.util.Log;
import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.MutablePropertyReference1Impl;
import kotlin.jvm.internal.Reflection;
import kotlin.reflect.KProperty;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.app.BActivityThread;
import top.niunaijun.blackbox.app.configuration.AppLifecycleCallback;
import top.niunaijun.blackbox.app.configuration.ClientConfiguration;
import top.niunaijun.blackboxa.app.App;
import top.niunaijun.blackboxa.biz.cache.AppSharedPreferenceDelegate;

/* JADX INFO: compiled from: BlackBoxLoader.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0014\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000b\u0018\u0000 *2\u00020\u0001:\u0001*B\u0005¢\u0006\u0002\u0010\u0002J\u0006\u0010\u0018\u001a\u00020\u0019J\u000e\u0010\u001a\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\u001cJ\u0006\u0010\u001d\u001a\u00020\u0004J\u000e\u0010\u001e\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\u001cJ\u0006\u0010\u001f\u001a\u00020 J\u0006\u0010!\u001a\u00020\u0004J\u0006\u0010\"\u001a\u00020\u0004J\u000e\u0010#\u001a\u00020\u00192\u0006\u0010$\u001a\u00020\u0004J\u000e\u0010%\u001a\u00020\u00192\u0006\u0010!\u001a\u00020\u0004J\u000e\u0010&\u001a\u00020\u00192\u0006\u0010\"\u001a\u00020\u0004J\u000e\u0010'\u001a\u00020\u00192\u0006\u0010(\u001a\u00020\u0004J\u0006\u0010)\u001a\u00020\u0004R+\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048B@BX\u0082\u008e\u0002¢\u0006\u0012\n\u0004\b\n\u0010\u000b\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\tR+\u0010\f\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048B@BX\u0082\u008e\u0002¢\u0006\u0012\n\u0004\b\u000f\u0010\u000b\u001a\u0004\b\r\u0010\u0007\"\u0004\b\u000e\u0010\tR+\u0010\u0010\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048B@BX\u0082\u008e\u0002¢\u0006\u0012\n\u0004\b\u0013\u0010\u000b\u001a\u0004\b\u0011\u0010\u0007\"\u0004\b\u0012\u0010\tR+\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048B@BX\u0082\u008e\u0002¢\u0006\u0012\n\u0004\b\u0017\u0010\u000b\u001a\u0004\b\u0015\u0010\u0007\"\u0004\b\u0016\u0010\t¨\u0006+"}, d2 = {"Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;", "", "()V", "<set-?>", "", "mDaemonEnable", "getMDaemonEnable", "()Z", "setMDaemonEnable", "(Z)V", "mDaemonEnable$delegate", "Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;", "mHideRoot", "getMHideRoot", "setMHideRoot", "mHideRoot$delegate", "mHideXposed", "getMHideXposed", "setMHideXposed", "mHideXposed$delegate", "mShowShortcutPermissionDialog", "getMShowShortcutPermissionDialog", "setMShowShortcutPermissionDialog", "mShowShortcutPermissionDialog$delegate", "addLifecycleCallback", "", "attachBaseContext", "context", "Landroid/content/Context;", "daemonEnable", "doOnCreate", "getBlackBoxCore", "Ltop/niunaijun/blackbox/BlackBoxCore;", "hideRoot", "hideXposed", "invalidDaemonEnable", "enable", "invalidHideRoot", "invalidHideXposed", "invalidShortcutPermissionDialog", "show", "showShortcutPermissionDialog", "Companion", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class BlackBoxLoader {
    static final /* synthetic */ KProperty[] $$delegatedProperties = {Reflection.mutableProperty1(new MutablePropertyReference1Impl(BlackBoxLoader.class, "mHideRoot", "getMHideRoot()Z", 0)), Reflection.mutableProperty1(new MutablePropertyReference1Impl(BlackBoxLoader.class, "mHideXposed", "getMHideXposed()Z", 0)), Reflection.mutableProperty1(new MutablePropertyReference1Impl(BlackBoxLoader.class, "mDaemonEnable", "getMDaemonEnable()Z", 0)), Reflection.mutableProperty1(new MutablePropertyReference1Impl(BlackBoxLoader.class, "mShowShortcutPermissionDialog", "getMShowShortcutPermissionDialog()Z", 0))};

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String TAG;

    /* JADX INFO: renamed from: mHideRoot$delegate, reason: from kotlin metadata */
    private final AppSharedPreferenceDelegate mHideRoot = new AppSharedPreferenceDelegate(App.INSTANCE.getContext(), false, null, 4, null);

    /* JADX INFO: renamed from: mHideXposed$delegate, reason: from kotlin metadata */
    private final AppSharedPreferenceDelegate mHideXposed = new AppSharedPreferenceDelegate(App.INSTANCE.getContext(), false, null, 4, null);

    /* JADX INFO: renamed from: mDaemonEnable$delegate, reason: from kotlin metadata */
    private final AppSharedPreferenceDelegate mDaemonEnable = new AppSharedPreferenceDelegate(App.INSTANCE.getContext(), false, null, 4, null);

    /* JADX INFO: renamed from: mShowShortcutPermissionDialog$delegate, reason: from kotlin metadata */
    private final AppSharedPreferenceDelegate mShowShortcutPermissionDialog = new AppSharedPreferenceDelegate(App.INSTANCE.getContext(), true, null, 4, null);

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getMDaemonEnable() {
        return ((Boolean) this.mDaemonEnable.getValue(this, $$delegatedProperties[2])).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getMHideRoot() {
        return ((Boolean) this.mHideRoot.getValue(this, $$delegatedProperties[0])).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getMHideXposed() {
        return ((Boolean) this.mHideXposed.getValue(this, $$delegatedProperties[1])).booleanValue();
    }

    private final boolean getMShowShortcutPermissionDialog() {
        return ((Boolean) this.mShowShortcutPermissionDialog.getValue(this, $$delegatedProperties[3])).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setMDaemonEnable(boolean z) {
        this.mDaemonEnable.setValue(this, $$delegatedProperties[2], Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setMHideRoot(boolean z) {
        this.mHideRoot.setValue(this, $$delegatedProperties[0], Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setMHideXposed(boolean z) {
        this.mHideXposed.setValue(this, $$delegatedProperties[1], Boolean.valueOf(z));
    }

    private final void setMShowShortcutPermissionDialog(boolean z) {
        this.mShowShortcutPermissionDialog.setValue(this, $$delegatedProperties[3], Boolean.valueOf(z));
    }

    public final boolean hideRoot() {
        return true;
    }

    public final boolean hideXposed() {
        return true;
    }

    public final void invalidHideRoot(boolean hideRoot) {
    }

    public final void invalidHideXposed(boolean hideXposed) {
    }

    public final boolean daemonEnable() {
        return getMDaemonEnable();
    }

    public final void invalidDaemonEnable(boolean enable) {
        setMDaemonEnable(enable);
    }

    public final boolean showShortcutPermissionDialog() {
        return getMShowShortcutPermissionDialog();
    }

    public final void invalidShortcutPermissionDialog(boolean show) {
        setMShowShortcutPermissionDialog(show);
    }

    public final BlackBoxCore getBlackBoxCore() {
        BlackBoxCore blackBoxCore = BlackBoxCore.get();
        Intrinsics.checkNotNullExpressionValue(blackBoxCore, "BlackBoxCore.get()");
        return blackBoxCore;
    }

    public final void addLifecycleCallback() {
        BlackBoxCore.get().addAppLifecycleCallback(new AppLifecycleCallback() { // from class: top.niunaijun.blackboxa.view.main.BlackBoxLoader.addLifecycleCallback.1
            @Override // top.niunaijun.blackbox.app.configuration.AppLifecycleCallback
            public void beforeCreateApplication(String packageName, String processName, Context context, int userId) {
                Log.d(BlackBoxLoader.INSTANCE.getTAG(), "beforeCreateApplication: pkg " + packageName + ", processName " + processName + ",userID:" + BActivityThread.getUserId());
            }

            @Override // top.niunaijun.blackbox.app.configuration.AppLifecycleCallback
            public void beforeApplicationOnCreate(String packageName, String processName, Application application, int userId) {
                Log.d(BlackBoxLoader.INSTANCE.getTAG(), "beforeApplicationOnCreate: pkg " + packageName + ", processName " + processName);
            }

            @Override // top.niunaijun.blackbox.app.configuration.AppLifecycleCallback
            public void afterApplicationOnCreate(String packageName, String processName, Application application, int userId) {
                Log.d(BlackBoxLoader.INSTANCE.getTAG(), "afterApplicationOnCreate: pkg " + packageName + ", processName " + processName);
            }
        });
    }

    public final void attachBaseContext(final Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        BlackBoxCore.get().doAttachBaseContext(context, new ClientConfiguration() { // from class: top.niunaijun.blackboxa.view.main.BlackBoxLoader.attachBaseContext.1
            @Override // top.niunaijun.blackbox.app.configuration.ClientConfiguration
            public boolean isHideRoot() {
                return true;
            }

            @Override // top.niunaijun.blackbox.app.configuration.ClientConfiguration
            public boolean isHideXposed() {
                return true;
            }

            @Override // top.niunaijun.blackbox.app.configuration.ClientConfiguration
            public String getHostPackageName() {
                String packageName = context.getPackageName();
                Intrinsics.checkNotNullExpressionValue(packageName, "context.packageName");
                return packageName;
            }

            @Override // top.niunaijun.blackbox.app.configuration.ClientConfiguration
            public boolean isEnableDaemonService() {
                return BlackBoxLoader.this.getMDaemonEnable();
            }

            @Override // top.niunaijun.blackbox.app.configuration.ClientConfiguration
            public boolean requestInstallPackage(File file) {
                PackageManager packageManager = context.getPackageManager();
                Intrinsics.checkNotNull(file);
                packageManager.getPackageArchiveInfo(file.getAbsolutePath(), 0);
                return false;
            }
        });
    }

    public final void doOnCreate(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        BlackBoxCore.get().doCreate();
    }

    /* JADX INFO: compiled from: BlackBoxLoader.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0007"}, d2 = {"Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;", "", "()V", "TAG", "", "getTAG", "()Ljava/lang/String;", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final String getTAG() {
            return BlackBoxLoader.TAG;
        }
    }

    static {
        String simpleName = BlackBoxLoader.class.getSimpleName();
        Intrinsics.checkNotNullExpressionValue(simpleName, "BlackBoxLoader::class.java.simpleName");
        TAG = simpleName;
    }
}
