###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity (top.niunaijun.blackboxa.view.gms.GmsManagerActivity)
.class public final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;
.super Ltop/niunaijun/blackboxa/view/base/LoadingActivity;
.source "GmsManagerActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGmsManagerActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GmsManagerActivity.kt\ntop/niunaijun/blackboxa/view/gms/GmsManagerActivity\n+ 2 MaterialDialog.kt\ncom/afollestad/materialdialogs/MaterialDialog\n+ 3 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt\n*L\n1#1,133:1\n362#2,4:134\n362#2,4:138\n17#3,3:142\n*E\n*S KotlinDebug\n*F\n+ 1 GmsManagerActivity.kt\ntop/niunaijun/blackboxa/view/gms/GmsManagerActivity\n*L\n99#1,4:134\n113#1,4:138\n31#1,3:142\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u001a2\u00020\u0001:\u0001\u001aB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u000e\u001a\u00020\u000fH\u0002J\u0008\u0010\u0010\u001a\u00020\u000fH\u0002J\u0018\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0002J\u0012\u0010\u0016\u001a\u00020\u000f2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u0014J\u0018\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0002R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0008\u0010\tR\u000e\u0010\u000c\u001a\u00020\rX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;",
        "Ltop/niunaijun/blackboxa/view/base/LoadingActivity;",
        "()V",
        "mAdapter",
        "Lcbfg/rvadapter/RVAdapter;",
        "Ltop/niunaijun/blackboxa/bean/GmsBean;",
        "viewBinding",
        "Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;",
        "getViewBinding",
        "()Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;",
        "viewBinding$delegate",
        "Lkotlin/Lazy;",
        "viewModel",
        "Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;",
        "initRecyclerView",
        "",
        "initViewModel",
        "installGms",
        "userID",
        "",
        "checkbox",
        "Landroid/widget/Switch;",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "uninstallGms",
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
.field public static final Companion:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;


# instance fields
.field private mAdapter:Lcbfg/rvadapter/RVAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcbfg/rvadapter/RVAdapter<",
            "Ltop/niunaijun/blackboxa/bean/GmsBean;",
            ">;"
        }
    .end annotation
.end field

.field private final viewBinding$delegate:Lkotlin/Lazy;

.field private viewModel:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->Companion:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 25
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;-><init>()V

    .line 142
    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$$special$$inlined$inflate$1;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$$special$$inlined$inflate$1;-><init>(Landroid/app/Activity;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    .line 144
    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->viewBinding$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)Lcbfg/rvadapter/RVAdapter;
    .registers 2

    .line 25
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez p0, :cond_9

    const-string v0, "mAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$getViewModel$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;
    .registers 2

    .line 25
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->viewModel:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    if-nez p0, :cond_9

    const-string v0, "viewModel"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$installGms(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V
    .registers 3

    .line 25
    invoke-direct {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->installGms(ILandroid/widget/Switch;)V

    return-void
.end method

.method public static final synthetic access$setMAdapter$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;Lcbfg/rvadapter/RVAdapter;)V
    .registers 2

    .line 25
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    return-void
.end method

.method public static final synthetic access$setViewModel$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;)V
    .registers 2

    .line 25
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->viewModel:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    return-void
.end method

.method public static final synthetic access$uninstallGms(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V
    .registers 3

    .line 25
    invoke-direct {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->uninstallGms(ILandroid/widget/Switch;)V

    return-void
.end method

.method private final getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->viewBinding$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;

    return-object v0
.end method

.method private final initRecyclerView()V
    .registers 5

    .line 85
    new-instance v0, Lcbfg/rvadapter/RVAdapter;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    new-instance v2, Ltop/niunaijun/blackboxa/view/gms/GmsAdapter;

    invoke-direct {v2}, Ltop/niunaijun/blackboxa/view/gms/GmsAdapter;-><init>()V

    check-cast v2, Lcbfg/rvadapter/RVHolderFactory;

    invoke-direct {v0, v1, v2}, Lcbfg/rvadapter/RVAdapter;-><init>(Landroid/content/Context;Lcbfg/rvadapter/RVHolderFactory;)V

    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;

    move-result-object v2

    iget-object v2, v2, Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v3, "viewBinding.recyclerView"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcbfg/rvadapter/RVAdapter;->bind(Landroidx/recyclerview/widget/RecyclerView;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    .line 86
    new-instance v2, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initRecyclerView$1;

    invoke-direct {v2, p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initRecyclerView$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)V

    check-cast v2, Lkotlin/jvm/functions/Function3;

    invoke-virtual {v0, v2}, Lcbfg/rvadapter/RVAdapter;->setItemClickListener(Lkotlin/jvm/functions/Function3;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    .line 94
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v2, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    return-void
.end method

.method private final initViewModel()V
    .registers 5

    .line 43
    new-instance v0, Landroidx/lifecycle/ViewModelProvider;

    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/ViewModelStoreOwner;

    sget-object v2, Ltop/niunaijun/blackboxa/util/InjectionUtil;->INSTANCE:Ltop/niunaijun/blackboxa/util/InjectionUtil;

    invoke-virtual {v2}, Ltop/niunaijun/blackboxa/util/InjectionUtil;->getGmsFactory()Ltop/niunaijun/blackboxa/view/gms/GmsFactory;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-direct {v0, v1, v2}, Landroidx/lifecycle/ViewModelProvider;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    const-class v1, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v0

    const-string v1, "ViewModelProvider(this, \u2026GmsViewModel::class.java]"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->viewModel:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    .line 44
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->showLoading()V

    .line 46
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->viewModel:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    const-string v1, "viewModel"

    if-nez v0, :cond_2b

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_2b
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->getMInstalledLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    move-object v2, p0

    check-cast v2, Landroidx/lifecycle/LifecycleOwner;

    new-instance v3, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$1;

    invoke-direct {v3, p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)V

    check-cast v3, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v2, v3}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 51
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->viewModel:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    if-nez v0, :cond_43

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_43
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->getMUpdateInstalledLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v3, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;

    invoke-direct {v3, p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)V

    check-cast v3, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v2, v3}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 81
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->viewModel:Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    if-nez v0, :cond_58

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_58
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->getInstalledUser()V

    return-void
.end method

.method private final installGms(ILandroid/widget/Switch;)V
    .registers 10

    .line 99
    new-instance v6, Lcom/afollestad/materialdialogs/MaterialDialog;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const v0, 0x7f0f0044

    .line 100
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0045

    .line 101
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->message$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0042

    .line 102
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;

    invoke-direct {v0, p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function1;

    const/4 v4, 0x2

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f002f

    .line 106
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$2;

    invoke-direct {v0, p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$2;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function1;

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->negativeButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 136
    invoke-virtual {v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    return-void
.end method

.method private final uninstallGms(ILandroid/widget/Switch;)V
    .registers 10

    .line 113
    new-instance v6, Lcom/afollestad/materialdialogs/MaterialDialog;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const v0, 0x7f0f0040

    .line 114
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0041

    .line 115
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->message$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0042

    .line 116
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;

    invoke-direct {v0, p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function1;

    const/4 v4, 0x2

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f002f

    .line 120
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$2;

    invoke-direct {v0, p0, p1, p2}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$2;-><init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function1;

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->negativeButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 140
    invoke-virtual {v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 34
    invoke-super {p0, p1}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->setContentView(Landroid/view/View;)V

    .line 36
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;->toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;->toolbar:Lcom/google/android/material/appbar/MaterialToolbar;

    const-string v0, "viewBinding.toolbarLayout.toolbar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, p1

    check-cast v2, Landroidx/appcompat/widget/Toolbar;

    const v3, 0x7f0f005b

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->initToolbar$default(Ltop/niunaijun/blackboxa/view/base/BaseActivity;Landroidx/appcompat/widget/Toolbar;IZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 37
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->initViewModel()V

    .line 39
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->initRecyclerView()V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity.Companion (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$Companion)
.class public final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;
.super Ljava/lang/Object;
.source "GmsManagerActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;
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
        "Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;",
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

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 127
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final start(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 130
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity.AnonymousClass1 (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$initRecyclerView$1)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initRecyclerView$1;
.super Lkotlin/jvm/internal/Lambda;
.source "GmsManagerActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->initRecyclerView()V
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
        "Ltop/niunaijun/blackboxa/bean/GmsBean;",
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
        "Ltop/niunaijun/blackboxa/bean/GmsBean;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initRecyclerView$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 25
    check-cast p1, Landroid/view/View;

    check-cast p2, Ltop/niunaijun/blackboxa/bean/GmsBean;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initRecyclerView$1;->invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/GmsBean;I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/GmsBean;I)V
    .registers 5

    const-string p3, "view"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "item"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const p3, 0x7f08006e

    .line 87
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    .line 88
    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/GmsBean;->isInstalledGms()Z

    move-result p3

    const-string v0, "checkbox"

    if-eqz p3, :cond_28

    .line 89
    iget-object p3, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initRecyclerView$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/GmsBean;->getUserID()I

    move-result p2

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, p2, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->access$uninstallGms(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V

    goto :goto_34

    .line 91
    :cond_28
    iget-object p3, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initRecyclerView$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/GmsBean;->getUserID()I

    move-result p2

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, p2, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->access$installGms(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V

    :goto_34
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity.C02191 (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$initViewModel$1)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$1;
.super Ljava/lang/Object;
.source "GmsManagerActivity.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->initViewModel()V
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
        "Ltop/niunaijun/blackboxa/bean/GmsBean;",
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
        "Ltop/niunaijun/blackboxa/bean/GmsBean;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 25
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$1;->onChanged(Ljava/util/List;)V

    return-void
.end method

.method public final onChanged(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/GmsBean;",
            ">;)V"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->hideLoading()V

    .line 48
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lcbfg/rvadapter/RVAdapter;->setItems$default(Lcbfg/rvadapter/RVAdapter;Ljava/util/List;ZZILjava/lang/Object;)Lcbfg/rvadapter/RVAdapter;

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity.AnonymousClass2 (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$initViewModel$2)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;
.super Ljava/lang/Object;
.source "GmsManagerActivity.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->initViewModel()V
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
        "Ltop/niunaijun/blackboxa/bean/GmsInstallBean;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGmsManagerActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GmsManagerActivity.kt\ntop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2\n+ 2 MaterialDialog.kt\ncom/afollestad/materialdialogs/MaterialDialog\n*L\n1#1,133:1\n362#2,4:134\n*E\n*S KotlinDebug\n*F\n+ 1 GmsManagerActivity.kt\ntop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2\n*L\n73#1,4:134\n*E\n"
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
        "result",
        "Ltop/niunaijun/blackboxa/bean/GmsInstallBean;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 25
    check-cast p1, Ltop/niunaijun/blackboxa/bean/GmsInstallBean;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;->onChanged(Ltop/niunaijun/blackboxa/bean/GmsInstallBean;)V

    return-void
.end method

.method public final onChanged(Ltop/niunaijun/blackboxa/bean/GmsInstallBean;)V
    .registers 11

    if-nez p1, :cond_3

    return-void

    .line 56
    :cond_3
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcbfg/rvadapter/RVAdapter;->getItems()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 57
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v4, 0x0

    :goto_16
    if-ge v4, v2, :cond_48

    .line 58
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ltop/niunaijun/blackboxa/bean/GmsBean;

    .line 59
    invoke-virtual {v5}, Ltop/niunaijun/blackboxa/bean/GmsBean;->getUserID()I

    move-result v1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/GmsInstallBean;->getUserID()I

    move-result v3

    if-ne v1, v3, :cond_45

    .line 60
    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/GmsInstallBean;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 61
    invoke-virtual {v5}, Ltop/niunaijun/blackboxa/bean/GmsBean;->isInstalledGms()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {v5, v0}, Ltop/niunaijun/blackboxa/bean/GmsBean;->setInstalledGms(Z)V

    .line 63
    :cond_38
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lcbfg/rvadapter/RVAdapter;->replaceAt$default(Lcbfg/rvadapter/RVAdapter;ILjava/lang/Object;ZILjava/lang/Object;)V

    goto :goto_48

    :cond_45
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    .line 68
    :cond_48
    :goto_48
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->hideLoading()V

    .line 70
    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/GmsInstallBean;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 71
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/GmsInstallBean;->getMsg()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_8f

    .line 73
    :cond_5d
    new-instance v0, Lcom/afollestad/materialdialogs/MaterialDialog;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    check-cast v1, Landroid/content/Context;

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3, v2}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const v1, 0x7f0f005b

    .line 74
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1, v2, v3, v2}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 75
    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/GmsInstallBean;->getMsg()Ljava/lang/String;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    const/4 v5, 0x5

    const/4 v6, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->message$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f0042

    .line 76
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v5, 0x6

    invoke-static/range {v1 .. v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 136
    invoke-virtual {v0}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    :goto_8f
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity$$special$$inlined$inflate$1 (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$$special$$inlined$inflate$1)
.class public final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$$special$$inlined$inflate$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ViewBindingEx.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;",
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

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$$special$$inlined$inflate$1;->$this_inflate:Landroid/app/Activity;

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
            "Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$$special$$inlined$inflate$1;->$this_inflate:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "layoutInflater"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    const-class v1, Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;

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

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/ActivityGmsBinding;

    check-cast v0, Landroidx/viewbinding/ViewBinding;

    return-object v0

    :cond_30
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.ActivityGmsBinding"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$$special$$inlined$inflate$1;->invoke()Landroidx/viewbinding/ViewBinding;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity$installGms$$inlined$show$lambda$1 (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$installGms$$inlined$show$lambda$1)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;
.super Lkotlin/jvm/internal/Lambda;
.source "GmsManagerActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->installGms(ILandroid/widget/Switch;)V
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
        "top/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $checkbox$inlined:Landroid/widget/Switch;

.field final synthetic $userID$inlined:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;->$userID$inlined:I

    iput-object p3, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;->$checkbox$inlined:Landroid/widget/Switch;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 25
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 3

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->showLoading()V

    .line 104
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$1;->$userID$inlined:I

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->installGms(I)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity$installGms$$inlined$show$lambda$2 (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$installGms$$inlined$show$lambda$2)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$2;
.super Lkotlin/jvm/internal/Lambda;
.source "GmsManagerActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->installGms(ILandroid/widget/Switch;)V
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
        "top/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$1$2"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $checkbox$inlined:Landroid/widget/Switch;

.field final synthetic $userID$inlined:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$2;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$2;->$userID$inlined:I

    iput-object p3, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$2;->$checkbox$inlined:Landroid/widget/Switch;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 25
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$2;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 3

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$installGms$$inlined$show$lambda$2;->$checkbox$inlined:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity$uninstallGms$$inlined$show$lambda$1 (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$uninstallGms$$inlined$show$lambda$1)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;
.super Lkotlin/jvm/internal/Lambda;
.source "GmsManagerActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->uninstallGms(ILandroid/widget/Switch;)V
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
        "top/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $checkbox$inlined:Landroid/widget/Switch;

.field final synthetic $userID$inlined:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;->$userID$inlined:I

    iput-object p3, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;->$checkbox$inlined:Landroid/widget/Switch;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 25
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 3

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->showLoading()V

    .line 118
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;)Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;

    move-result-object p1

    iget v0, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$1;->$userID$inlined:I

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;->uninstallGms(I)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.gms.GmsManagerActivity$uninstallGms$$inlined$show$lambda$2 (top.niunaijun.blackboxa.view.gms.GmsManagerActivity$uninstallGms$$inlined$show$lambda$2)
.class final Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$2;
.super Lkotlin/jvm/internal/Lambda;
.source "GmsManagerActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->uninstallGms(ILandroid/widget/Switch;)V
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
        "top/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$1$2"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $checkbox$inlined:Landroid/widget/Switch;

.field final synthetic $userID$inlined:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;ILandroid/widget/Switch;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$2;->this$0:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;

    iput p2, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$2;->$userID$inlined:I

    iput-object p3, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$2;->$checkbox$inlined:Landroid/widget/Switch;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 25
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$2;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 3

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$uninstallGms$$inlined$show$lambda$2;->$checkbox$inlined:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    return-void
.end method
