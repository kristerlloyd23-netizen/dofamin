package top.niunaijun.blackboxa.view.xp;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.lifecycle.Observer;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelProvider;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import cbfg.rvadapter.RVAdapter;
import com.afollestad.materialdialogs.MaterialDialog;
import com.google.android.material.appbar.MaterialToolbar;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackboxa.bean.XpModuleInfo;
import top.niunaijun.blackboxa.databinding.ActivityXpBinding;
import top.niunaijun.blackboxa.util.InjectionUtil;
import top.niunaijun.blackboxa.util.ToastExKt;
import top.niunaijun.blackboxa.view.base.BaseActivity;
import top.niunaijun.blackboxa.view.base.LoadingActivity;
import top.niunaijun.blackboxa.view.list.ListActivity;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: XpActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u0000  2\u00020\u0001:\u0001 B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0012\u001a\u00020\u0013H\u0002J\b\u0010\u0014\u001a\u00020\u0013H\u0002J\u0010\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017H\u0002J\b\u0010\u0018\u001a\u00020\u0013H\u0002J\u0012\u0010\u0019\u001a\u00020\u00132\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0014J\b\u0010\u001c\u001a\u00020\u0013H\u0014J\b\u0010\u001d\u001a\u00020\u0013H\u0014J\u0010\u0010\u001e\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u0017H\u0002R\u001c\u0010\u0003\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bX\u0082.¢\u0006\u0002\n\u0000R\u001b\u0010\n\u001a\u00020\u000b8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000e\u0010\u000f\u001a\u0004\b\f\u0010\rR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082.¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"Ltop/niunaijun/blackboxa/view/xp/XpActivity;", "Ltop/niunaijun/blackboxa/view/base/LoadingActivity;", "()V", "apkPathResult", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "mAdapter", "Lcbfg/rvadapter/RVAdapter;", "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;", "viewBinding", "Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;", "getViewBinding", "()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;", "viewBinding$delegate", "Lkotlin/Lazy;", "viewModel", "Ltop/niunaijun/blackboxa/view/xp/XpViewModel;", "initFab", "", "initRecyclerView", "installModule", "source", "", "observeLiveData", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onStart", "onStop", "unInstallModule", "packageName", "Companion", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class XpActivity extends LoadingActivity {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final ActivityResultLauncher<Intent> apkPathResult;
    private RVAdapter<XpModuleInfo> mAdapter;

    /* JADX INFO: renamed from: viewBinding$delegate, reason: from kotlin metadata */
    private final Lazy viewBinding = LazyKt.lazy(new Function0<ActivityXpBinding>() { // from class: top.niunaijun.blackboxa.view.xp.XpActivity$$special$$inlined$inflate$1
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ActivityXpBinding invoke() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
            LayoutInflater layoutInflater = this.getLayoutInflater();
            Intrinsics.checkNotNullExpressionValue(layoutInflater, "layoutInflater");
            Method method = ActivityXpBinding.class.getMethod("inflate", LayoutInflater.class);
            Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
            Object objInvoke = method.invoke(null, layoutInflater);
            if (objInvoke != null) {
                return (ActivityXpBinding) objInvoke;
            }
            throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.ActivityXpBinding");
        }
    });
    private XpViewModel viewModel;

    /* JADX INFO: Access modifiers changed from: private */
    public final ActivityXpBinding getViewBinding() {
        return (ActivityXpBinding) this.viewBinding.getValue();
    }

    public XpActivity() {
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback<ActivityResult>() { // from class: top.niunaijun.blackboxa.view.xp.XpActivity$apkPathResult$1
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(ActivityResult it) {
                Intent data;
                String stringExtra;
                Intrinsics.checkNotNullExpressionValue(it, "it");
                if (it.getResultCode() != -1 || (data = it.getData()) == null || (stringExtra = data.getStringExtra("source")) == null) {
                    return;
                }
                this.this$0.installModule(stringExtra);
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResul…       }\n\n        }\n    }");
        this.apkPathResult = activityResultLauncherRegisterForActivityResult;
    }

    public static final /* synthetic */ RVAdapter access$getMAdapter$p(XpActivity xpActivity) {
        RVAdapter<XpModuleInfo> rVAdapter = xpActivity.mAdapter;
        if (rVAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        return rVAdapter;
    }

    public static final /* synthetic */ XpViewModel access$getViewModel$p(XpActivity xpActivity) {
        XpViewModel xpViewModel = xpActivity.viewModel;
        if (xpViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        return xpViewModel;
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(getViewBinding().getRoot());
        MaterialToolbar materialToolbar = getViewBinding().toolbarLayout.toolbar;
        Intrinsics.checkNotNullExpressionValue(materialToolbar, "viewBinding.toolbarLayout.toolbar");
        BaseActivity.initToolbar$default(this, materialToolbar, R.string.xp_setting, true, null, 8, null);
        ViewModel viewModel = new ViewModelProvider(this, InjectionUtil.INSTANCE.getXpFactory()).get(XpViewModel.class);
        Intrinsics.checkNotNullExpressionValue(viewModel, "ViewModelProvider(this, …(XpViewModel::class.java)");
        this.viewModel = (XpViewModel) viewModel;
        initRecyclerView();
        initFab();
    }

    private final void observeLiveData() {
        getViewBinding().stateView.showLoading();
        XpViewModel xpViewModel = this.viewModel;
        if (xpViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        xpViewModel.getInstalledModule();
        XpViewModel xpViewModel2 = this.viewModel;
        if (xpViewModel2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        XpActivity xpActivity = this;
        xpViewModel2.getAppsLiveData().observe(xpActivity, new Observer<List<? extends XpModuleInfo>>() { // from class: top.niunaijun.blackboxa.view.xp.XpActivity.observeLiveData.1
            @Override // androidx.lifecycle.Observer
            public /* bridge */ /* synthetic */ void onChanged(List<? extends XpModuleInfo> list) {
                onChanged2((List<XpModuleInfo>) list);
            }

            /* JADX INFO: renamed from: onChanged, reason: avoid collision after fix types in other method */
            public final void onChanged2(List<XpModuleInfo> list) {
                List<XpModuleInfo> list2 = list;
                if (list2 == null || list2.isEmpty()) {
                    XpActivity.this.getViewBinding().stateView.showEmpty();
                } else {
                    RVAdapter.setItems$default(XpActivity.access$getMAdapter$p(XpActivity.this), list, false, false, 6, null);
                    XpActivity.this.getViewBinding().stateView.showContent();
                }
            }
        });
        XpViewModel xpViewModel3 = this.viewModel;
        if (xpViewModel3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        xpViewModel3.getResultLiveData().observe(xpActivity, new Observer<String>() { // from class: top.niunaijun.blackboxa.view.xp.XpActivity.observeLiveData.2
            @Override // androidx.lifecycle.Observer
            public final void onChanged(String it) {
                if (TextUtils.isEmpty(it)) {
                    return;
                }
                XpActivity.this.hideLoading();
                XpActivity xpActivity2 = XpActivity.this;
                Intrinsics.checkNotNullExpressionValue(it, "it");
                ToastExKt.toast(xpActivity2, it);
                XpActivity.access$getViewModel$p(XpActivity.this).getInstalledModule();
            }
        });
    }

    private final void initRecyclerView() {
        XpActivity xpActivity = this;
        RVAdapter rVAdapter = new RVAdapter(xpActivity, new XpAdapter());
        RecyclerView recyclerView = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView, "viewBinding.recyclerView");
        this.mAdapter = rVAdapter.bind(recyclerView).setItemClickListener(new Function3<View, XpModuleInfo, Integer, Unit>() { // from class: top.niunaijun.blackboxa.view.xp.XpActivity.initRecyclerView.1
            {
                super(3);
            }

            @Override // kotlin.jvm.functions.Function3
            public /* bridge */ /* synthetic */ Unit invoke(View view, XpModuleInfo xpModuleInfo, Integer num) {
                invoke(view, xpModuleInfo, num.intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(View view, XpModuleInfo item, int i) {
                Intrinsics.checkNotNullParameter(view, "view");
                Intrinsics.checkNotNullParameter(item, "item");
                item.setEnable(!item.getEnable());
                BlackBoxCore.get().setModuleEnable(item.getPackageName(), item.getEnable());
                RVAdapter.replaceAt$default(XpActivity.access$getMAdapter$p(XpActivity.this), i, item, false, 4, null);
                ToastExKt.toast(R.string.restart_module);
            }
        }).setItemLongClickListener(new Function3<View, XpModuleInfo, Integer, Unit>() { // from class: top.niunaijun.blackboxa.view.xp.XpActivity.initRecyclerView.2
            {
                super(3);
            }

            @Override // kotlin.jvm.functions.Function3
            public /* bridge */ /* synthetic */ Unit invoke(View view, XpModuleInfo xpModuleInfo, Integer num) {
                invoke(view, xpModuleInfo, num.intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(View view, XpModuleInfo item, int i) {
                Intrinsics.checkNotNullParameter(view, "<anonymous parameter 0>");
                Intrinsics.checkNotNullParameter(item, "item");
                XpActivity.this.unInstallModule(item.getPackageName());
            }
        });
        RecyclerView recyclerView2 = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView2, "viewBinding.recyclerView");
        recyclerView2.setLayoutManager(new LinearLayoutManager(xpActivity));
        getViewBinding().stateView.showEmpty();
    }

    private final void initFab() {
        getViewBinding().fab.setOnClickListener(new View.OnClickListener() { // from class: top.niunaijun.blackboxa.view.xp.XpActivity.initFab.1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Intent intent = new Intent(XpActivity.this, (Class<?>) ListActivity.class);
                intent.putExtra("onlyShowXp", true);
                XpActivity.this.apkPathResult.launch(intent);
            }
        });
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        observeLiveData();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
        XpViewModel xpViewModel = this.viewModel;
        if (xpViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        xpViewModel.getAppsLiveData().setValue(null);
        XpViewModel xpViewModel2 = this.viewModel;
        if (xpViewModel2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        XpActivity xpActivity = this;
        xpViewModel2.getAppsLiveData().removeObservers(xpActivity);
        XpViewModel xpViewModel3 = this.viewModel;
        if (xpViewModel3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        xpViewModel3.getResultLiveData().setValue(null);
        XpViewModel xpViewModel4 = this.viewModel;
        if (xpViewModel4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        xpViewModel4.getResultLiveData().removeObservers(xpActivity);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void unInstallModule(final String packageName) {
        MaterialDialog materialDialog = new MaterialDialog(this, null, 2, null);
        MaterialDialog.title$default(materialDialog, Integer.valueOf(R.string.uninstall_module), null, 2, null);
        MaterialDialog.message$default(materialDialog, Integer.valueOf(R.string.uninstall_module_hint), null, null, 6, null);
        MaterialDialog.positiveButton$default(materialDialog, Integer.valueOf(R.string.done), null, new Function1<MaterialDialog, Unit>() { // from class: top.niunaijun.blackboxa.view.xp.XpActivity$unInstallModule$$inlined$show$lambda$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(MaterialDialog materialDialog2) {
                invoke2(materialDialog2);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(MaterialDialog it) {
                Intrinsics.checkNotNullParameter(it, "it");
                this.this$0.showLoading();
                XpActivity.access$getViewModel$p(this.this$0).unInstallModule(packageName);
            }
        }, 2, null);
        MaterialDialog.negativeButton$default(materialDialog, Integer.valueOf(R.string.cancel), null, null, 6, null);
        materialDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void installModule(String source) {
        showLoading();
        XpViewModel xpViewModel = this.viewModel;
        if (xpViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        xpViewModel.installModule(source);
    }

    /* JADX INFO: compiled from: XpActivity.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006¨\u0006\u0007"}, d2 = {"Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;", "", "()V", "start", "", "context", "Landroid/content/Context;", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final void start(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            context.startActivity(new Intent(context, (Class<?>) XpActivity.class));
        }
    }
}
