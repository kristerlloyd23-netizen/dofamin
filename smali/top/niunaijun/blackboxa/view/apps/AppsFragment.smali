###### Class top.niunaijun.blackboxa.view.apps.AppsFragment (top.niunaijun.blackboxa.view.apps.AppsFragment)
.class public final Ltop/niunaijun/blackboxa/view/apps/AppsFragment;
.super Landroidx/fragment/app/Fragment;
.source "AppsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppsFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppsFragment.kt\ntop/niunaijun/blackboxa/view/apps/AppsFragment\n+ 2 MaterialDialog.kt\ncom/afollestad/materialdialogs/MaterialDialog\n+ 3 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt\n*L\n1#1,326:1\n362#2,4:327\n362#2,4:331\n362#2,4:335\n21#3,3:339\n*E\n*S KotlinDebug\n*F\n+ 1 AppsFragment.kt\ntop/niunaijun/blackboxa/view/apps/AppsFragment\n*L\n246#1,4:327\n262#1,4:331\n278#1,4:335\n46#1,3:339\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0018\u0000 ;2\u00020\u0001:\u0001;B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J\u0008\u0010\u0019\u001a\u00020\u0017H\u0002J\u0008\u0010\u001a\u001a\u00020\u0017H\u0002J\u000e\u0010\u001b\u001a\u00020\u00172\u0006\u0010\u001c\u001a\u00020\u001dJ\u0008\u0010\u001e\u001a\u00020\u0017H\u0002J\u0018\u0010\u001f\u001a\u00020\u00172\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0002J\u0018\u0010$\u001a\u00020%2\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0002J\u0012\u0010&\u001a\u00020\u00172\u0008\u0010\'\u001a\u0004\u0018\u00010(H\u0016J$\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020,2\u0008\u0010-\u001a\u0004\u0018\u00010.2\u0008\u0010\'\u001a\u0004\u0018\u00010(H\u0016J\u0018\u0010/\u001a\u00020\u00172\u0006\u00100\u001a\u00020\t2\u0006\u00101\u001a\u00020\tH\u0002J\u0008\u00102\u001a\u00020\u0017H\u0016J\u0008\u00103\u001a\u00020\u0017H\u0016J\u001a\u00104\u001a\u00020\u00172\u0006\u00105\u001a\u00020*2\u0008\u0010\'\u001a\u0004\u0018\u00010(H\u0016J\u0008\u00106\u001a\u00020\u0017H\u0002J\u0008\u00107\u001a\u00020\u0017H\u0002J\u0008\u00108\u001a\u00020\u0017H\u0002J\u0010\u00109\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J\u0010\u0010:\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0005H\u0002R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001b\u0010\u000e\u001a\u00020\u000f8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0012\u0010\u0013\u001a\u0004\u0008\u0010\u0010\u0011R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006<"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/apps/AppsFragment;",
        "Landroidx/fragment/app/Fragment;",
        "()V",
        "mAdapter",
        "Lcbfg/rvadapter/RVAdapter;",
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
        "popupMenu",
        "Landroidx/appcompat/widget/PopupMenu;",
        "userID",
        "",
        "getUserID",
        "()I",
        "setUserID",
        "(I)V",
        "viewBinding",
        "Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;",
        "getViewBinding",
        "()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;",
        "viewBinding$delegate",
        "Lkotlin/Lazy;",
        "viewModel",
        "Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;",
        "clearApk",
        "",
        "info",
        "hideLoading",
        "initData",
        "installApk",
        "source",
        "",
        "interceptTouch",
        "isDownAndUp",
        "point",
        "Landroid/graphics/Point;",
        "e",
        "Landroid/view/MotionEvent;",
        "isMove",
        "",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onItemMove",
        "fromPosition",
        "toPosition",
        "onStart",
        "onStop",
        "onViewCreated",
        "view",
        "scanUser",
        "setOnLongClick",
        "showLoading",
        "stopApk",
        "unInstallApk",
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
.field public static final Companion:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;


# instance fields
.field private mAdapter:Lcbfg/rvadapter/RVAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcbfg/rvadapter/RVAdapter<",
            "Ltop/niunaijun/blackboxa/bean/AppInfo;",
            ">;"
        }
    .end annotation
.end field

.field private popupMenu:Landroidx/appcompat/widget/PopupMenu;

.field private userID:I

.field private final viewBinding$delegate:Lkotlin/Lazy;

.field private viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->Companion:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 339
    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$$special$$inlined$inflate$1;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$$special$$inlined$inflate$1;-><init>(Landroidx/fragment/app/Fragment;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    .line 341
    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewBinding$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$clearApk(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->clearApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    return-void
.end method

.method public static final synthetic access$getMAdapter$li(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Lcbfg/rvadapter/RVAdapter;
    .registers 1

    .line 38
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    return-object p0
.end method

.method public static final synthetic access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Lcbfg/rvadapter/RVAdapter;
    .registers 2

    .line 38
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez p0, :cond_9

    const-string v0, "mAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$getPopupMenu$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Landroidx/appcompat/widget/PopupMenu;
    .registers 1

    .line 38
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->popupMenu:Landroidx/appcompat/widget/PopupMenu;

    return-object p0
.end method

.method public static final synthetic access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;
    .registers 1

    .line 38
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getViewModel$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;
    .registers 2

    .line 38
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    if-nez p0, :cond_9

    const-string v0, "viewModel"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$hideLoading(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->hideLoading()V

    return-void
.end method

.method public static final synthetic access$isDownAndUp(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroid/graphics/Point;Landroid/view/MotionEvent;)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->isDownAndUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)V

    return-void
.end method

.method public static final synthetic access$isMove(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->isMove(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$onItemMove(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;II)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->onItemMove(II)V

    return-void
.end method

.method public static final synthetic access$scanUser(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->scanUser()V

    return-void
.end method

.method public static final synthetic access$setMAdapter$li(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Lcbfg/rvadapter/RVAdapter;)V
    .registers 2

    .line 38
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    return-void
.end method

.method public static final synthetic access$setMAdapter$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Lcbfg/rvadapter/RVAdapter;)V
    .registers 2

    .line 38
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    return-void
.end method

.method public static final synthetic access$setPopupMenu$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroidx/appcompat/widget/PopupMenu;)V
    .registers 2

    .line 38
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->popupMenu:Landroidx/appcompat/widget/PopupMenu;

    return-void
.end method

.method public static final synthetic access$setViewModel$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;)V
    .registers 2

    .line 38
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    return-void
.end method

.method public static final synthetic access$showLoading(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->showLoading()V

    return-void
.end method

.method public static final synthetic access$stopApk(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->stopApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    return-void
.end method

.method public static final synthetic access$unInstallApk(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 2

    .line 38
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->unInstallApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    return-void
.end method

.method private final clearApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 9

    .line 278
    new-instance v6, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "requireContext()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const v0, 0x7f0f0021

    .line 279
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 280
    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f0f0022

    invoke-virtual {p0, v1, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->message$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0042

    .line 281
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;

    invoke-direct {v0, p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function1;

    const/4 v2, 0x0

    const/4 v4, 0x2

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f002f

    .line 285
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->negativeButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 337
    invoke-virtual {v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    return-void
.end method

.method private final getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewBinding$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    return-object v0
.end method

.method private final hideLoading()V
    .registers 3

    .line 308
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    if-eqz v0, :cond_1c

    .line 309
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_14

    check-cast v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->hideLoading()V

    goto :goto_1c

    :cond_14
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type top.niunaijun.blackboxa.view.base.LoadingActivity"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1c
    :goto_1c
    return-void
.end method

.method private final initData()V
    .registers 5

    .line 199
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {v0}, Lcom/github/nukc/stateview/StateView;->showLoading()Landroid/view/View;

    .line 200
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    const-string v1, "viewModel"

    if-nez v0, :cond_12

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_12
    iget v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->userID:I

    invoke-virtual {v0, v2}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getInstalledApps(I)V

    .line 201
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    if-nez v0, :cond_1e

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1e
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v2

    new-instance v3, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$1;

    invoke-direct {v3, p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    check-cast v3, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v2, v3}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 213
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    if-nez v0, :cond_37

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_37
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v2

    new-instance v3, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;

    invoke-direct {v3, p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    check-cast v3, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v2, v3}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 223
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    if-nez v0, :cond_50

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_50
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getLaunchLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v2

    new-instance v3, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$3;

    invoke-direct {v3, p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$3;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    check-cast v3, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v2, v3}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 232
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    if-nez v0, :cond_69

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_69
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getUpdateSortLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v1

    new-instance v2, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;

    invoke-direct {v2, p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    check-cast v2, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v1, v2}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method private final interceptTouch()V
    .registers 4

    .line 105
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 106
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object v1

    iget-object v1, v1, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;

    invoke-direct {v2, p0, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroid/graphics/Point;)V

    check-cast v2, Landroid/view/View$OnTouchListener;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private final isDownAndUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)V
    .registers 5

    .line 145
    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    .line 146
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    sub-float/2addr p1, p2

    .line 148
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/16 v0, 0xa

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_2e

    .line 149
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-eqz p2, :cond_26

    check-cast p2, Ltop/niunaijun/blackboxa/view/main/MainActivity;

    const/4 v0, 0x0

    int-to-float v1, v0

    cmpg-float p1, p1, v1

    if-gez p1, :cond_22

    const/4 v0, 0x1

    :cond_22
    invoke-virtual {p2, v0}, Ltop/niunaijun/blackboxa/view/main/MainActivity;->showFloatButton(Z)V

    goto :goto_2e

    :cond_26
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "null cannot be cast to non-null type top.niunaijun.blackboxa.view.main.MainActivity"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2e
    :goto_2e
    return-void
.end method

.method private final isMove(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 135
    iget v0, p1, Landroid/graphics/Point;->x:I

    .line 136
    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    .line 138
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float p1, p1

    .line 139
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/16 p2, 0x28

    int-to-float p2, p2

    cmpl-float v0, v0, p2

    if-gtz v0, :cond_26

    cmpl-float p1, p1, p2

    if-lez p1, :cond_24

    goto :goto_26

    :cond_24
    const/4 p1, 0x0

    goto :goto_27

    :cond_26
    :goto_26
    const/4 p1, 0x1

    :goto_27
    return p1
.end method

.method private final onItemMove(II)V
    .registers 8

    const-string v0, "mAdapter"

    if-ge p1, p2, :cond_19

    move v1, p1

    :goto_5
    if-ge v1, p2, :cond_33

    .line 156
    iget-object v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez v2, :cond_e

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_e
    invoke-virtual {v2}, Lcbfg/rvadapter/RVAdapter;->getItems()Ljava/util/List;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    invoke-static {v2, v1, v3}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    move v1, v3

    goto :goto_5

    :cond_19
    add-int/lit8 v1, p2, 0x1

    if-lt p1, v1, :cond_33

    move v2, p1

    .line 160
    :goto_1e
    iget-object v3, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez v3, :cond_25

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_25
    invoke-virtual {v3}, Lcbfg/rvadapter/RVAdapter;->getItems()Ljava/util/List;

    move-result-object v3

    add-int/lit8 v4, v2, -0x1

    invoke-static {v3, v2, v4}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    if-eq v2, v1, :cond_33

    add-int/lit8 v2, v2, -0x1

    goto :goto_1e

    .line 163
    :cond_33
    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez v1, :cond_3a

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_3a
    invoke-virtual {v1, p1, p2}, Lcbfg/rvadapter/RVAdapter;->notifyItemMoved(II)V

    return-void
.end method

.method private final scanUser()V
    .registers 3

    .line 297
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_c

    check-cast v0, Ltop/niunaijun/blackboxa/view/main/MainActivity;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/main/MainActivity;->scanUser()V

    return-void

    :cond_c
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type top.niunaijun.blackboxa.view.main.MainActivity"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final setOnLongClick()V
    .registers 3

    .line 167
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez v0, :cond_9

    const-string v1, "mAdapter"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    new-instance v1, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    check-cast v1, Lkotlin/jvm/functions/Function3;

    invoke-virtual {v0, v1}, Lcbfg/rvadapter/RVAdapter;->setItemLongClickListener(Lkotlin/jvm/functions/Function3;)Lcbfg/rvadapter/RVAdapter;

    return-void
.end method

.method private final showLoading()V
    .registers 3

    .line 301
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    if-eqz v0, :cond_1c

    .line 302
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_14

    check-cast v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->showLoading()V

    goto :goto_1c

    :cond_14
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type top.niunaijun.blackboxa.view.base.LoadingActivity"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1c
    :goto_1c
    return-void
.end method

.method private final stopApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 9

    .line 262
    new-instance v6, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "requireContext()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const v0, 0x7f0f0026

    .line 263
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 264
    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f0f0027

    invoke-virtual {p0, v1, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->message$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0042

    .line 265
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;

    invoke-direct {v0, p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function1;

    const/4 v2, 0x0

    const/4 v4, 0x2

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f002f

    .line 269
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->negativeButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 333
    invoke-virtual {v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    return-void
.end method

.method private final unInstallApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 9

    .line 246
    new-instance v6, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "requireContext()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const v0, 0x7f0f00cc

    .line 247
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6, v0, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 248
    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f0f00cd

    invoke-virtual {p0, v1, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->message$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0042

    .line 249
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;

    invoke-direct {v0, p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function1;

    const/4 v2, 0x0

    const/4 v4, 0x2

    move-object v0, v6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f002f

    .line 253
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-static/range {v0 .. v5}, Lcom/afollestad/materialdialogs/MaterialDialog;->negativeButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 329
    invoke-virtual {v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    return-void
.end method


# virtual methods
.method public final getUserID()I
    .registers 2

    .line 40
    iget v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->userID:I

    return v0
.end method

.method public final installApk(Ljava/lang/String;)V
    .registers 4

    const-string v0, "source"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 291
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->showLoading()V

    .line 292
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    if-nez v0, :cond_11

    const-string v1, "viewModel"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_11
    iget v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->userID:I

    invoke-virtual {v0, p1, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->install(Ljava/lang/String;I)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 52
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 54
    new-instance p1, Landroidx/lifecycle/ViewModelProvider;

    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModelStoreOwner;

    sget-object v1, Ltop/niunaijun/blackboxa/util/InjectionUtil;->INSTANCE:Ltop/niunaijun/blackboxa/util/InjectionUtil;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/util/InjectionUtil;->getAppsFactory()Ltop/niunaijun/blackboxa/view/apps/AppsFactory;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-direct {p1, v0, v1}, Landroidx/lifecycle/ViewModelProvider;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    const-class v0, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object p1

    const-string v0, "ViewModelProvider(this, \u2026ppsViewModel::class.java)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    .line 55
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "userID"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->userID:I

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    const-string p2, "inflater"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showEmpty()Landroid/view/View;

    .line 67
    new-instance p1, Lcbfg/rvadapter/RVAdapter;

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "requireContext()"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p3, Ltop/niunaijun/blackboxa/view/apps/AppsAdapter;

    invoke-direct {p3}, Ltop/niunaijun/blackboxa/view/apps/AppsAdapter;-><init>()V

    check-cast p3, Lcbfg/rvadapter/RVHolderFactory;

    invoke-direct {p1, p2, p3}, Lcbfg/rvadapter/RVAdapter;-><init>(Landroid/content/Context;Lcbfg/rvadapter/RVHolderFactory;)V

    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p2

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string p3, "viewBinding.recyclerView"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcbfg/rvadapter/RVAdapter;->bind(Landroidx/recyclerview/widget/RecyclerView;)Lcbfg/rvadapter/RVAdapter;

    move-result-object p1

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    .line 69
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    const-string v0, "mAdapter"

    if-nez p2, :cond_46

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_46
    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 70
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireContext()Landroid/content/Context;

    move-result-object p3

    const/4 v1, 0x4

    invoke-direct {p2, p3, v1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 72
    new-instance p1, Ltop/niunaijun/blackboxa/view/apps/AppsTouchCallBack;

    new-instance p2, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$touchCallBack$1;

    invoke-direct {p2, p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$touchCallBack$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    check-cast p2, Lkotlin/jvm/functions/Function2;

    invoke-direct {p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsTouchCallBack;-><init>(Lkotlin/jvm/functions/Function2;)V

    .line 77
    new-instance p2, Landroidx/recyclerview/widget/ItemTouchHelper;

    check-cast p1, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;

    invoke-direct {p2, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V

    .line 78
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 80
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez p1, :cond_86

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_86
    new-instance p2, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$1;

    invoke-direct {p2, p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    check-cast p2, Lkotlin/jvm/functions/Function3;

    invoke-virtual {p1, p2}, Lcbfg/rvadapter/RVAdapter;->setItemClickListener(Lkotlin/jvm/functions/Function3;)Lcbfg/rvadapter/RVAdapter;

    .line 86
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->interceptTouch()V

    .line 87
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->setOnLongClick()V

    .line 88
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    const-string p2, "viewBinding.root"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onStart()V
    .registers 3

    .line 97
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    .line 98
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    if-nez v0, :cond_c

    const-string v1, "viewModel"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_c
    iget v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->userID:I

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getInstalledApps(I)V

    return-void
.end method

.method public onStop()V
    .registers 4

    .line 240
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    .line 241
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    const-string v1, "viewModel"

    if-nez v0, :cond_c

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_c
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getResultLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    .line 242
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->viewModel:Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    if-nez v0, :cond_1b

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1b
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getLaunchLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 93
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->initData()V

    return-void
.end method

.method public final setUserID(I)V
    .registers 2

    .line 40
    iput p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->userID:I

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.Companion (top.niunaijun.blackboxa.view.apps.AppsFragment$Companion)
.class public final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;
.super Ljava/lang/Object;
.source "AppsFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;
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
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;",
        "",
        "()V",
        "newInstance",
        "Ltop/niunaijun/blackboxa/view/apps/AppsFragment;",
        "userID",
        "",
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

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 314
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final newInstance(I)Ltop/niunaijun/blackboxa/view/apps/AppsFragment;
    .registers 5

    .line 316
    new-instance v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [Lkotlin/Pair;

    .line 317
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "userID"

    invoke-static {v2, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v1}, Landroidx/core/os/BundleKt;->bundleOf([Lkotlin/Pair;)Landroid/os/Bundle;

    move-result-object p1

    .line 318
    invoke-virtual {v0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.AnonymousClass1 (top.niunaijun.blackboxa.view.apps.AppsFragment$initData$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$1;
.super Ljava/lang/Object;
.source "AppsFragment.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->initData()V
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
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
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
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 38
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$1;->onChanged(Ljava/util/List;)V

    return-void
.end method

.method public final onChanged(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/AppInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2d

    .line 204
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lcbfg/rvadapter/RVAdapter;->setItems$default(Lcbfg/rvadapter/RVAdapter;Ljava/util/List;ZZILjava/lang/Object;)Lcbfg/rvadapter/RVAdapter;

    .line 205
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_22

    .line 206
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showEmpty()Landroid/view/View;

    goto :goto_2d

    .line 208
    :cond_22
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showContent()V

    :cond_2d
    :goto_2d
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.AnonymousClass2 (top.niunaijun.blackboxa.view.apps.AppsFragment$initData$2)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;
.super Ljava/lang/Object;
.source "AppsFragment.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->initData()V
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 38
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;->onChanged(Ljava/lang/String;)V

    return-void
.end method

.method public final onChanged(Ljava/lang/String;)V
    .registers 4

    .line 214
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_35

    .line 215
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$hideLoading(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    .line 216
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "requireContext()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "it"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 217
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getUserID()I

    move-result v0

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getInstalledApps(I)V

    .line 218
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$2;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$scanUser(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    :cond_35
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.AnonymousClass3 (top.niunaijun.blackboxa.view.apps.AppsFragment$initData$3)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$3;
.super Ljava/lang/Object;
.source "AppsFragment.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->initData()V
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
        "Ljava/lang/Boolean;",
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0004\u0008\u0005\u0010\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
        "kotlin.jvm.PlatformType",
        "onChanged",
        "(Ljava/lang/Boolean;)V"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$3;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Boolean;)V
    .registers 3

    if-eqz p1, :cond_16

    .line 224
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 225
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$3;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$hideLoading(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    .line 226
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_16

    const p1, 0x7f0f00c2

    .line 227
    invoke-static {p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(I)V

    :cond_16
    return-void
.end method

.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 38
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$3;->onChanged(Ljava/lang/Boolean;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.AnonymousClass4 (top.niunaijun.blackboxa.view.apps.AppsFragment$initData$4)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;
.super Ljava/lang/Object;
.source "AppsFragment.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->initData()V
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
        "Ljava/lang/Boolean;",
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0004\u0008\u0005\u0010\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
        "kotlin.jvm.PlatformType",
        "onChanged",
        "(Ljava/lang/Boolean;)V"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Boolean;)V
    .registers 4

    .line 233
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getMAdapter$li(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Lcbfg/rvadapter/RVAdapter;

    move-result-object p1

    if-eqz p1, :cond_21

    .line 234
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getUserID()I

    move-result v0

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {v1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcbfg/rvadapter/RVAdapter;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->updateApkOrder(ILjava/util/List;)V

    :cond_21
    return-void
.end method

.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 38
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4;->onChanged(Ljava/lang/Boolean;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.AnonymousClass4.AnonymousClass1 (top.niunaijun.blackboxa.view.apps.AppsFragment$initData$4$1)
.class final synthetic Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4$1;
.super Lkotlin/jvm/internal/MutablePropertyReference0Impl;
.source "AppsFragment.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 8

    const-class v2, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    const-string v3, "mAdapter"

    const-string v4, "getMAdapter()Lcbfg/rvadapter/RVAdapter;"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/MutablePropertyReference0Impl;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4$1;->receiver:Ljava/lang/Object;

    check-cast v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    .line 233
    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getMAdapter$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    return-object v0
.end method

.method public set(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$initData$4$1;->receiver:Ljava/lang/Object;

    check-cast v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    .line 233
    check-cast p1, Lcbfg/rvadapter/RVAdapter;

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$setMAdapter$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Lcbfg/rvadapter/RVAdapter;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.ViewOnTouchListenerC02061 (top.niunaijun.blackboxa.view.apps.AppsFragment$interceptTouch$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;
.super Ljava/lang/Object;
.source "AppsFragment.kt"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->interceptTouch()V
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
        "\u0000\u0016\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u00032\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u00010\u00060\u0006H\n\u00a2\u0006\u0002\u0008\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "v",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "e",
        "Landroid/view/MotionEvent;",
        "onTouch"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $point:Landroid/graphics/Point;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroid/graphics/Point;)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    const-string p1, "e"

    .line 107
    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_4c

    const/4 v0, 0x2

    if-eq p1, v0, :cond_11

    goto :goto_6e

    .line 117
    :cond_11
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    if-nez p1, :cond_2f

    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->y:I

    if-nez p1, :cond_2f

    .line 118
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Point;->x:I

    .line 119
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Point;->y:I

    .line 121
    :cond_2f
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    invoke-static {p1, v0, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$isDownAndUp(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroid/graphics/Point;Landroid/view/MotionEvent;)V

    .line 123
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    invoke-static {p1, v0, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$isMove(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 124
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getPopupMenu$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Landroidx/appcompat/widget/PopupMenu;

    move-result-object p1

    if-eqz p1, :cond_6e

    invoke-virtual {p1}, Landroidx/appcompat/widget/PopupMenu;->dismiss()V

    goto :goto_6e

    .line 109
    :cond_4c
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    invoke-static {p1, v0, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$isMove(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_61

    .line 110
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getPopupMenu$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Landroidx/appcompat/widget/PopupMenu;

    move-result-object p1

    if-eqz p1, :cond_61

    invoke-virtual {p1}, Landroidx/appcompat/widget/PopupMenu;->show()V

    .line 112
    :cond_61
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    const/4 p2, 0x0

    check-cast p2, Landroidx/appcompat/widget/PopupMenu;

    invoke-static {p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$setPopupMenu$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroidx/appcompat/widget/PopupMenu;)V

    .line 113
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$interceptTouch$1;->$point:Landroid/graphics/Point;

    invoke-virtual {p1, v1, v1}, Landroid/graphics/Point;->set(II)V

    :cond_6e
    :goto_6e
    return v1
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.C02071 (top.niunaijun.blackboxa.view.apps.AppsFragment$onCreateView$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AppsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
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
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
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
        "data",
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 38
    check-cast p1, Landroid/view/View;

    check-cast p2, Ltop/niunaijun/blackboxa/bean/AppInfo;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$1;->invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/AppInfo;I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/AppInfo;I)V
    .registers 4

    const-string p3, "<anonymous parameter 0>"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "data"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$showLoading(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    .line 82
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    move-result-object p1

    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {p3}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getUserID()I

    move-result p3

    invoke-virtual {p1, p2, p3}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->launchApk(Ljava/lang/String;I)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment.C02081 (top.niunaijun.blackboxa.view.apps.AppsFragment$setOnLongClick$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AppsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->setOnLongClick()V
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
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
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
        "data",
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 38
    check-cast p1, Landroid/view/View;

    check-cast p2, Ltop/niunaijun/blackboxa/bean/AppInfo;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/AppInfo;I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/AppInfo;I)V
    .registers 6

    const-string p3, "view"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "data"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    iget-object p3, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    new-instance v0, Landroidx/appcompat/widget/PopupMenu;

    invoke-virtual {p3}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroidx/appcompat/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/high16 p1, 0x7f0c0000

    .line 169
    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/PopupMenu;->inflate(I)V

    .line 170
    new-instance p1, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;

    invoke-direct {p1, p0, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;-><init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    check-cast p1, Landroidx/appcompat/widget/PopupMenu$OnMenuItemClickListener;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/PopupMenu;->setOnMenuItemClickListener(Landroidx/appcompat/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 194
    invoke-virtual {v0}, Landroidx/appcompat/widget/PopupMenu;->show()V

    .line 195
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 168
    invoke-static {p3, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$setPopupMenu$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Landroidx/appcompat/widget/PopupMenu;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1 (top.niunaijun.blackboxa.view.apps.AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;
.super Ljava/lang/Object;
.source "AppsFragment.kt"

# interfaces
.implements Landroidx/appcompat/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/AppInfo;I)V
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "item",
        "Landroid/view/MenuItem;",
        "kotlin.jvm.PlatformType",
        "onMenuItemClick",
        "top/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $data$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->$data$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 5

    const-string v0, "item"

    .line 171
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    packed-switch p1, :pswitch_data_58

    goto :goto_56

    .line 185
    :pswitch_d
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->$data$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-static {p1, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$stopApk(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    goto :goto_56

    .line 189
    :pswitch_17
    sget-object p1, Ltop/niunaijun/blackboxa/util/ShortcutUtil;->INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;

    iget-object v0, v0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "requireContext()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;

    iget-object v1, v1, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getUserID()I

    move-result v1

    iget-object v2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->$data$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-virtual {p1, v0, v1, v2}, Ltop/niunaijun/blackboxa/util/ShortcutUtil;->createShortcut(Landroid/content/Context;ILtop/niunaijun/blackboxa/bean/AppInfo;)V

    goto :goto_56

    .line 173
    :pswitch_34
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->$data$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/AppInfo;->isXpModule()Z

    move-result p1

    if-eqz p1, :cond_43

    const p1, 0x7f0f00d1

    .line 174
    invoke-static {p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(I)V

    goto :goto_56

    .line 176
    :cond_43
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->$data$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-static {p1, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$unInstallApk(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    goto :goto_56

    .line 181
    :pswitch_4d
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$setOnLongClick$1$$special$$inlined$also$lambda$1;->$data$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-static {p1, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$clearApk(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V

    :goto_56
    const/4 p1, 0x1

    return p1

    :pswitch_data_58
    .packed-switch 0x7f08004a
        :pswitch_4d
        :pswitch_34
        :pswitch_17
        :pswitch_d
    .end packed-switch
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment$$special$$inlined$inflate$1 (top.niunaijun.blackboxa.view.apps.AppsFragment$$special$$inlined$inflate$1)
.class public final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$$special$$inlined$inflate$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ViewBindingEx.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nViewBindingEx.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt$inflate$2\n+ 2 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt\n*L\n1#1,42:1\n31#2,2:43\n*E\n*S KotlinDebug\n*F\n+ 1 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt$inflate$2\n*L\n22#1,2:43\n*E\n"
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
        "top/niunaijun/blackboxa/util/ViewBindingExKt$inflate$2"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $this_inflate:Landroidx/fragment/app/Fragment;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/Fragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$$special$$inlined$inflate$1;->$this_inflate:Landroidx/fragment/app/Fragment;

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
            "Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$$special$$inlined$inflate$1;->$this_inflate:Landroidx/fragment/app/Fragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "layoutInflater"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    const-class v1, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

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

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/FragmentAppsBinding;

    check-cast v0, Landroidx/viewbinding/ViewBinding;

    return-object v0

    :cond_30
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.FragmentAppsBinding"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$$special$$inlined$inflate$1;->invoke()Landroidx/viewbinding/ViewBinding;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment$clearApk$$inlined$show$lambda$1 (top.niunaijun.blackboxa.view.apps.AppsFragment$clearApk$$inlined$show$lambda$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AppsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->clearApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V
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
        "top/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 38
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 282
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$showLoading(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    .line 283
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$clearApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getUserID()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->clearApkData(Ljava/lang/String;I)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment$onCreateView$touchCallBack$1 (top.niunaijun.blackboxa.view.apps.AppsFragment$onCreateView$touchCallBack$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$touchCallBack$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AppsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/Integer;",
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "from",
        "",
        "to",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$touchCallBack$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 38
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$touchCallBack$1;->invoke(II)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(II)V
    .registers 4

    .line 73
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$touchCallBack$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {v0, p1, p2}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$onItemMove(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;II)V

    .line 74
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$onCreateView$touchCallBack$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->getUpdateSortLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment$stopApk$$inlined$show$lambda$1 (top.niunaijun.blackboxa.view.apps.AppsFragment$stopApk$$inlined$show$lambda$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AppsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->stopApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V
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
        "top/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 38
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 5

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getUserID()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->stopPackage(Ljava/lang/String;I)V

    .line 267
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$stopApk$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f0f0067

    invoke-virtual {p1, v1, v0}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "getString(R.string.is_stop,info.name)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(Ljava/lang/String;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.apps.AppsFragment$unInstallApk$$inlined$show$lambda$1 (top.niunaijun.blackboxa.view.apps.AppsFragment$unInstallApk$$inlined$show$lambda$1)
.class final Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AppsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->unInstallApk(Ltop/niunaijun/blackboxa/bean/AppInfo;)V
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
        "top/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;Ltop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 3

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 38
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 250
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$showLoading(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)V

    .line 251
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/apps/AppsFragment;)Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/apps/AppsFragment$unInstallApk$$inlined$show$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/apps/AppsFragment;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/apps/AppsFragment;->getUserID()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;->unInstall(Ljava/lang/String;I)V

    return-void
.end method
