###### Class top.niunaijun.blackboxa.view.xp.XpActivity (top.niunaijun.blackboxa.view.xp.XpActivity)
.class public final Ltop/niunaijun/blackboxa/view/xp/XpActivity;
.super Ltop/niunaijun/blackboxa/view/base/LoadingActivity;
.source "XpActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nXpActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 XpActivity.kt\ntop/niunaijun/blackboxa/view/xp/XpActivity\n+ 2 MaterialDialog.kt\ncom/afollestad/materialdialogs/MaterialDialog\n+ 3 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt\n*L\n1#1,151:1\n362#2,4:152\n17#3,3:156\n*E\n*S KotlinDebug\n*F\n+ 1 XpActivity.kt\ntop/niunaijun/blackboxa/view/xp/XpActivity\n*L\n112#1,4:152\n30#1,3:156\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u0000  2\u00020\u0001:\u0001 B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0012\u001a\u00020\u0013H\u0002J\u0008\u0010\u0014\u001a\u00020\u0013H\u0002J\u0010\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017H\u0002J\u0008\u0010\u0018\u001a\u00020\u0013H\u0002J\u0012\u0010\u0019\u001a\u00020\u00132\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0014J\u0008\u0010\u001c\u001a\u00020\u0013H\u0014J\u0008\u0010\u001d\u001a\u00020\u0013H\u0014J\u0010\u0010\u001e\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u0017H\u0002R\u001c\u0010\u0003\u001a\u0010\u0012\u000c\u0012\n \u0006*\u0004\u0018\u00010\u00050\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u001b\u0010\n\u001a\u00020\u000b8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000e\u0010\u000f\u001a\u0004\u0008\u000c\u0010\rR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/xp/XpActivity;",
        "Ltop/niunaijun/blackboxa/view/base/LoadingActivity;",
        "()V",
        "apkPathResult",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "Landroid/content/Intent;",
        "kotlin.jvm.PlatformType",
        "mAdapter",
        "Lcbfg/rvadapter/RVAdapter;",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        "viewBinding",
        "Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;",
        "getViewBinding",
        "()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;",
        "viewBinding$delegate",
        "Lkotlin/Lazy;",
        "viewModel",
        "Ltop/niunaijun/blackboxa/view/xp/XpViewModel;",
        "initFab",
        "",
        "initRecyclerView",
        "installModule",
        "source",
        "",
        "observeLiveData",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onStart",
        "onStop",
        "unInstallModule",
        "packageName",
        "Companion",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final Companion:Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;


# instance fields
.field private final apkPathResult:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private mAdapter:Lcbfg/rvadapter/RVAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcbfg/rvadapter/RVAdapter<",
            "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final viewBinding$delegate:Lkotlin/Lazy;

.field private viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->Companion:Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 28
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;-><init>()V

    .line 156
    new-instance v0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$$special$$inlined$inflate$1;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$$special$$inlined$inflate$1;-><init>(Landroid/app/Activity;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    .line 158
    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewBinding$delegate:Lkotlin/Lazy;

    .line 130
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Ltop/niunaijun/blackboxa/view/xp/XpActivity$apkPathResult$1;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$apkPathResult$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V

    check-cast v1, Landroidx/activity/result/ActivityResultCallback;

    invoke-virtual {p0, v0, v1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string v1, "registerForActivityResul\u2026       }\n\n        }\n    }"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->apkPathResult:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$getApkPathResult$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Landroidx/activity/result/ActivityResultLauncher;
    .registers 1

    .line 28
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->apkPathResult:Landroidx/activity/result/ActivityResultLauncher;

    return-object p0
.end method

.method public static final synthetic access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Lcbfg/rvadapter/RVAdapter;
    .registers 2

    .line 28
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez p0, :cond_9

    const-string v0, "mAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;
    .registers 1

    .line 28
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getViewModel$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Ltop/niunaijun/blackboxa/view/xp/XpViewModel;
    .registers 2

    .line 28
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    if-nez p0, :cond_9

    const-string v0, "viewModel"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$installModule(Ltop/niunaijun/blackboxa/view/xp/XpActivity;Ljava/lang/String;)V
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->installModule(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$setMAdapter$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;Lcbfg/rvadapter/RVAdapter;)V
    .registers 2

    .line 28
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    return-void
.end method

.method public static final synthetic access$setViewModel$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;Ltop/niunaijun/blackboxa/view/xp/XpViewModel;)V
    .registers 2

    .line 28
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    return-void
.end method

.method public static final synthetic access$unInstallModule(Ltop/niunaijun/blackboxa/view/xp/XpActivity;Ljava/lang/String;)V
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->unInstallModule(Ljava/lang/String;)V

    return-void
.end method

.method private final getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewBinding$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    return-object v0
.end method

.method private final initFab()V
    .registers 3

    .line 88
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    new-instance v1, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initFab$1;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initFab$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private final initRecyclerView()V
    .registers 5

    .line 73
    new-instance v0, Lcbfg/rvadapter/RVAdapter;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    new-instance v2, Ltop/niunaijun/blackboxa/view/xp/XpAdapter;

    invoke-direct {v2}, Ltop/niunaijun/blackboxa/view/xp/XpAdapter;-><init>()V

    check-cast v2, Lcbfg/rvadapter/RVHolderFactory;

    invoke-direct {v0, v1, v2}, Lcbfg/rvadapter/RVAdapter;-><init>(Landroid/content/Context;Lcbfg/rvadapter/RVHolderFactory;)V

    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object v2

    iget-object v2, v2, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v3, "viewBinding.recyclerView"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcbfg/rvadapter/RVAdapter;->bind(Landroidx/recyclerview/widget/RecyclerView;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    .line 74
    new-instance v2, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$1;

    invoke-direct {v2, p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V

    check-cast v2, Lkotlin/jvm/functions/Function3;

    invoke-virtual {v0, v2}, Lcbfg/rvadapter/RVAdapter;->setItemClickListener(Lkotlin/jvm/functions/Function3;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    .line 79
    new-instance v2, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$2;

    invoke-direct {v2, p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$2;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V

    check-cast v2, Lkotlin/jvm/functions/Function3;

    invoke-virtual {v0, v2}, Lcbfg/rvadapter/RVAdapter;->setItemLongClickListener(Lkotlin/jvm/functions/Function3;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    .line 83
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v2, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 84
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {v0}, Lcom/github/nukc/stateview/StateView;->showEmpty()Landroid/view/View;

    return-void
.end method

.method private final installModule(Ljava/lang/String;)V
    .registers 4

    .line 125
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->showLoading()V

    .line 126
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    if-nez v0, :cond_c

    const-string v1, "viewModel"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_c
    invoke-virtual {v0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->installModule(Ljava/lang/String;)V

    return-void
.end method

.method private final observeLiveData()V
    .registers 5

    .line 51
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {v0}, Lcom/github/nukc/stateview/StateView;->showLoading()Landroid/view/View;

    .line 52
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    const-string v1, "viewModel"

    if-nez v0, :cond_12

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_12
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getInstalledModule()V

    .line 53
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    if-nez v0, :cond_1c

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1c
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    move-object v2, p0

    check-cast v2, Landroidx/lifecycle/LifecycleOwner;

    new-instance v3, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$1;

    invoke-direct {v3, p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V

    check-cast v3, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v2, v3}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 62
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    if-nez v0, :cond_34

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_34
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v1, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$2;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$2;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V

    check-cast v1, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v2, v1}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method private final unInstallModule(Ljava/lang/String;)V
    .registers 9

    .line 112
    new-instance v6, Lcom/afollestad/materialdialogs/MaterialDialog;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const v0, 0x7f0f00cf

    .line 113
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f00d0

    .line 114
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->message$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0042

    .line 115
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;

    invoke-direct {v0, p0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function1;

    const/4 v4, 0x2

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f002f

    .line 119
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->negativeButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 154
    invoke-virtual {v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 38
    invoke-super {p0, p1}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->setContentView(Landroid/view/View;)V

    .line 40
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;->toolbar:Lcom/google/android/material/appbar/MaterialToolbar;

    const-string v0, "viewBinding.toolbarLayout.toolbar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, p1

    check-cast v2, Landroidx/appcompat/widget/Toolbar;

    const v3, 0x7f0f00d7

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->initToolbar$default(Ltop/niunaijun/blackboxa/view/base/BaseActivity;Landroidx/appcompat/widget/Toolbar;IZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 42
    new-instance p1, Landroidx/lifecycle/ViewModelProvider;

    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModelStoreOwner;

    sget-object v1, Ltop/niunaijun/blackboxa/util/InjectionUtil;->INSTANCE:Ltop/niunaijun/blackboxa/util/InjectionUtil;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/util/InjectionUtil;->getXpFactory()Ltop/niunaijun/blackboxa/view/xp/XpFactory;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-direct {p1, v0, v1}, Landroidx/lifecycle/ViewModelProvider;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    const-class v0, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object p1

    const-string v0, "ViewModelProvider(this, \u2026(XpViewModel::class.java)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    .line 44
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->initRecyclerView()V

    .line 45
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->initFab()V

    return-void
.end method

.method protected onStart()V
    .registers 1

    .line 98
    invoke-super {p0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->onStart()V

    .line 99
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->observeLiveData()V

    return-void
.end method

.method protected onStop()V
    .registers 5

    .line 103
    invoke-super {p0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->onStop()V

    .line 104
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    const-string v1, "viewModel"

    if-nez v0, :cond_c

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_c
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    .line 105
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    if-nez v0, :cond_1b

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1b
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    move-object v3, p0

    check-cast v3, Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/MutableLiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    .line 106
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    if-nez v0, :cond_2c

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_2c
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    .line 107
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->viewModel:Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    if-nez v0, :cond_3a

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_3a
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroidx/lifecycle/MutableLiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity.Companion (top.niunaijun.blackboxa.view.xp.XpActivity$Companion)
.class public final Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;
.super Ljava/lang/Object;
.source "XpActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;",
        "",
        "()V",
        "start",
        "",
        "context",
        "Landroid/content/Context;",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 144
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final start(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 147
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity.AnonymousClass1 (top.niunaijun.blackboxa.view.xp.XpActivity$initFab$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpActivity$initFab$1;
.super Ljava/lang/Object;
.source "XpActivity.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;->initFab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "onClick"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initFab$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 89
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initFab$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    check-cast v0, Landroid/content/Context;

    const-class v1, Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "onlyShowXp"

    const/4 v1, 0x1

    .line 90
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 91
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initFab$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$getApkPathResult$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity.C02301 (top.niunaijun.blackboxa.view.xp.XpActivity$initRecyclerView$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$1;
.super Lkotlin/jvm/internal/Lambda;
.source "XpActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;->initRecyclerView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroid/view/View;",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\n\u00a2\u0006\u0002\u0008\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "view",
        "Landroid/view/View;",
        "item",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        "position",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 28
    check-cast p1, Landroid/view/View;

    check-cast p2, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$1;->invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/XpModuleInfo;I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/XpModuleInfo;I)V
    .registers 10

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "item"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->getEnable()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, p1}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->setEnable(Z)V

    .line 76
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object p1

    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->getEnable()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->setModuleEnable(Ljava/lang/String;Z)V

    .line 77
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move v1, p3

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcbfg/rvadapter/RVAdapter;->replaceAt$default(Lcbfg/rvadapter/RVAdapter;ILjava/lang/Object;ZILjava/lang/Object;)V

    const p1, 0x7f0f00b5

    .line 78
    invoke-static {p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(I)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity.AnonymousClass2 (top.niunaijun.blackboxa.view.xp.XpActivity$initRecyclerView$2)
.class final Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$2;
.super Lkotlin/jvm/internal/Lambda;
.source "XpActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;->initRecyclerView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroid/view/View;",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\n\u00a2\u0006\u0002\u0008\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "<anonymous parameter 0>",
        "Landroid/view/View;",
        "item",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        "<anonymous parameter 2>",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$2;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 28
    check-cast p1, Landroid/view/View;

    check-cast p2, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$2;->invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/XpModuleInfo;I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/XpModuleInfo;I)V
    .registers 4

    const-string p3, "<anonymous parameter 0>"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "item"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$initRecyclerView$2;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$unInstallModule(Ltop/niunaijun/blackboxa/view/xp/XpActivity;Ljava/lang/String;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity.C02311 (top.niunaijun.blackboxa.view.xp.XpActivity$observeLiveData$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$1;
.super Ljava/lang/Object;
.source "XpActivity.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;->observeLiveData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroidx/lifecycle/Observer<",
        "Ljava/util/List<",
        "+",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        ">;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u001a\u0010\u0002\u001a\u0016\u0012\u0004\u0012\u00020\u0004 \u0005*\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        "kotlin.jvm.PlatformType",
        "onChanged"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 28
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$1;->onChanged(Ljava/util/List;)V

    return-void
.end method

.method public final onChanged(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
            ">;)V"
        }
    .end annotation

    .line 54
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_e

    :cond_c
    const/4 v0, 0x0

    goto :goto_f

    :cond_e
    :goto_e
    const/4 v0, 0x1

    :goto_f
    if-eqz v0, :cond_1d

    .line 55
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showEmpty()Landroid/view/View;

    goto :goto_36

    .line 57
    :cond_1d
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lcbfg/rvadapter/RVAdapter;->setItems$default(Lcbfg/rvadapter/RVAdapter;Ljava/util/List;ZZILjava/lang/Object;)Lcbfg/rvadapter/RVAdapter;

    .line 58
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showContent()V

    :goto_36
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity.C02322 (top.niunaijun.blackboxa.view.xp.XpActivity$observeLiveData$2)
.class final Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$2;
.super Ljava/lang/Object;
.source "XpActivity.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;->observeLiveData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroidx/lifecycle/Observer<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
        "kotlin.jvm.PlatformType",
        "onChanged"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$2;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 28
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$2;->onChanged(Ljava/lang/String;)V

    return-void
.end method

.method public final onChanged(Ljava/lang/String;)V
    .registers 4

    .line 63
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 64
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$2;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->hideLoading()V

    .line 65
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$2;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    const-string v1, "it"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 66
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$observeLiveData$2;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->getInstalledModule()V

    :cond_21
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity$$special$$inlined$inflate$1 (top.niunaijun.blackboxa.view.xp.XpActivity$$special$$inlined$inflate$1)
.class public final Ltop/niunaijun/blackboxa/view/xp/XpActivity$$special$$inlined$inflate$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ViewBindingEx.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nViewBindingEx.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt$inflate$1\n+ 2 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt\n*L\n1#1,42:1\n31#2,2:43\n*E\n*S KotlinDebug\n*F\n+ 1 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt$inflate$1\n*L\n18#1,2:43\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u000c\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0010\u0000\u001a\u0002H\u0001\"\n\u0008\u0000\u0010\u0001\u0018\u0001*\u00020\u0002H\n\u00a2\u0006\u0004\u0008\u0003\u0010\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "T",
        "Landroidx/viewbinding/ViewBinding;",
        "invoke",
        "()Landroidx/viewbinding/ViewBinding;",
        "top/niunaijun/blackboxa/util/ViewBindingExKt$inflate$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $this_inflate:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$$special$$inlined$inflate$1;->$this_inflate:Landroid/app/Activity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/viewbinding/ViewBinding;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$$special$$inlined$inflate$1;->$this_inflate:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "layoutInflater"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    const-class v1, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/view/LayoutInflater;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "inflate"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v3, "T::class.java.getMethod(\u2026youtInflater::class.java)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    const/4 v0, 0x0

    .line 44
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_30

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    check-cast v0, Landroidx/viewbinding/ViewBinding;

    return-object v0

    :cond_30
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.ActivityXpBinding"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$$special$$inlined$inflate$1;->invoke()Landroidx/viewbinding/ViewBinding;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity$apkPathResult$1 (top.niunaijun.blackboxa.view.xp.XpActivity$apkPathResult$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpActivity$apkPathResult$1;
.super Ljava/lang/Object;
.source "XpActivity.kt"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<O:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroidx/activity/result/ActivityResultCallback<",
        "Landroidx/activity/result/ActivityResult;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroidx/activity/result/ActivityResult;",
        "kotlin.jvm.PlatformType",
        "onActivityResult"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$apkPathResult$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityResult(Landroidx/activity/result/ActivityResult;)V
    .registers 4

    const-string v0, "it"

    .line 131
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getResultCode()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1f

    .line 132
    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getData()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_1f

    const-string v0, "source"

    .line 133
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 135
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$apkPathResult$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$installModule(Ltop/niunaijun/blackboxa/view/xp/XpActivity;Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method public bridge synthetic onActivityResult(Ljava/lang/Object;)V
    .registers 2

    .line 28
    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$apkPathResult$1;->onActivityResult(Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpActivity$unInstallModule$$inlined$show$lambda$1 (top.niunaijun.blackboxa.view.xp.XpActivity$unInstallModule$$inlined$show$lambda$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;
.super Lkotlin/jvm/internal/Lambda;
.source "XpActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpActivity;->unInstallModule(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "invoke",
        "top/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $packageName$inlined:Ljava/lang/String;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;->$packageName$inlined:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 28
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 3

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->showLoading()V

    .line 117
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpActivity;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/xp/XpActivity;)Ltop/niunaijun/blackboxa/view/xp/XpViewModel;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/xp/XpActivity$unInstallModule$$inlined$show$lambda$1;->$packageName$inlined:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/view/xp/XpViewModel;->unInstallModule(Ljava/lang/String;)V

    return-void
.end method
