package top.niunaijun.blackboxa.view.list;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.lifecycle.Observer;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelProvider;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import cbfg.rvadapter.RVAdapter;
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
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import top.niunaijun.blackboxa.bean.InstalledAppBean;
import top.niunaijun.blackboxa.databinding.ActivityListBinding;
import top.niunaijun.blackboxa.util.InjectionUtil;
import top.niunaijun.blackboxa.view.base.BaseActivity;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: ListActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000Z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u0000 '2\u00020\u0001:\u0001'B\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\nH\u0002J\u0010\u0010\u0017\u001a\u00020\u00152\u0006\u0010\u0018\u001a\u00020\nH\u0002J\b\u0010\u0019\u001a\u00020\u0015H\u0002J\b\u0010\u001a\u001a\u00020\u0015H\u0002J\b\u0010\u001b\u001a\u00020\u0015H\u0016J\u0012\u0010\u001c\u001a\u00020\u00152\b\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0014J\u0012\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0010\u0010#\u001a\u00020 2\u0006\u0010$\u001a\u00020%H\u0016J\b\u0010&\u001a\u00020\u0015H\u0014R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u0007X\u0082.¢\u0006\u0002\n\u0000R\u001c\u0010\b\u001a\u0010\u0012\f\u0012\n \u000b*\u0004\u0018\u00010\n0\n0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\f\u001a\u00020\r8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0010\u0010\u0011\u001a\u0004\b\u000e\u0010\u000fR\u000e\u0010\u0012\u001a\u00020\u0013X\u0082.¢\u0006\u0002\n\u0000¨\u0006("}, d2 = {"Ltop/niunaijun/blackboxa/view/list/ListActivity;", "Ltop/niunaijun/blackboxa/view/base/BaseActivity;", "()V", "appList", "", "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;", "mAdapter", "Lcbfg/rvadapter/RVAdapter;", "openDocumentedResult", "Landroidx/activity/result/ActivityResultLauncher;", "", "kotlin.jvm.PlatformType", "viewBinding", "Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;", "getViewBinding", "()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;", "viewBinding$delegate", "Lkotlin/Lazy;", "viewModel", "Ltop/niunaijun/blackboxa/view/list/ListViewModel;", "filterApp", "", "newText", "finishWithResult", "source", "initSearchView", "initViewModel", "onBackPressed", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onCreateOptionsMenu", "", "menu", "Landroid/view/Menu;", "onOptionsItemSelected", "item", "Landroid/view/MenuItem;", "onStop", "Companion", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class ListActivity extends BaseActivity {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private RVAdapter<InstalledAppBean> mAdapter;
    private final ActivityResultLauncher<String> openDocumentedResult;
    private ListViewModel viewModel;

    /* JADX INFO: renamed from: viewBinding$delegate, reason: from kotlin metadata */
    private final Lazy viewBinding = LazyKt.lazy(new Function0<ActivityListBinding>() { // from class: top.niunaijun.blackboxa.view.list.ListActivity$$special$$inlined$inflate$1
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
    private List<InstalledAppBean> appList = new ArrayList();

    /* JADX INFO: Access modifiers changed from: private */
    public final ActivityListBinding getViewBinding() {
        return (ActivityListBinding) this.viewBinding.getValue();
    }

    public ListActivity() {
        ActivityResultLauncher<String> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.GetContent(), new ActivityResultCallback<Uri>() { // from class: top.niunaijun.blackboxa.view.list.ListActivity$openDocumentedResult$1
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(Uri uri) {
                if (uri != null) {
                    ListActivity listActivity = this.this$0;
                    String string = uri.toString();
                    Intrinsics.checkNotNullExpressionValue(string, "it.toString()");
                    listActivity.finishWithResult(string);
                }
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResul…String())\n        }\n    }");
        this.openDocumentedResult = activityResultLauncherRegisterForActivityResult;
    }

    public static final /* synthetic */ ListViewModel access$getViewModel$p(ListActivity listActivity) {
        ListViewModel listViewModel = listActivity.viewModel;
        if (listViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        return listViewModel;
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(getViewBinding().getRoot());
        MaterialToolbar materialToolbar = getViewBinding().toolbarLayout.toolbar;
        Intrinsics.checkNotNullExpressionValue(materialToolbar, "viewBinding.toolbarLayout.toolbar");
        BaseActivity.initToolbar$default(this, materialToolbar, R.string.installed_app, true, null, 8, null);
        ListActivity listActivity = this;
        RVAdapter rVAdapter = new RVAdapter(listActivity, new ListAdapter());
        RecyclerView recyclerView = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView, "viewBinding.recyclerView");
        this.mAdapter = rVAdapter.bind(recyclerView).setItemClickListener(new Function3<View, InstalledAppBean, Integer, Unit>() { // from class: top.niunaijun.blackboxa.view.list.ListActivity.onCreate.1
            {
                super(3);
            }

            @Override // kotlin.jvm.functions.Function3
            public /* bridge */ /* synthetic */ Unit invoke(View view, InstalledAppBean installedAppBean, Integer num) {
                invoke(view, installedAppBean, num.intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(View view, InstalledAppBean item, int i) {
                Intrinsics.checkNotNullParameter(view, "<anonymous parameter 0>");
                Intrinsics.checkNotNullParameter(item, "item");
                ListActivity.this.finishWithResult(item.getPackageName());
            }
        });
        RecyclerView recyclerView2 = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView2, "viewBinding.recyclerView");
        recyclerView2.setLayoutManager(new LinearLayoutManager(listActivity));
        initSearchView();
        initViewModel();
    }

    private final void initSearchView() {
        getViewBinding().searchView.setOnQueryTextListener(new SimpleSearchView.OnQueryTextListener() { // from class: top.niunaijun.blackboxa.view.list.ListActivity.initSearchView.1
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
                ListActivity.this.filterApp(newText);
                return true;
            }
        });
    }

    private final void initViewModel() {
        ViewModel viewModel = new ViewModelProvider(this, InjectionUtil.INSTANCE.getListFactory()).get(ListViewModel.class);
        Intrinsics.checkNotNullExpressionValue(viewModel, "ViewModelProvider(this, …istViewModel::class.java)");
        this.viewModel = (ListViewModel) viewModel;
        boolean booleanExtra = getIntent().getBooleanExtra("onlyShowXp", false);
        int intExtra = getIntent().getIntExtra("userID", 0);
        if (booleanExtra) {
            ListViewModel listViewModel = this.viewModel;
            if (listViewModel == null) {
                Intrinsics.throwUninitializedPropertyAccessException("viewModel");
            }
            listViewModel.getInstalledModules();
            getViewBinding().toolbarLayout.toolbar.setTitle(R.string.installed_module);
        } else {
            ListViewModel listViewModel2 = this.viewModel;
            if (listViewModel2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("viewModel");
            }
            listViewModel2.getInstallAppList(intExtra);
            getViewBinding().toolbarLayout.toolbar.setTitle(R.string.installed_app);
        }
        ListViewModel listViewModel3 = this.viewModel;
        if (listViewModel3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        ListActivity listActivity = this;
        listViewModel3.getLoadingLiveData().observe(listActivity, new Observer<Boolean>() { // from class: top.niunaijun.blackboxa.view.list.ListActivity.initViewModel.1
            @Override // androidx.lifecycle.Observer
            public final void onChanged(Boolean it) {
                Intrinsics.checkNotNullExpressionValue(it, "it");
                if (it.booleanValue()) {
                    ListActivity.this.getViewBinding().stateView.showLoading();
                } else {
                    ListActivity.this.getViewBinding().stateView.showContent();
                }
            }
        });
        ListViewModel listViewModel4 = this.viewModel;
        if (listViewModel4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        listViewModel4.getAppsLiveData().observe(listActivity, new Observer<List<? extends InstalledAppBean>>() { // from class: top.niunaijun.blackboxa.view.list.ListActivity.initViewModel.2
            @Override // androidx.lifecycle.Observer
            public /* bridge */ /* synthetic */ void onChanged(List<? extends InstalledAppBean> list) {
                onChanged2((List<InstalledAppBean>) list);
            }

            /* JADX INFO: renamed from: onChanged, reason: avoid collision after fix types in other method */
            public final void onChanged2(List<InstalledAppBean> list) {
                if (list != null) {
                    ListActivity.this.appList = list;
                    ListActivity.this.getViewBinding().searchView.setQuery("", false);
                    ListActivity.this.filterApp("");
                    if (!list.isEmpty()) {
                        ListActivity.this.getViewBinding().stateView.showContent();
                        ListActivity.access$getViewModel$p(ListActivity.this).previewInstalledList();
                    } else {
                        ListActivity.this.getViewBinding().stateView.showEmpty();
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void filterApp(String newText) {
        List<InstalledAppBean> list = this.appList;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            InstalledAppBean installedAppBean = (InstalledAppBean) obj;
            String str = newText;
            if (StringsKt.contains((CharSequence) installedAppBean.getPackageName(), (CharSequence) str, true) | StringsKt.contains((CharSequence) installedAppBean.getName(), (CharSequence) str, true)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        RVAdapter<InstalledAppBean> rVAdapter = this.mAdapter;
        if (rVAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        RVAdapter.setItems$default(rVAdapter, arrayList2, false, false, 6, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void finishWithResult(String source) {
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
    public boolean onOptionsItemSelected(MenuItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        if (item.getItemId() != R.id.list_choose) {
            return true;
        }
        this.openDocumentedResult.launch("application/vnd.android.package-archive");
        return true;
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.menu_list, menu);
        Intrinsics.checkNotNull(menu);
        MenuItem item = menu.findItem(R.id.list_search);
        SimpleSearchView simpleSearchView = getViewBinding().searchView;
        Intrinsics.checkNotNullExpressionValue(item, "item");
        simpleSearchView.setMenuItem(item);
        return true;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
        ListViewModel listViewModel = this.viewModel;
        if (listViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        listViewModel.getLoadingLiveData().postValue(true);
        ListViewModel listViewModel2 = this.viewModel;
        if (listViewModel2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        ListActivity listActivity = this;
        listViewModel2.getLoadingLiveData().removeObservers(listActivity);
        ListViewModel listViewModel3 = this.viewModel;
        if (listViewModel3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        listViewModel3.getAppsLiveData().postValue(null);
        ListViewModel listViewModel4 = this.viewModel;
        if (listViewModel4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        listViewModel4.getAppsLiveData().removeObservers(listActivity);
    }

    /* JADX INFO: compiled from: ListActivity.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0016\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b¨\u0006\t"}, d2 = {"Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;", "", "()V", "start", "", "context", "Landroid/content/Context;", "onlyShowXp", "", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final void start(Context context, boolean onlyShowXp) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intent intent = new Intent(context, (Class<?>) ListActivity.class);
            intent.putExtra("onlyShowXp", onlyShowXp);
            context.startActivity(intent);
        }
    }
}
