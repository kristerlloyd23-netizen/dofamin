###### Class top.niunaijun.blackboxa.view.list.ListActivity (top.niunaijun.blackboxa.view.list.ListActivity)
.class public final Ltop/niunaijun/blackboxa/view/list/ListActivity;
.super Ltop/niunaijun/blackboxa/view/base/BaseActivity;
.source "ListActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nListActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ListActivity.kt\ntop/niunaijun/blackboxa/view/list/ListActivity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt\n*L\n1#1,168:1\n764#2:169\n855#2,2:170\n17#3,3:172\n*E\n*S KotlinDebug\n*F\n+ 1 ListActivity.kt\ntop/niunaijun/blackboxa/view/list/ListActivity\n*L\n106#1:169\n106#1,2:170\n25#1,3:172\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \'2\u00020\u0001:\u0001\'B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\nH\u0002J\u0010\u0010\u0017\u001a\u00020\u00152\u0006\u0010\u0018\u001a\u00020\nH\u0002J\u0008\u0010\u0019\u001a\u00020\u0015H\u0002J\u0008\u0010\u001a\u001a\u00020\u0015H\u0002J\u0008\u0010\u001b\u001a\u00020\u0015H\u0016J\u0012\u0010\u001c\u001a\u00020\u00152\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0014J\u0012\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0010\u0010#\u001a\u00020 2\u0006\u0010$\u001a\u00020%H\u0016J\u0008\u0010&\u001a\u00020\u0015H\u0014R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0007X\u0082.\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0008\u001a\u0010\u0012\u000c\u0012\n \u000b*\u0004\u0018\u00010\n0\n0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u000c\u001a\u00020\r8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0010\u0010\u0011\u001a\u0004\u0008\u000e\u0010\u000fR\u000e\u0010\u0012\u001a\u00020\u0013X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006("
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/list/ListActivity;",
        "Ltop/niunaijun/blackboxa/view/base/BaseActivity;",
        "()V",
        "appList",
        "",
        "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
        "mAdapter",
        "Lcbfg/rvadapter/RVAdapter;",
        "openDocumentedResult",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "",
        "kotlin.jvm.PlatformType",
        "viewBinding",
        "Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;",
        "getViewBinding",
        "()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;",
        "viewBinding$delegate",
        "Lkotlin/Lazy;",
        "viewModel",
        "Ltop/niunaijun/blackboxa/view/list/ListViewModel;",
        "filterApp",
        "",
        "newText",
        "finishWithResult",
        "source",
        "initSearchView",
        "initViewModel",
        "onBackPressed",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateOptionsMenu",
        "",
        "menu",
        "Landroid/view/Menu;",
        "onOptionsItemSelected",
        "item",
        "Landroid/view/MenuItem;",
        "onStop",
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
.field public static final Companion:Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;


# instance fields
.field private appList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
            ">;"
        }
    .end annotation
.end field

.field private mAdapter:Lcbfg/rvadapter/RVAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcbfg/rvadapter/RVAdapter<",
            "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
            ">;"
        }
    .end annotation
.end field

.field private final openDocumentedResult:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final viewBinding$delegate:Lkotlin/Lazy;

.field private viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->Companion:Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 23
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;-><init>()V

    .line 172
    new-instance v0, Ltop/niunaijun/blackboxa/view/list/ListActivity$$special$$inlined$inflate$1;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity$$special$$inlined$inflate$1;-><init>(Landroid/app/Activity;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    .line 174
    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewBinding$delegate:Lkotlin/Lazy;

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->appList:Ljava/util/List;

    .line 112
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$GetContent;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$GetContent;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    new-instance v1, Ltop/niunaijun/blackboxa/view/list/ListActivity$openDocumentedResult$1;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity$openDocumentedResult$1;-><init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V

    check-cast v1, Landroidx/activity/result/ActivityResultCallback;

    invoke-virtual {p0, v0, v1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string v1, "registerForActivityResul\u2026String())\n        }\n    }"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->openDocumentedResult:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method public static final synthetic access$filterApp(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ljava/lang/String;)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->filterApp(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$finishWithResult(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ljava/lang/String;)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->finishWithResult(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$getAppList$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ljava/util/List;
    .registers 1

    .line 23
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->appList:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;
    .registers 1

    .line 23
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getViewModel$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ltop/niunaijun/blackboxa/view/list/ListViewModel;
    .registers 2

    .line 23
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    if-nez p0, :cond_9

    const-string v0, "viewModel"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$setAppList$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ljava/util/List;)V
    .registers 2

    .line 23
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->appList:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setViewModel$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ltop/niunaijun/blackboxa/view/list/ListViewModel;)V
    .registers 2

    .line 23
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    return-void
.end method

.method private final filterApp(Ljava/lang/String;)V
    .registers 12

    .line 106
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->appList:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 169
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 170
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;

    .line 107
    invoke-virtual {v3}, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;->getName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    invoke-virtual {v3}, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;->getPackageName()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    or-int/2addr v3, v4

    if-eqz v3, :cond_f

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 171
    :cond_3b
    move-object v5, v1

    check-cast v5, Ljava/util/List;

    .line 109
    iget-object v4, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    if-nez v4, :cond_47

    const-string p1, "mAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_47
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lcbfg/rvadapter/RVAdapter;->setItems$default(Lcbfg/rvadapter/RVAdapter;Ljava/util/List;ZZILjava/lang/Object;)Lcbfg/rvadapter/RVAdapter;

    return-void
.end method

.method private final finishWithResult(Ljava/lang/String;)V
    .registers 4

    .line 119
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "source"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 120
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p0, v0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->setResult(ILandroid/content/Intent;)V

    const-string p1, "input_method"

    .line 121
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_31

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 122
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 123
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 125
    :cond_2d
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->finish()V

    return-void

    .line 121
    :cond_31
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewBinding$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    return-object v0
.end method

.method private final initSearchView()V
    .registers 3

    .line 51
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->searchView:Lcom/ferfalk/simplesearchview/SimpleSearchView;

    new-instance v1, Ltop/niunaijun/blackboxa/view/list/ListActivity$initSearchView$1;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity$initSearchView$1;-><init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V

    check-cast v1, Lcom/ferfalk/simplesearchview/SimpleSearchView$OnQueryTextListener;

    invoke-virtual {v0, v1}, Lcom/ferfalk/simplesearchview/SimpleSearchView;->setOnQueryTextListener(Lcom/ferfalk/simplesearchview/SimpleSearchView$OnQueryTextListener;)V

    return-void
.end method

.method private final initViewModel()V
    .registers 5

    .line 69
    new-instance v0, Landroidx/lifecycle/ViewModelProvider;

    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/ViewModelStoreOwner;

    sget-object v2, Ltop/niunaijun/blackboxa/util/InjectionUtil;->INSTANCE:Ltop/niunaijun/blackboxa/util/InjectionUtil;

    invoke-virtual {v2}, Ltop/niunaijun/blackboxa/util/InjectionUtil;->getListFactory()Ltop/niunaijun/blackboxa/view/list/ListFactory;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-direct {v0, v1, v2}, Landroidx/lifecycle/ViewModelProvider;-><init>(Landroidx/lifecycle/ViewModelStoreOwner;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    const-class v1, Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v0

    const-string v1, "ViewModelProvider(this, \u2026istViewModel::class.java)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    .line 70
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "onlyShowXp"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 71
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "userID"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "viewModel"

    if-eqz v0, :cond_51

    .line 74
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    if-nez v0, :cond_3f

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_3f
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->getInstalledModules()V

    .line 75
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;->toolbar:Lcom/google/android/material/appbar/MaterialToolbar;

    const v1, 0x7f0f0066

    invoke-virtual {v0, v1}, Lcom/google/android/material/appbar/MaterialToolbar;->setTitle(I)V

    goto :goto_69

    .line 77
    :cond_51
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    if-nez v0, :cond_58

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_58
    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->getInstallAppList(I)V

    .line 78
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;->toolbar:Lcom/google/android/material/appbar/MaterialToolbar;

    const v1, 0x7f0f0065

    invoke-virtual {v0, v1}, Lcom/google/android/material/appbar/MaterialToolbar;->setTitle(I)V

    .line 81
    :goto_69
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    if-nez v0, :cond_70

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_70
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->getLoadingLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/LifecycleOwner;

    new-instance v3, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$1;

    invoke-direct {v3, p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$1;-><init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V

    check-cast v3, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v1, v3}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    .line 90
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    if-nez v0, :cond_88

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_88
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v2, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;

    invoke-direct {v2, p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;-><init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V

    check-cast v2, Landroidx/lifecycle/Observer;

    invoke-virtual {v0, v1, v2}, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 5

    .line 130
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->searchView:Lcom/ferfalk/simplesearchview/SimpleSearchView;

    invoke-virtual {v0}, Lcom/ferfalk/simplesearchview/SimpleSearchView;->isSearchOpen()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 131
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->searchView:Lcom/ferfalk/simplesearchview/SimpleSearchView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/ferfalk/simplesearchview/SimpleSearchView;->closeSearch$default(Lcom/ferfalk/simplesearchview/SimpleSearchView;ZILjava/lang/Object;)Lkotlin/Unit;

    goto :goto_1c

    .line 133
    :cond_19
    invoke-super {p0}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->onBackPressed()V

    :goto_1c
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 34
    invoke-super {p0, p1}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->setContentView(Landroid/view/View;)V

    .line 37
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;->toolbar:Lcom/google/android/material/appbar/MaterialToolbar;

    const-string v0, "viewBinding.toolbarLayout.toolbar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, p1

    check-cast v2, Landroidx/appcompat/widget/Toolbar;

    const v3, 0x7f0f0065

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->initToolbar$default(Ltop/niunaijun/blackboxa/view/base/BaseActivity;Landroidx/appcompat/widget/Toolbar;IZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 39
    new-instance p1, Lcbfg/rvadapter/RVAdapter;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    new-instance v1, Ltop/niunaijun/blackboxa/view/list/ListAdapter;

    invoke-direct {v1}, Ltop/niunaijun/blackboxa/view/list/ListAdapter;-><init>()V

    check-cast v1, Lcbfg/rvadapter/RVHolderFactory;

    invoke-direct {p1, v0, v1}, Lcbfg/rvadapter/RVAdapter;-><init>(Landroid/content/Context;Lcbfg/rvadapter/RVHolderFactory;)V

    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object v1

    iget-object v1, v1, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v2, "viewBinding.recyclerView"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcbfg/rvadapter/RVAdapter;->bind(Landroidx/recyclerview/widget/RecyclerView;)Lcbfg/rvadapter/RVAdapter;

    move-result-object p1

    new-instance v1, Ltop/niunaijun/blackboxa/view/list/ListActivity$onCreate$1;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity$onCreate$1;-><init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V

    check-cast v1, Lkotlin/jvm/functions/Function3;

    invoke-virtual {p1, v1}, Lcbfg/rvadapter/RVAdapter;->setItemClickListener(Lkotlin/jvm/functions/Function3;)Lcbfg/rvadapter/RVAdapter;

    move-result-object p1

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->mAdapter:Lcbfg/rvadapter/RVAdapter;

    .line 43
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 46
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->initSearchView()V

    .line 47
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->initViewModel()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 4

    .line 145
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0c0001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 146
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v0, 0x7f0800f2

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    .line 147
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->getViewBinding()Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->searchView:Lcom/ferfalk/simplesearchview/SimpleSearchView;

    const-string v1, "item"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/ferfalk/simplesearchview/SimpleSearchView;->setMenuItem(Landroid/view/MenuItem;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x7f0800f0

    if-ne p1, v0, :cond_15

    .line 139
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->openDocumentedResult:Landroidx/activity/result/ActivityResultLauncher;

    const-string v0, "application/vnd.android.package-archive"

    invoke-virtual {p1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :cond_15
    const/4 p1, 0x1

    return p1
.end method

.method protected onStop()V
    .registers 5

    .line 153
    invoke-super {p0}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->onStop()V

    .line 154
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    const-string v1, "viewModel"

    if-nez v0, :cond_c

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_c
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->getLoadingLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    .line 155
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    if-nez v0, :cond_1f

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1f
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->getLoadingLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    move-object v2, p0

    check-cast v2, Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    .line 156
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    if-nez v0, :cond_30

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_30
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    .line 157
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity;->viewModel:Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    if-nez v0, :cond_3f

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_3f
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->getAppsLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.list.ListActivity.Companion (top.niunaijun.blackboxa.view.list.ListActivity$Companion)
.class public final Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;
.super Ljava/lang/Object;
.source "ListActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/view/list/ListActivity;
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
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;",
        "",
        "()V",
        "start",
        "",
        "context",
        "Landroid/content/Context;",
        "onlyShowXp",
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

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 161
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final start(Landroid/content/Context;Z)V
    .registers 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "onlyShowXp"

    .line 164
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 165
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.list.ListActivity.AnonymousClass1 (top.niunaijun.blackboxa.view.list.ListActivity$initSearchView$1)
.class public final Ltop/niunaijun/blackboxa/view/list/ListActivity$initSearchView$1;
.super Ljava/lang/Object;
.source "ListActivity.kt"

# interfaces
.implements Lcom/ferfalk/simplesearchview/SimpleSearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/list/ListActivity;->initSearchView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0003H\u0016J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\u0005H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "top/niunaijun/blackboxa/view/list/ListActivity$initSearchView$1",
        "Lcom/ferfalk/simplesearchview/SimpleSearchView$OnQueryTextListener;",
        "onQueryTextChange",
        "",
        "newText",
        "",
        "onQueryTextCleared",
        "onQueryTextSubmit",
        "query",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 51
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initSearchView$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "newText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initSearchView$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$filterApp(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onQueryTextCleared()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class top.niunaijun.blackboxa.view.list.ListActivity.C02221 (top.niunaijun.blackboxa.view.list.ListActivity$initViewModel$1)
.class final Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$1;
.super Ljava/lang/Object;
.source "ListActivity.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/list/ListActivity;->initViewModel()V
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Boolean;)V
    .registers 3

    const-string v0, "it"

    .line 82
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_17

    .line 83
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showLoading()Landroid/view/View;

    goto :goto_22

    .line 85
    :cond_17
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showContent()V

    :goto_22
    return-void
.end method

.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 23
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$1;->onChanged(Ljava/lang/Boolean;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.list.ListActivity.AnonymousClass2 (top.niunaijun.blackboxa.view.list.ListActivity$initViewModel$2)
.class final Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;
.super Ljava/lang/Object;
.source "ListActivity.kt"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/list/ListActivity;->initViewModel()V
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
        "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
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
        "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onChanged(Ljava/lang/Object;)V
    .registers 2

    .line 23
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;->onChanged(Ljava/util/List;)V

    return-void
.end method

.method public final onChanged(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_47

    .line 92
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$setAppList$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ljava/util/List;)V

    .line 93
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->searchView:Lcom/ferfalk/simplesearchview/SimpleSearchView;

    const-string v1, ""

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/ferfalk/simplesearchview/SimpleSearchView;->setQuery(Ljava/lang/CharSequence;Z)V

    .line 94
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {v0, v1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$filterApp(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ljava/lang/String;)V

    .line 95
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_3c

    .line 96
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showContent()V

    .line 97
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$getViewModel$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->previewInstalledList()V

    goto :goto_47

    .line 99
    :cond_3c
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$initViewModel$2;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$getViewBinding$p(Ltop/niunaijun/blackboxa/view/list/ListActivity;)Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showEmpty()Landroid/view/View;

    :cond_47
    :goto_47
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.list.ListActivity.C02231 (top.niunaijun.blackboxa.view.list.ListActivity$onCreate$1)
.class final Ltop/niunaijun/blackboxa/view/list/ListActivity$onCreate$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ListActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/list/ListActivity;->onCreate(Landroid/os/Bundle;)V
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
        "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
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
        "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$onCreate$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 23
    check-cast p1, Landroid/view/View;

    check-cast p2, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/list/ListActivity$onCreate$1;->invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/InstalledAppBean;I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Landroid/view/View;Ltop/niunaijun/blackboxa/bean/InstalledAppBean;I)V
    .registers 4

    const-string p3, "<anonymous parameter 0>"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "item"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$onCreate$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$finishWithResult(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ljava/lang/String;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.list.ListActivity$$special$$inlined$inflate$1 (top.niunaijun.blackboxa.view.list.ListActivity$$special$$inlined$inflate$1)
.class public final Ltop/niunaijun/blackboxa/view/list/ListActivity$$special$$inlined$inflate$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ViewBindingEx.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/list/ListActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;",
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

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$$special$$inlined$inflate$1;->$this_inflate:Landroid/app/Activity;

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
            "Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$$special$$inlined$inflate$1;->$this_inflate:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "layoutInflater"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    const-class v1, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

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

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/ActivityListBinding;

    check-cast v0, Landroidx/viewbinding/ViewBinding;

    return-object v0

    :cond_30
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.ActivityListBinding"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/list/ListActivity$$special$$inlined$inflate$1;->invoke()Landroidx/viewbinding/ViewBinding;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.list.ListActivity$openDocumentedResult$1 (top.niunaijun.blackboxa.view.list.ListActivity$openDocumentedResult$1)
.class final Ltop/niunaijun/blackboxa/view/list/ListActivity$openDocumentedResult$1;
.super Ljava/lang/Object;
.source "ListActivity.kt"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/list/ListActivity;-><init>()V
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
        "Landroid/net/Uri;",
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
        "Landroid/net/Uri;",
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
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/list/ListActivity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$openDocumentedResult$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityResult(Landroid/net/Uri;)V
    .registers 4

    if-eqz p1, :cond_10

    .line 114
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListActivity$openDocumentedResult$1;->this$0:Ltop/niunaijun/blackboxa/view/list/ListActivity;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "it.toString()"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity;->access$finishWithResult(Ltop/niunaijun/blackboxa/view/list/ListActivity;Ljava/lang/String;)V

    :cond_10
    return-void
.end method

.method public bridge synthetic onActivityResult(Ljava/lang/Object;)V
    .registers 2

    .line 23
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/list/ListActivity$openDocumentedResult$1;->onActivityResult(Landroid/net/Uri;)V

    return-void
.end method
