package top.niunaijun.blackboxa.view.main;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.ActivityResultCallback;
import androidx.activity.result.ActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.viewpager2.widget.ViewPager2;
import com.afollestad.materialdialogs.MaterialDialog;
import com.afollestad.materialdialogs.input.DialogInputExtKt;
import com.google.android.material.appbar.MaterialToolbar;
import com.tbuonomo.viewpagerdotsindicator.WormDotsIndicator;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.core.system.user.BUserInfo;
import top.niunaijun.blackboxa.app.App;
import top.niunaijun.blackboxa.app.AppManager;
import top.niunaijun.blackboxa.databinding.ActivityMainBinding;
import top.niunaijun.blackboxa.importer.ImportActivity;
import top.niunaijun.blackboxa.util.Resolution;
import top.niunaijun.blackboxa.view.apps.AppsFragment;
import top.niunaijun.blackboxa.view.base.BaseActivity;
import top.niunaijun.blackboxa.view.base.LoadingActivity;
import top.niunaijun.blackboxa.view.fake.FakeManagerActivity;
import top.niunaijun.blackboxa.view.list.ListActivity;
import top.niunaijun.blackboxa.view.setting.SettingActivity;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000Z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\u0018\u0000 '2\u00020\u0001:\u0001'B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0014\u001a\u00020\u0015H\u0002J\b\u0010\u0016\u001a\u00020\u0015H\u0002J\b\u0010\u0017\u001a\u00020\u0015H\u0002J\u0012\u0010\u0018\u001a\u00020\u00152\b\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0014J\u0012\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u0012\u0010\u001f\u001a\u00020\u001c2\b\u0010 \u001a\u0004\u0018\u00010!H\u0016J\u0006\u0010\"\u001a\u00020\u0015J\u000e\u0010#\u001a\u00020\u00152\u0006\u0010$\u001a\u00020\u001cJ\u0010\u0010%\u001a\u00020\u00152\u0006\u0010&\u001a\u00020\bH\u0002R\u001c\u0010\u0003\u001a\u0010\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u001b\u0010\u000e\u001a\u00020\u000f8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0012\u0010\u0013\u001a\u0004\b\u0010\u0010\u0011¨\u0006("}, d2 = {"Ltop/niunaijun/blackboxa/view/main/MainActivity;", "Ltop/niunaijun/blackboxa/view/base/LoadingActivity;", "()V", "apkPathResult", "Landroidx/activity/result/ActivityResultLauncher;", "Landroid/content/Intent;", "kotlin.jvm.PlatformType", "currentUser", "", "fragmentList", "", "Ltop/niunaijun/blackboxa/view/apps/AppsFragment;", "mViewPagerAdapter", "Ltop/niunaijun/blackboxa/view/main/ViewPagerAdapter;", "viewBinding", "Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;", "getViewBinding", "()Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;", "viewBinding$delegate", "Lkotlin/Lazy;", "initFab", "", "initToolbarSubTitle", "initViewPager", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onCreateOptionsMenu", "", "menu", "Landroid/view/Menu;", "onOptionsItemSelected", "item", "Landroid/view/MenuItem;", "scanUser", "showFloatButton", "show", "updateUserRemark", "userId", "Companion", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class MainActivity extends LoadingActivity {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final ActivityResultLauncher<Intent> apkPathResult;
    private int currentUser;
    private ViewPagerAdapter mViewPagerAdapter;

    /* JADX INFO: renamed from: viewBinding$delegate, reason: from kotlin metadata */
    private final Lazy viewBinding = LazyKt.lazy(new Function0<ActivityMainBinding>() { // from class: top.niunaijun.blackboxa.view.main.MainActivity$$special$$inlined$inflate$1
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ActivityMainBinding invoke() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
            LayoutInflater layoutInflater = this.getLayoutInflater();
            Intrinsics.checkNotNullExpressionValue(layoutInflater, "layoutInflater");
            Method method = ActivityMainBinding.class.getMethod("inflate", LayoutInflater.class);
            Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
            Object objInvoke = method.invoke(null, layoutInflater);
            if (objInvoke != null) {
                return (ActivityMainBinding) objInvoke;
            }
            throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.ActivityMainBinding");
        }
    });
    private final List<AppsFragment> fragmentList = new ArrayList();

    /* JADX INFO: Access modifiers changed from: private */
    public final ActivityMainBinding getViewBinding() {
        return (ActivityMainBinding) this.viewBinding.getValue();
    }

    public MainActivity() {
        ActivityResultLauncher<Intent> activityResultLauncherRegisterForActivityResult = registerForActivityResult(new ActivityResultContracts.StartActivityForResult(), new ActivityResultCallback<ActivityResult>() { // from class: top.niunaijun.blackboxa.view.main.MainActivity$apkPathResult$1
            @Override // androidx.activity.result.ActivityResultCallback
            public final void onActivityResult(ActivityResult it) {
                Intent data;
                Intrinsics.checkNotNullExpressionValue(it, "it");
                if (it.getResultCode() != -1 || (data = it.getData()) == null) {
                    return;
                }
                int intExtra = data.getIntExtra("userID", 0);
                String stringExtra = data.getStringExtra("source");
                if (stringExtra != null) {
                    ((AppsFragment) this.this$0.fragmentList.get(intExtra)).installApk(stringExtra);
                }
            }
        });
        Intrinsics.checkNotNullExpressionValue(activityResultLauncherRegisterForActivityResult, "registerForActivityResul…\n\n            }\n        }");
        this.apkPathResult = activityResultLauncherRegisterForActivityResult;
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(getViewBinding().getRoot());
        MaterialToolbar materialToolbar = getViewBinding().toolbarLayout.toolbar;
        Intrinsics.checkNotNullExpressionValue(materialToolbar, "viewBinding.toolbarLayout.toolbar");
        BaseActivity.initToolbar$default(this, materialToolbar, R.string.app_name, false, null, 12, null);
        initViewPager();
        initFab();
        initToolbarSubTitle();
    }

    private final void initToolbarSubTitle() {
        updateUserRemark(0);
        getViewBinding().toolbarLayout.toolbar.getChildAt(1).setOnClickListener(new ViewOnClickListenerC02271());
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.main.MainActivity$initToolbarSubTitle$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0005"}, d2 = {"<anonymous>", "", "it", "Landroid/view/View;", "kotlin.jvm.PlatformType", "onClick"}, k = 3, mv = {1, 4, 2})
    static final class ViewOnClickListenerC02271 implements View.OnClickListener {
        ViewOnClickListenerC02271() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            MaterialDialog materialDialog = new MaterialDialog(MainActivity.this, null, 2, null);
            Integer numValueOf = Integer.valueOf(R.string.userRemark);
            MaterialDialog.title$default(materialDialog, numValueOf, null, 2, null);
            MaterialToolbar materialToolbar = MainActivity.this.getViewBinding().toolbarLayout.toolbar;
            Intrinsics.checkNotNullExpressionValue(materialToolbar, "viewBinding.toolbarLayout.toolbar");
            DialogInputExtKt.input(materialDialog, (249 & 1) != 0 ? (String) null : null, (249 & 2) != 0 ? (Integer) null : numValueOf, (249 & 4) != 0 ? (CharSequence) null : materialToolbar.getSubtitle(), (249 & 8) != 0 ? (Integer) null : null, (249 & 16) != 0 ? 1 : 0, (249 & 32) != 0 ? (Integer) null : null, (249 & 64) == 0 ? false : true, (249 & 128) != 0 ? false : false, (249 & 256) != 0 ? (Function2) null : new Function2<MaterialDialog, CharSequence, Unit>() { // from class: top.niunaijun.blackboxa.view.main.MainActivity$initToolbarSubTitle$1$$special$$inlined$show$lambda$1
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ Unit invoke(MaterialDialog materialDialog2, CharSequence charSequence) {
                    invoke2(materialDialog2, charSequence);
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(MaterialDialog materialDialog2, CharSequence input) {
                    Intrinsics.checkNotNullParameter(materialDialog2, "<anonymous parameter 0>");
                    Intrinsics.checkNotNullParameter(input, "input");
                    SharedPreferences.Editor editor = AppManager.getMRemarkSharedPreferences().edit();
                    Intrinsics.checkExpressionValueIsNotNull(editor, "editor");
                    editor.putString("Remark" + MainActivity.this.currentUser, input.toString());
                    MaterialToolbar materialToolbar2 = MainActivity.this.getViewBinding().toolbarLayout.toolbar;
                    Intrinsics.checkNotNullExpressionValue(materialToolbar2, "viewBinding.toolbarLayout.toolbar");
                    materialToolbar2.setSubtitle(input);
                    editor.apply();
                }
            });
            MaterialDialog.positiveButton$default(materialDialog, Integer.valueOf(R.string.done), null, null, 6, null);
            MaterialDialog.negativeButton$default(materialDialog, Integer.valueOf(R.string.cancel), null, null, 6, null);
            materialDialog.show();
        }
    }

    private final void initViewPager() {
        BlackBoxCore blackBoxCore = BlackBoxCore.get();
        Intrinsics.checkNotNullExpressionValue(blackBoxCore, "BlackBoxCore.get()");
        List<BUserInfo> userList = blackBoxCore.getUsers();
        Intrinsics.checkNotNullExpressionValue(userList, "userList");
        Iterator<T> it = userList.iterator();
        while (it.hasNext()) {
            this.fragmentList.add(AppsFragment.INSTANCE.newInstance(((BUserInfo) it.next()).id));
        }
        BUserInfo bUserInfo = (BUserInfo) CollectionsKt.firstOrNull((List) userList);
        this.currentUser = bUserInfo != null ? bUserInfo.id : 0;
        this.fragmentList.add(AppsFragment.INSTANCE.newInstance(userList.size()));
        ViewPagerAdapter viewPagerAdapter = new ViewPagerAdapter(this);
        this.mViewPagerAdapter = viewPagerAdapter;
        if (viewPagerAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mViewPagerAdapter");
        }
        viewPagerAdapter.replaceData(this.fragmentList);
        ViewPager2 viewPager2 = getViewBinding().viewPager;
        Intrinsics.checkNotNullExpressionValue(viewPager2, "viewBinding.viewPager");
        ViewPagerAdapter viewPagerAdapter2 = this.mViewPagerAdapter;
        if (viewPagerAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mViewPagerAdapter");
        }
        viewPager2.setAdapter(viewPagerAdapter2);
        WormDotsIndicator wormDotsIndicator = getViewBinding().dotsIndicator;
        ViewPager2 viewPager3 = getViewBinding().viewPager;
        Intrinsics.checkNotNullExpressionValue(viewPager3, "viewBinding.viewPager");
        wormDotsIndicator.setViewPager2(viewPager3);
        getViewBinding().viewPager.registerOnPageChangeCallback(new ViewPager2.OnPageChangeCallback() { // from class: top.niunaijun.blackboxa.view.main.MainActivity.initViewPager.2
            @Override // androidx.viewpager2.widget.ViewPager2.OnPageChangeCallback
            public void onPageSelected(int position) {
                super.onPageSelected(position);
                MainActivity mainActivity = MainActivity.this;
                mainActivity.currentUser = ((AppsFragment) mainActivity.fragmentList.get(position)).getUserID();
                MainActivity mainActivity2 = MainActivity.this;
                mainActivity2.updateUserRemark(mainActivity2.currentUser);
                MainActivity.this.showFloatButton(true);
            }
        });
    }

    private final void initFab() {
        getViewBinding().fab.setOnClickListener(new View.OnClickListener() { // from class: top.niunaijun.blackboxa.view.main.MainActivity.initFab.1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ViewPager2 viewPager2 = MainActivity.this.getViewBinding().viewPager;
                Intrinsics.checkNotNullExpressionValue(viewPager2, "viewBinding.viewPager");
                int currentItem = viewPager2.getCurrentItem();
                Intent intent = new Intent(MainActivity.this, (Class<?>) ListActivity.class);
                intent.putExtra("userID", currentItem);
                MainActivity.this.apkPathResult.launch(intent);
            }
        });
    }

    public final void showFloatButton(boolean show) {
        float fConvertDpToPixel = Resolution.convertDpToPixel(120.0f, App.INSTANCE.getContext());
        if (show) {
            getViewBinding().fab.animate().translationY(0.0f).alpha(1.0f).setDuration(200L).start();
        } else {
            getViewBinding().fab.animate().translationY(fConvertDpToPixel).alpha(0.0f).setDuration(200L).start();
        }
    }

    public final void scanUser() {
        BlackBoxCore blackBoxCore = BlackBoxCore.get();
        Intrinsics.checkNotNullExpressionValue(blackBoxCore, "BlackBoxCore.get()");
        List<BUserInfo> users = blackBoxCore.getUsers();
        if (this.fragmentList.size() == users.size()) {
            this.fragmentList.add(AppsFragment.INSTANCE.newInstance(this.fragmentList.size()));
        } else if (this.fragmentList.size() > users.size() + 1) {
            CollectionsKt.removeLast(this.fragmentList);
        }
        ViewPagerAdapter viewPagerAdapter = this.mViewPagerAdapter;
        if (viewPagerAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mViewPagerAdapter");
        }
        viewPagerAdapter.notifyDataSetChanged();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateUserRemark(int userId) {
        String string = AppManager.getMRemarkSharedPreferences().getString("Remark" + userId, "User " + userId);
        String str = string;
        if (str == null || str.length() == 0) {
            string = "User " + userId;
        }
        MaterialToolbar materialToolbar = getViewBinding().toolbarLayout.toolbar;
        Intrinsics.checkNotNullExpressionValue(materialToolbar, "viewBinding.toolbarLayout.toolbar");
        materialToolbar.setSubtitle(string);
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.menu_main, menu);
        ImportActivity.addMenu(this, menu);
        return true;
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem item) {
        Integer numValueOf = item != null ? Integer.valueOf(item.getItemId()) : null;
        if (numValueOf != null && numValueOf.intValue() == R.id.main_git) {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://github.com/FBlackBox/BlackBox")));
            return true;
        }
        if (numValueOf != null && numValueOf.intValue() == R.id.main_setting) {
            SettingActivity.INSTANCE.start(this);
            return true;
        }
        if (numValueOf != null && numValueOf.intValue() == R.id.main_tg) {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://t.me/fyxod_cpp")));
            return true;
        }
        if (numValueOf == null || numValueOf.intValue() != R.id.fake_location) {
            return true;
        }
        Intent intent = new Intent(this, (Class<?>) FakeManagerActivity.class);
        intent.putExtra("userID", 0);
        startActivity(intent);
        return true;
    }

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006¨\u0006\u0007"}, d2 = {"Ltop/niunaijun/blackboxa/view/main/MainActivity$Companion;", "", "()V", "start", "", "context", "Landroid/content/Context;", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final void start(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            context.startActivity(new Intent(context, (Class<?>) MainActivity.class));
        }
    }
}
