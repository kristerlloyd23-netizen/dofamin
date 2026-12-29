package top.niunaijun.blackboxa.app;

import android.content.Context;
import android.content.SharedPreferences;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackboxa.view.main.BlackBoxLoader;

/* JADX INFO: compiled from: AppManager.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019J\u000e\u0010\u001a\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019J\u0010\u0010\u001b\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0002R!\u0010\u0003\u001a\u00020\u00048FX\u0087\u0084\u0002¢\u0006\u0012\n\u0004\b\b\u0010\t\u0012\u0004\b\u0005\u0010\u0002\u001a\u0004\b\u0006\u0010\u0007R!\u0010\n\u001a\u00020\u000b8FX\u0087\u0084\u0002¢\u0006\u0012\n\u0004\b\u000f\u0010\t\u0012\u0004\b\f\u0010\u0002\u001a\u0004\b\r\u0010\u000eR!\u0010\u0010\u001a\u00020\u00118FX\u0087\u0084\u0002¢\u0006\u0012\n\u0004\b\u0015\u0010\t\u0012\u0004\b\u0012\u0010\u0002\u001a\u0004\b\u0013\u0010\u0014¨\u0006\u001c"}, d2 = {"Ltop/niunaijun/blackboxa/app/AppManager;", "", "()V", "mBlackBoxCore", "Ltop/niunaijun/blackbox/BlackBoxCore;", "getMBlackBoxCore$annotations", "getMBlackBoxCore", "()Ltop/niunaijun/blackbox/BlackBoxCore;", "mBlackBoxCore$delegate", "Lkotlin/Lazy;", "mBlackBoxLoader", "Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;", "getMBlackBoxLoader$annotations", "getMBlackBoxLoader", "()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;", "mBlackBoxLoader$delegate", "mRemarkSharedPreferences", "Landroid/content/SharedPreferences;", "getMRemarkSharedPreferences$annotations", "getMRemarkSharedPreferences", "()Landroid/content/SharedPreferences;", "mRemarkSharedPreferences$delegate", "doAttachBaseContext", "", "context", "Landroid/content/Context;", "doOnCreate", "initThirdService", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class AppManager {
    public static final AppManager INSTANCE = new AppManager();

    /* JADX INFO: renamed from: mBlackBoxLoader$delegate, reason: from kotlin metadata */
    private static final Lazy mBlackBoxLoader = LazyKt.lazy(new Function0<BlackBoxLoader>() { // from class: top.niunaijun.blackboxa.app.AppManager$mBlackBoxLoader$2
        @Override // kotlin.jvm.functions.Function0
        public final BlackBoxLoader invoke() {
            return new BlackBoxLoader();
        }
    });

    /* JADX INFO: renamed from: mBlackBoxCore$delegate, reason: from kotlin metadata */
    private static final Lazy mBlackBoxCore = LazyKt.lazy(new Function0<BlackBoxCore>() { // from class: top.niunaijun.blackboxa.app.AppManager$mBlackBoxCore$2
        @Override // kotlin.jvm.functions.Function0
        public final BlackBoxCore invoke() {
            return AppManager.getMBlackBoxLoader().getBlackBoxCore();
        }
    });

    /* JADX INFO: renamed from: mRemarkSharedPreferences$delegate, reason: from kotlin metadata */
    private static final Lazy mRemarkSharedPreferences = LazyKt.lazy(new Function0<SharedPreferences>() { // from class: top.niunaijun.blackboxa.app.AppManager$mRemarkSharedPreferences$2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final SharedPreferences invoke() {
            return App.INSTANCE.getContext().getSharedPreferences("UserRemark", 0);
        }
    });

    public static final BlackBoxCore getMBlackBoxCore() {
        return (BlackBoxCore) mBlackBoxCore.getValue();
    }

    @JvmStatic
    public static /* synthetic */ void getMBlackBoxCore$annotations() {
    }

    public static final BlackBoxLoader getMBlackBoxLoader() {
        return (BlackBoxLoader) mBlackBoxLoader.getValue();
    }

    @JvmStatic
    public static /* synthetic */ void getMBlackBoxLoader$annotations() {
    }

    public static final SharedPreferences getMRemarkSharedPreferences() {
        return (SharedPreferences) mRemarkSharedPreferences.getValue();
    }

    @JvmStatic
    public static /* synthetic */ void getMRemarkSharedPreferences$annotations() {
    }

    private final void initThirdService(Context context) {
    }

    private AppManager() {
    }

    public final void doAttachBaseContext(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            getMBlackBoxLoader().attachBaseContext(context);
            getMBlackBoxLoader().addLifecycleCallback();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public final void doOnCreate(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        getMBlackBoxLoader().doOnCreate(context);
        initThirdService(context);
    }
}
