package top.niunaijun.blackboxa.view.apps;

import android.content.Context;
import android.graphics.Point;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.PopupMenu;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.os.BundleKt;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.Observer;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelProvider;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.ItemTouchHelper;
import androidx.recyclerview.widget.RecyclerView;
import cbfg.rvadapter.RVAdapter;
import com.afollestad.materialdialogs.MaterialDialog;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.List;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.jvm.internal.MutablePropertyReference0Impl;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackboxa.bean.AppInfo;
import top.niunaijun.blackboxa.databinding.FragmentAppsBinding;
import top.niunaijun.blackboxa.util.InjectionUtil;
import top.niunaijun.blackboxa.util.ShortcutUtil;
import top.niunaijun.blackboxa.util.ToastExKt;
import top.niunaijun.blackboxa.view.base.LoadingActivity;
import top.niunaijun.blackboxa.view.main.MainActivity;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: AppsFragment.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\u0018\u0000 ;2\u00020\u0001:\u0001;B\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J\b\u0010\u0019\u001a\u00020\u0017H\u0002J\b\u0010\u001a\u001a\u00020\u0017H\u0002J\u000e\u0010\u001b\u001a\u00020\u00172\u0006\u0010\u001c\u001a\u00020\u001dJ\b\u0010\u001e\u001a\u00020\u0017H\u0002J\u0018\u0010\u001f\u001a\u00020\u00172\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0002J\u0018\u0010$\u001a\u00020%2\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0002J\u0012\u0010&\u001a\u00020\u00172\b\u0010'\u001a\u0004\u0018\u00010(H\u0016J$\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020,2\b\u0010-\u001a\u0004\u0018\u00010.2\b\u0010'\u001a\u0004\u0018\u00010(H\u0016J\u0018\u0010/\u001a\u00020\u00172\u0006\u00100\u001a\u00020\t2\u0006\u00101\u001a\u00020\tH\u0002J\b\u00102\u001a\u00020\u0017H\u0016J\b\u00103\u001a\u00020\u0017H\u0016J\u001a\u00104\u001a\u00020\u00172\u0006\u00105\u001a\u00020*2\b\u0010'\u001a\u0004\u0018\u00010(H\u0016J\b\u00106\u001a\u00020\u0017H\u0002J\b\u00107\u001a\u00020\u0017H\u0002J\b\u00108\u001a\u00020\u0017H\u0002J\u0010\u00109\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J\u0010\u0010:\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0005H\u0002R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082.¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\b\u001a\u00020\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u000b\"\u0004\b\f\u0010\rR\u001b\u0010\u000e\u001a\u00020\u000f8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0012\u0010\u0013\u001a\u0004\b\u0010\u0010\u0011R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082.¢\u0006\u0002\n\u0000¨\u0006<"}, d2 = {"Ltop/niunaijun/blackboxa/view/apps/AppsFragment;", "Landroidx/fragment/app/Fragment;", "()V", "mAdapter", "Lcbfg/rvadapter/RVAdapter;", "Ltop/niunaijun/blackboxa/bean/AppInfo;", "popupMenu", "Landroidx/appcompat/widget/PopupMenu;", "userID", "", "getUserID", "()I", "setUserID", "(I)V", "viewBinding", "Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;", "getViewBinding", "()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;", "viewBinding$delegate", "Lkotlin/Lazy;", "viewModel", "Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;", "clearApk", "", "info", "hideLoading", "initData", "installApk", "source", "", "interceptTouch", "isDownAndUp", "point", "Landroid/graphics/Point;", "e", "Landroid/view/MotionEvent;", "isMove", "", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "onItemMove", "fromPosition", "toPosition", "onStart", "onStop", "onViewCreated", "view", "scanUser", "setOnLongClick", "showLoading", "stopApk", "unInstallApk", "Companion", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class AppsFragment extends Fragment {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private RVAdapter<AppInfo> mAdapter;
    private PopupMenu popupMenu;
    private int userID;

    /* JADX INFO: renamed from: viewBinding$delegate, reason: from kotlin metadata */
    private final Lazy viewBinding = LazyKt.lazy(new Function0<FragmentAppsBinding>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment$$special$$inlined$inflate$1
        {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final FragmentAppsBinding invoke() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
            LayoutInflater layoutInflater = this.getLayoutInflater();
            Intrinsics.checkNotNullExpressionValue(layoutInflater, "layoutInflater");
            Method method = FragmentAppsBinding.class.getMethod("inflate", LayoutInflater.class);
            Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
            Object objInvoke = method.invoke(null, layoutInflater);
            if (objInvoke != null) {
                return (FragmentAppsBinding) objInvoke;
            }
            throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.FragmentAppsBinding");
        }
    });
    private AppsViewModel viewModel;

    /* JADX INFO: Access modifiers changed from: private */
    public final FragmentAppsBinding getViewBinding() {
        return (FragmentAppsBinding) this.viewBinding.getValue();
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.apps.AppsFragment$setOnLongClick$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppsFragment.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u001a\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\n¢\u0006\u0002\b\b"}, d2 = {"<anonymous>", "", "view", "Landroid/view/View;", "data", "Ltop/niunaijun/blackboxa/bean/AppInfo;", "<anonymous parameter 2>", "", "invoke"}, k = 3, mv = {1, 4, 2})
    static final class C02081 extends Lambda implements Function3<View, AppInfo, Integer, Unit> {
        C02081() {
            super(3);
        }

        @Override // kotlin.jvm.functions.Function3
        public /* bridge */ /* synthetic */ Unit invoke(View view, AppInfo appInfo, Integer num) {
            invoke(view, appInfo, num.intValue());
            return Unit.INSTANCE;
        }

        public final void invoke(View view, final AppInfo data, int i) {
            Intrinsics.checkNotNullParameter(view, "view");
            Intrinsics.checkNotNullParameter(data, "data");
            AppsFragment appsFragment = AppsFragment.this;
            PopupMenu popupMenu = new PopupMenu(appsFragment.requireContext(), view);
            popupMenu.inflate(R.menu.app_menu);
            popupMenu.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1
                @Override // androidx.appcompat.widget.PopupMenu.OnMenuItemClickListener
                public final boolean onMenuItemClick(MenuItem item) {
                    Intrinsics.checkNotNullExpressionValue(item, "item");
                    switch (item.getItemId()) {
                        case R.id.app_clear /* 2131230794 */:
                            AppsFragment.this.clearApk(data);
                            break;
                        case R.id.app_remove /* 2131230795 */:
                            if (!data.isXpModule()) {
                                AppsFragment.this.unInstallApk(data);
                            } else {
                                ToastExKt.toast(R.string.uninstall_module_toast);
                            }
                            break;
                        case R.id.app_shortcut /* 2131230796 */:
                            ShortcutUtil shortcutUtil = ShortcutUtil.INSTANCE;
                            Context contextRequireContext = AppsFragment.this.requireContext();
                            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext()");
                            shortcutUtil.createShortcut(contextRequireContext, AppsFragment.this.getUserID(), data);
                            break;
                        case R.id.app_stop /* 2131230797 */:
                            AppsFragment.this.stopApk(data);
                            break;
                    }
                    return true;
                }
            });
            popupMenu.show();
            Unit unit = Unit.INSTANCE;
            appsFragment.popupMenu = popupMenu;
        }
    }

    public static final /* synthetic */ RVAdapter access$getMAdapter$p(AppsFragment appsFragment) {
        RVAdapter<AppInfo> rVAdapter = appsFragment.mAdapter;
        if (rVAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        return rVAdapter;
    }

    public static final /* synthetic */ AppsViewModel access$getViewModel$p(AppsFragment appsFragment) {
        AppsViewModel appsViewModel = appsFragment.viewModel;
        if (appsViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        return appsViewModel;
    }

    public final int getUserID() {
        return this.userID;
    }

    public final void setUserID(int i) {
        this.userID = i;
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ViewModel viewModel = new ViewModelProvider(this, InjectionUtil.INSTANCE.getAppsFactory()).get(AppsViewModel.class);
        Intrinsics.checkNotNullExpressionValue(viewModel, "ViewModelProvider(this, …ppsViewModel::class.java)");
        this.viewModel = (AppsViewModel) viewModel;
        this.userID = requireArguments().getInt("userID", 0);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        getViewBinding().stateView.showEmpty();
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext()");
        RVAdapter rVAdapter = new RVAdapter(contextRequireContext, new AppsAdapter());
        RecyclerView recyclerView = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView, "viewBinding.recyclerView");
        this.mAdapter = rVAdapter.bind(recyclerView);
        RecyclerView recyclerView2 = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView2, "viewBinding.recyclerView");
        RVAdapter<AppInfo> rVAdapter2 = this.mAdapter;
        if (rVAdapter2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        recyclerView2.setAdapter(rVAdapter2);
        RecyclerView recyclerView3 = getViewBinding().recyclerView;
        Intrinsics.checkNotNullExpressionValue(recyclerView3, "viewBinding.recyclerView");
        recyclerView3.setLayoutManager(new GridLayoutManager(requireContext(), 4));
        new ItemTouchHelper(new AppsTouchCallBack(new Function2<Integer, Integer, Unit>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment$onCreateView$touchCallBack$1
            {
                super(2);
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Unit invoke(Integer num, Integer num2) {
                invoke(num.intValue(), num2.intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(int i, int i2) {
                this.this$0.onItemMove(i, i2);
                AppsFragment.access$getViewModel$p(this.this$0).getUpdateSortLiveData().postValue(true);
            }
        })).attachToRecyclerView(getViewBinding().recyclerView);
        RVAdapter<AppInfo> rVAdapter3 = this.mAdapter;
        if (rVAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        rVAdapter3.setItemClickListener(new Function3<View, AppInfo, Integer, Unit>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment.onCreateView.1
            {
                super(3);
            }

            @Override // kotlin.jvm.functions.Function3
            public /* bridge */ /* synthetic */ Unit invoke(View view, AppInfo appInfo, Integer num) {
                invoke(view, appInfo, num.intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(View view, AppInfo data, int i) {
                Intrinsics.checkNotNullParameter(view, "<anonymous parameter 0>");
                Intrinsics.checkNotNullParameter(data, "data");
                AppsFragment.this.showLoading();
                AppsFragment.access$getViewModel$p(AppsFragment.this).launchApk(data.getPackageName(), AppsFragment.this.getUserID());
            }
        });
        interceptTouch();
        setOnLongClick();
        ConstraintLayout root = getViewBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "viewBinding.root");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        initData();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        AppsViewModel appsViewModel = this.viewModel;
        if (appsViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel.getInstalledApps(this.userID);
    }

    private final void interceptTouch() {
        final Point point = new Point();
        getViewBinding().recyclerView.setOnTouchListener(new View.OnTouchListener() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment.interceptTouch.1
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent e) {
                PopupMenu popupMenu;
                PopupMenu popupMenu2;
                Intrinsics.checkNotNullExpressionValue(e, "e");
                int action = e.getAction();
                if (action == 1) {
                    if (!AppsFragment.this.isMove(point, e) && (popupMenu = AppsFragment.this.popupMenu) != null) {
                        popupMenu.show();
                    }
                    AppsFragment.this.popupMenu = (PopupMenu) null;
                    point.set(0, 0);
                } else if (action == 2) {
                    if (point.x == 0 && point.y == 0) {
                        point.x = (int) e.getRawX();
                        point.y = (int) e.getRawY();
                    }
                    AppsFragment.this.isDownAndUp(point, e);
                    if (AppsFragment.this.isMove(point, e) && (popupMenu2 = AppsFragment.this.popupMenu) != null) {
                        popupMenu2.dismiss();
                    }
                }
                return false;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isMove(Point point, MotionEvent e) {
        int i = point.x;
        int i2 = point.y;
        float fAbs = Math.abs(i - e.getRawX());
        float fAbs2 = Math.abs(i2 - e.getRawY());
        float f = 40;
        return fAbs > f || fAbs2 > f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void isDownAndUp(Point point, MotionEvent e) {
        float rawY = point.y - e.getRawY();
        if (Math.abs(rawY) > 10) {
            FragmentActivity fragmentActivityRequireActivity = requireActivity();
            if (fragmentActivityRequireActivity == null) {
                throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.view.main.MainActivity");
            }
            ((MainActivity) fragmentActivityRequireActivity).showFloatButton(rawY < ((float) 0));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onItemMove(int fromPosition, int toPosition) {
        if (fromPosition >= toPosition) {
            int i = toPosition + 1;
            if (fromPosition >= i) {
                int i2 = fromPosition;
                while (true) {
                    RVAdapter<AppInfo> rVAdapter = this.mAdapter;
                    if (rVAdapter == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
                    }
                    Collections.swap(rVAdapter.getItems(), i2, i2 - 1);
                    if (i2 == i) {
                        break;
                    } else {
                        i2--;
                    }
                }
            }
        } else {
            int i3 = fromPosition;
            while (i3 < toPosition) {
                RVAdapter<AppInfo> rVAdapter2 = this.mAdapter;
                if (rVAdapter2 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
                }
                int i4 = i3 + 1;
                Collections.swap(rVAdapter2.getItems(), i3, i4);
                i3 = i4;
            }
        }
        RVAdapter<AppInfo> rVAdapter3 = this.mAdapter;
        if (rVAdapter3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        rVAdapter3.notifyItemMoved(fromPosition, toPosition);
    }

    private final void setOnLongClick() {
        RVAdapter<AppInfo> rVAdapter = this.mAdapter;
        if (rVAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("mAdapter");
        }
        rVAdapter.setItemLongClickListener(new C02081());
    }

    private final void initData() {
        getViewBinding().stateView.showLoading();
        AppsViewModel appsViewModel = this.viewModel;
        if (appsViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel.getInstalledApps(this.userID);
        AppsViewModel appsViewModel2 = this.viewModel;
        if (appsViewModel2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel2.getAppsLiveData().observe(getViewLifecycleOwner(), new Observer<List<? extends AppInfo>>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment.initData.1
            @Override // androidx.lifecycle.Observer
            public /* bridge */ /* synthetic */ void onChanged(List<? extends AppInfo> list) {
                onChanged2((List<AppInfo>) list);
            }

            /* JADX INFO: renamed from: onChanged, reason: avoid collision after fix types in other method */
            public final void onChanged2(List<AppInfo> list) {
                if (list != null) {
                    RVAdapter.setItems$default(AppsFragment.access$getMAdapter$p(AppsFragment.this), list, false, false, 6, null);
                    if (list.isEmpty()) {
                        AppsFragment.this.getViewBinding().stateView.showEmpty();
                    } else {
                        AppsFragment.this.getViewBinding().stateView.showContent();
                    }
                }
            }
        });
        AppsViewModel appsViewModel3 = this.viewModel;
        if (appsViewModel3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel3.getResultLiveData().observe(getViewLifecycleOwner(), new Observer<String>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment.initData.2
            @Override // androidx.lifecycle.Observer
            public final void onChanged(String it) {
                if (TextUtils.isEmpty(it)) {
                    return;
                }
                AppsFragment.this.hideLoading();
                Context contextRequireContext = AppsFragment.this.requireContext();
                Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext()");
                Intrinsics.checkNotNullExpressionValue(it, "it");
                ToastExKt.toast(contextRequireContext, it);
                AppsFragment.access$getViewModel$p(AppsFragment.this).getInstalledApps(AppsFragment.this.getUserID());
                AppsFragment.this.scanUser();
            }
        });
        AppsViewModel appsViewModel4 = this.viewModel;
        if (appsViewModel4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel4.getLaunchLiveData().observe(getViewLifecycleOwner(), new Observer<Boolean>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment.initData.3
            @Override // androidx.lifecycle.Observer
            public final void onChanged(Boolean bool) {
                if (bool != null) {
                    bool.booleanValue();
                    AppsFragment.this.hideLoading();
                    if (bool.booleanValue()) {
                        return;
                    }
                    ToastExKt.toast(R.string.start_fail);
                }
            }
        });
        AppsViewModel appsViewModel5 = this.viewModel;
        if (appsViewModel5 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel5.getUpdateSortLiveData().observe(getViewLifecycleOwner(), new Observer<Boolean>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment.initData.4

            /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.apps.AppsFragment$initData$4$1, reason: invalid class name */
            /* JADX INFO: compiled from: AppsFragment.kt */
            @Metadata(bv = {1, 0, 3}, k = 3, mv = {1, 4, 2})
            final /* synthetic */ class AnonymousClass1 extends MutablePropertyReference0Impl {
                AnonymousClass1(AppsFragment appsFragment) {
                    super(appsFragment, AppsFragment.class, "mAdapter", "getMAdapter()Lcbfg/rvadapter/RVAdapter;", 0);
                }

                @Override // kotlin.jvm.internal.MutablePropertyReference0Impl, kotlin.reflect.KProperty0
                public Object get() {
                    return AppsFragment.access$getMAdapter$p((AppsFragment) this.receiver);
                }

                @Override // kotlin.jvm.internal.MutablePropertyReference0Impl, kotlin.reflect.KMutableProperty0
                public void set(Object obj) {
                    ((AppsFragment) this.receiver).mAdapter = (RVAdapter) obj;
                }
            }

            @Override // androidx.lifecycle.Observer
            public final void onChanged(Boolean bool) {
                if (AppsFragment.this.mAdapter != null) {
                    AppsFragment.access$getViewModel$p(AppsFragment.this).updateApkOrder(AppsFragment.this.getUserID(), AppsFragment.access$getMAdapter$p(AppsFragment.this).getItems());
                }
            }
        });
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        AppsViewModel appsViewModel = this.viewModel;
        if (appsViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel.getResultLiveData().setValue(null);
        AppsViewModel appsViewModel2 = this.viewModel;
        if (appsViewModel2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel2.getLaunchLiveData().setValue(null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void unInstallApk(final AppInfo info) {
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext()");
        MaterialDialog materialDialog = new MaterialDialog(contextRequireContext, null, 2, null);
        MaterialDialog.title$default(materialDialog, Integer.valueOf(R.string.uninstall_app), null, 2, null);
        MaterialDialog.message$default(materialDialog, null, getString(R.string.uninstall_app_hint, info.getName()), null, 5, null);
        MaterialDialog.positiveButton$default(materialDialog, Integer.valueOf(R.string.done), null, new Function1<MaterialDialog, Unit>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment$unInstallApk$$inlined$show$lambda$1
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
                AppsFragment.access$getViewModel$p(this.this$0).unInstall(info.getPackageName(), this.this$0.getUserID());
            }
        }, 2, null);
        MaterialDialog.negativeButton$default(materialDialog, Integer.valueOf(R.string.cancel), null, null, 6, null);
        materialDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void stopApk(final AppInfo info) {
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext()");
        MaterialDialog materialDialog = new MaterialDialog(contextRequireContext, null, 2, null);
        MaterialDialog.title$default(materialDialog, Integer.valueOf(R.string.app_stop), null, 2, null);
        MaterialDialog.message$default(materialDialog, null, getString(R.string.app_stop_hint, info.getName()), null, 5, null);
        MaterialDialog.positiveButton$default(materialDialog, Integer.valueOf(R.string.done), null, new Function1<MaterialDialog, Unit>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment$stopApk$$inlined$show$lambda$1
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
                BlackBoxCore.get().stopPackage(info.getPackageName(), this.this$0.getUserID());
                String string = this.this$0.getString(R.string.is_stop, info.getName());
                Intrinsics.checkNotNullExpressionValue(string, "getString(R.string.is_stop,info.name)");
                ToastExKt.toast(string);
            }
        }, 2, null);
        MaterialDialog.negativeButton$default(materialDialog, Integer.valueOf(R.string.cancel), null, null, 6, null);
        materialDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void clearApk(final AppInfo info) {
        Context contextRequireContext = requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext()");
        MaterialDialog materialDialog = new MaterialDialog(contextRequireContext, null, 2, null);
        MaterialDialog.title$default(materialDialog, Integer.valueOf(R.string.app_clear), null, 2, null);
        MaterialDialog.message$default(materialDialog, null, getString(R.string.app_clear_hint, info.getName()), null, 5, null);
        MaterialDialog.positiveButton$default(materialDialog, Integer.valueOf(R.string.done), null, new Function1<MaterialDialog, Unit>() { // from class: top.niunaijun.blackboxa.view.apps.AppsFragment$clearApk$$inlined$show$lambda$1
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
                AppsFragment.access$getViewModel$p(this.this$0).clearApkData(info.getPackageName(), this.this$0.getUserID());
            }
        }, 2, null);
        MaterialDialog.negativeButton$default(materialDialog, Integer.valueOf(R.string.cancel), null, null, 6, null);
        materialDialog.show();
    }

    public final void installApk(String source) {
        Intrinsics.checkNotNullParameter(source, "source");
        showLoading();
        AppsViewModel appsViewModel = this.viewModel;
        if (appsViewModel == null) {
            Intrinsics.throwUninitializedPropertyAccessException("viewModel");
        }
        appsViewModel.install(source, this.userID);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void scanUser() {
        FragmentActivity fragmentActivityRequireActivity = requireActivity();
        if (fragmentActivityRequireActivity == null) {
            throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.view.main.MainActivity");
        }
        ((MainActivity) fragmentActivityRequireActivity).scanUser();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showLoading() {
        if (requireActivity() instanceof LoadingActivity) {
            FragmentActivity fragmentActivityRequireActivity = requireActivity();
            if (fragmentActivityRequireActivity == null) {
                throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.view.base.LoadingActivity");
            }
            ((LoadingActivity) fragmentActivityRequireActivity).showLoading();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void hideLoading() {
        if (requireActivity() instanceof LoadingActivity) {
            FragmentActivity fragmentActivityRequireActivity = requireActivity();
            if (fragmentActivityRequireActivity == null) {
                throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.view.base.LoadingActivity");
            }
            ((LoadingActivity) fragmentActivityRequireActivity).hideLoading();
        }
    }

    /* JADX INFO: compiled from: AppsFragment.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006¨\u0006\u0007"}, d2 = {"Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;", "", "()V", "newInstance", "Ltop/niunaijun/blackboxa/view/apps/AppsFragment;", "userID", "", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final AppsFragment newInstance(int userID) {
            AppsFragment appsFragment = new AppsFragment();
            appsFragment.setArguments(BundleKt.bundleOf(TuplesKt.to("userID", Integer.valueOf(userID))));
            return appsFragment;
        }
    }
}
