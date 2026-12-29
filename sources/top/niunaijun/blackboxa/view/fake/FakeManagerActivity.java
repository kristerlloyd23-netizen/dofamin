package top.niunaijun.blackboxa.view.fake;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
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
import com.ferfalk.simplesearchview.SimpleSearchView;
import com.google.android.material.appbar.MaterialToolbar;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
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
import kotlin.text.StringsKt;
import top.niunaijun.blackbox.entity.location.BLocation;
import top.niunaijun.blackbox.fake.frameworks.BLocationManager;
import top.niunaijun.blackboxa.bean.FakeLocationBean;
import top.niunaijun.blackboxa.databinding.ActivityListBinding;
import top.niunaijun.blackboxa.util.InjectionUtil;
import top.niunaijun.blackboxa.util.ToastExKt;
import top.niunaijun.blackboxa.view.base.BaseActivity;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: FakeManagerActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u0000 ,2\u00020\u0001:\u0001,B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\t2\u0006\u0010\u001b\u001a\u00020\u001cH\u0002J\u0010\u0010\u001d\u001a\u00020\u00192\u0006\u0010\u001e\u001a\u00020\u0004H\u0002J\u0010\u0010\u001f\u001a\u00020\u00192\u0006\u0010 \u001a\u00020\u0004H\u0002J\b\u0010!\u001a\u00020\u0019H\u0002J\b\u0010\"\u001a\u00020\u0019H\u0002J\b\u0010#\u001a\u00020\u0019H\u0002J\b\u0010$\u001a\u00020\u0019H\u0016J\u0012\u0010%\u001a\u00020\u00192\b\u0010&\u001a\u0004\u0018\u00010'H\u0014J\u0012\u0010(\u001a\u00020)2\b\u0010*\u001a\u0004\u0018\u00010+H\u0016R\u0014\u0010\u0003\u001a\u00020\u0004X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\n\u001a\u0010\u0012\f\u0012\n \r*\u0004\u0018\u00010\f0\f0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\t0\u000fX\u0082.¢\u0006\u0002\n\u0000R\u001b\u0010\u0010\u001a\u00020\u00118BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0014\u0010\u0015\u001a\u0004\b\u0012\u0010\u0013R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082.¢\u0006\u0002\n\u0000¨\u0006-"}, d2 = {"Ltop/niunaijun/blackboxa/view/fake/FakeManagerActivity;", "Ltop/niunaijun/blackboxa/view/base/BaseActivity;", "()V", "TAG", "", "getTAG", "()Ljava/lang/String;", "appList", "", "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;", "locationResult", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "mAdapter", "Lcbfg/rvadapter/RVAdapter;", "viewBinding", "Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;", "getViewBinding", "()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;", "viewBinding$delegate", "Lkotlin/Lazy;", "viewModel", "Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;", "disableFakeLocation", "", "item", "position", "", "filterApp", "newText", "finishWithResult", "source", "initSearchView", "initViewModel", "loadAppList", "onBackPressed", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onCreateOptionsMenu", "", "menu", "Landroid/view/Menu;", "Companion", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class FakeManagerActivity extends BaseActivity {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final ActivityResultLauncher<Intent> locationResult;
    private RVAdapter<FakeLocationBean> mAdapter;
    private FakeLocationViewModel viewModel;
    private final String TAG = "FakeManagerActivity";

    /* JADX INFO: renamed from: viewBinding$delegate, reason: from kotlin metadata */
    private final Lazy viewBinding = LazyKt.lazy(new Function0<ActivityListBinding>() { // from class: top.niunaijun.blackboxa.view.fake.FakeManagerActivity$$special$$inlined$inflate$1
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ActivityListBinding invoke() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
            LayoutInflater layoutInflater = this.getLayoutInflater();
            Intrinsics.checkNotNullExpressionValue(layoutInflater, "layoutInflater");
            Method method = ActivityListBinding.class.getMethod("inflate", LayoutInflater.class);
            Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
            Object objInvoke = method.invoke(null, layoutInflater);
            if (objInvoke != null) {
                return (ActivityListBinding) objInvoke;
            }
            throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.ActivityListBinding");
        }
    });
    private List<FakeLocationBean> appList = new ArrayList();

    /* JADX INFO: Access modifiers changed from: private */
    public final ActivityListBinding getViewBinding() {
        return (ActivityListBinding) this.viewBinding.getValue();
    }

    public FakeManagerActivity() {
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback<ActivityResult>() { // from class: top.niunaijun.blackboxa.view.fake.FakeManagerActivity$locationResult$1
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(ActivityResult it) {
                Intent data;
                Intrinsics.checkNotNullExpressionValue(it, "it");
                if (it.getResultCode() != -1 || (data = it.getData()) == null) {
                    return;
                }
                double doubleExtra = data.getDoubleExtra("latitude", 0.0d);
                double doubleExtra2 = data.getDoubleExtra("longitude", 0.0d);
                String pkg = data.getStringExtra("pkg");
                FakeLocationViewModel fakeLocationViewModelAccess$getViewModel$p = FakeManagerActivity.access$getViewModel$p(this.this$0);
                int iCurrentUserID = this.this$0.currentUserID();
                Intrinsics.checkNotNullExpressionValue(pkg, "pkg");
                fakeLocationViewModelAccess$getViewModel$p.setPattern(iCurrentUserID, pkg, 2);
                FakeManagerActivity.access$getViewModel$p(this.this$0).setLocation(this.this$0.currentUserID(), pkg, new BLocation(doubleExtra, doubleExtra2));
                FakeManagerActivity fakeManagerActivity = this.this$0;
                String string = fakeManagerActivity.getString(R.string.set_location, new Object[]{String.valueOf(doubleExtra), String.valueOf(doubleExtra2)});
                Intrinsics.checkNotNullExpressionValue(string, "getString(R.string.set_l…(), longitude.toString())");
                ToastExKt.toast(fakeManagerActivity, string);
                this.this$0.loadAppList();
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResul…\n\n            }\n        }");
        this.locationResult = activityResultLauncherRegisterForActivityResult;
    }

    public static final /* synthetic */ RVAdapter access$getMAdapter$p(FakeManagerActivity fakeManagerActivity) {
        RVAdapter<FakeLocationBean> rVAdapter = fakeManagerActivity.mAdapter;
        if (rVAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        return rVAdapter;
    }

    public static final /* synthetic */ FakeLocationViewModel access$getViewModel$p(FakeManagerActivity fakeManagerActivity) {
        FakeLocationViewModel fakeLocationViewModel = fakeManagerActivity.viewModel;
        if (fakeLocationViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        return fakeLocationViewModel;
    }

    public final String getTAG() {
        return this.TAG;
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(getViewBinding().getRoot());
        MaterialToolbar materialToolbar = getViewBinding().toolbarLayout.toolbar;
        Intrinsics.checkNotNullExpressionValue(materialToolbar, "viewBinding.toolbarLayout.toolbar");
        BaseActivity.initToolbar$default(this, materialToolbar, R.string.fake_location, true, null, 8, null);
        FakeManagerActivity fakeManagerActivity = this;
        RVAdapter rVAdapter = new RVAdapter(fakeManagerActivity, new FakeLocationAdapter());
        RecyclerView recyclerView = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView, "viewBinding.recyclerView");
        this.mAdapter = rVAdapter.bind(recyclerView).setItemClickListener(new Function3<View, FakeLocationBean, Integer, Unit>() { // from class: top.niunaijun.blackboxa.view.fake.FakeManagerActivity.onCreate.1
            {
                super(3);
            }

            @Override // kotlin.jvm.functions.Function3
            public /* bridge */ /* synthetic */ Unit invoke(View view, FakeLocationBean fakeLocationBean, Integer num) {
                invoke(view, fakeLocationBean, num.intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(View view, FakeLocationBean data, int i) {
                Intrinsics.checkNotNullParameter(view, "<anonymous parameter 0>");
                Intrinsics.checkNotNullParameter(data, "data");
                Intent intent = new Intent(FakeManagerActivity.this, (Class<?>) FollowMyLocationOverlay.class);
                intent.putExtra("location", data.getFakeLocation());
                intent.putExtra("pkg", data.getPackageName());
                FakeManagerActivity.this.locationResult.launch(intent);
            }
        }).setItemLongClickListener(new Function3<View, FakeLocationBean, Integer, Unit>() { // from class: top.niunaijun.blackboxa.view.fake.FakeManagerActivity.onCreate.2
            {
                super(3);
            }

            @Override // kotlin.jvm.functions.Function3
            public /* bridge */ /* synthetic */ Unit invoke(View view, FakeLocationBean fakeLocationBean, Integer num) {
                invoke(view, fakeLocationBean, num.intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(View view, FakeLocationBean item, int i) {
                Intrinsics.checkNotNullParameter(view, "<anonymous parameter 0>");
                Intrinsics.checkNotNullParameter(item, "item");
                FakeManagerActivity.this.disableFakeLocation(item, i);
            }
        });
        RecyclerView recyclerView2 = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView2, "viewBinding.recyclerView");
        recyclerView2.setLayoutManager(new LinearLayoutManager(fakeManagerActivity));
        initSearchView();
        initViewModel();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void disableFakeLocation(final FakeLocationBean item, final int position) {
        MaterialDialog materialDialog = new MaterialDialog(this, null, 2, null);
        MaterialDialog.title$default(materialDialog, Integer.valueOf(R.string.close_fake_location), null, 2, null);
        MaterialDialog.message$default(materialDialog, null, getString(R.string.close_app_fake_location, new Object[]{item.getName()}), null, 5, null);
        MaterialDialog.negativeButton$default(materialDialog, Integer.valueOf(R.string.cancel), null, null, 6, null);
        MaterialDialog.positiveButton$default(materialDialog, Integer.valueOf(R.string.done), null, new Function1<MaterialDialog, Unit>() { // from class: top.niunaijun.blackboxa.view.fake.FakeManagerActivity$disableFakeLocation$$inlined$show$lambda$1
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
                BLocationManager.disableFakeLocation(this.this$0.currentUserID(), item.getPackageName());
                FakeManagerActivity fakeManagerActivity = this.this$0;
                String string = fakeManagerActivity.getString(R.string.close_fake_location_success, new Object[]{item.getName()});
                Intrinsics.checkNotNullExpressionValue(string, "getString(R.string.close…cation_success,item.name)");
                ToastExKt.toast(fakeManagerActivity, string);
                item.setFakeLocationPattern(0);
                RVAdapter.replaceAt$default(FakeManagerActivity.access$getMAdapter$p(this.this$0), position, item, false, 4, null);
            }
        }, 2, null);
        materialDialog.show();
    }

    private final void initSearchView() {
        getViewBinding().searchView.setOnQueryTextListener(new SimpleSearchView.OnQueryTextListener() { // from class: top.niunaijun.blackboxa.view.fake.FakeManagerActivity.initSearchView.1
            @Override // com.ferfalk.simplesearchview.SimpleSearchView.OnQueryTextListener
            public boolean onQueryTextCleared() {
                return true;
            }

            @Override // com.ferfalk.simplesearchview.SimpleSearchView.OnQueryTextListener
            public boolean onQueryTextSubmit(String query) {
                Intrinsics.checkNotNullParameter(query, "query");
                return true;
            }

            @Override // com.ferfalk.simplesearchview.SimpleSearchView.OnQueryTextListener
            public boolean onQueryTextChange(String newText) {
                Intrinsics.checkNotNullParameter(newText, "newText");
                FakeManagerActivity.this.filterApp(newText);
                return true;
            }
        });
    }

    private final void initViewModel() {
        ViewModel viewModel = new ViewModelProvider(this, InjectionUtil.INSTANCE.getFakeLocationFactory()).get(FakeLocationViewModel.class);
        Intrinsics.checkNotNullExpressionValue(viewModel, "ViewModelProvider(this, …del::class.java\n        )");
        this.viewModel = (FakeLocationViewModel) viewModel;
        loadAppList();
        getViewBinding().toolbarLayout.toolbar.setTitle(R.string.fake_location);
        FakeLocationViewModel fakeLocationViewModel = this.viewModel;
        if (fakeLocationViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        fakeLocationViewModel.getAppsLiveData().observe(this, new Observer<List<? extends FakeLocationBean>>() { // from class: top.niunaijun.blackboxa.view.fake.FakeManagerActivity.initViewModel.1
            @Override // androidx.lifecycle.Observer
            public /* bridge */ /* synthetic */ void onChanged(List<? extends FakeLocationBean> list) {
                onChanged2((List<FakeLocationBean>) list);
            }

            /* JADX INFO: renamed from: onChanged, reason: avoid collision after fix types in other method */
            public final void onChanged2(List<FakeLocationBean> list) {
                if (list != null) {
                    FakeManagerActivity.this.appList = list;
                    FakeManagerActivity.this.getViewBinding().searchView.setQuery("", false);
                    FakeManagerActivity.this.filterApp("");
                    if (!list.isEmpty()) {
                        FakeManagerActivity.this.getViewBinding().stateView.showContent();
                    } else {
                        FakeManagerActivity.this.getViewBinding().stateView.showEmpty();
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void loadAppList() {
        getViewBinding().stateView.showLoading();
        FakeLocationViewModel fakeLocationViewModel = this.viewModel;
        if (fakeLocationViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        fakeLocationViewModel.getInstallAppList(currentUserID());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void filterApp(String newText) {
        List<FakeLocationBean> list = this.appList;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            FakeLocationBean fakeLocationBean = (FakeLocationBean) obj;
            String str = newText;
            if (StringsKt.contains((CharSequence) fakeLocationBean.getPackageName(), (CharSequence) str, true) | StringsKt.contains((CharSequence) fakeLocationBean.getName(), (CharSequence) str, true)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        RVAdapter<FakeLocationBean> rVAdapter = this.mAdapter;
        if (rVAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        RVAdapter.setItems$default(rVAdapter, arrayList2, false, false, 6, null);
    }

    private final void finishWithResult(String source) {
        getIntent().putExtra("source", source);
        setResult(-1, getIntent());
        Object systemService = getSystemService("input_method");
        if (systemService == null) {
            throw new NullPointerException("null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        }
        InputMethodManager inputMethodManager = (InputMethodManager) systemService;
        View viewPeekDecorView = getWindow().peekDecorView();
        if (viewPeekDecorView != null) {
            inputMethodManager.hideSoftInputFromWindow(viewPeekDecorView.getWindowToken(), 0);
        }
        finish();
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        if (getViewBinding().searchView.getIsSearchOpen()) {
            SimpleSearchView.closeSearch$default(getViewBinding().searchView, false, 1, null);
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.menu_search, menu);
        Intrinsics.checkNotNull(menu);
        MenuItem item = menu.findItem(R.id.list_search);
        SimpleSearchView simpleSearchView = getViewBinding().searchView;
        Intrinsics.checkNotNullExpressionValue(item, "item");
        simpleSearchView.setMenuItem(item);
        return true;
    }

    /* JADX INFO: compiled from: FakeManagerActivity.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006¨\u0006\u0007"}, d2 = {"Ltop/niunaijun/blackboxa/view/fake/FakeManagerActivity$Companion;", "", "()V", "start", "", "context", "Landroid/content/Context;", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final void start(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            context.startActivity(new Intent(context, (Class<?>) FakeManagerActivity.class));
        }
    }
}
