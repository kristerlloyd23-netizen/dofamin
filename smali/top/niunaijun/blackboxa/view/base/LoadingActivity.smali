###### Class top.niunaijun.blackboxa.view.base.LoadingActivity (top.niunaijun.blackboxa.view.base.LoadingActivity)
.class public abstract Ltop/niunaijun/blackboxa/view/base/LoadingActivity;
.super Ltop/niunaijun/blackboxa/view/base/BaseActivity;
.source "LoadingActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008&\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0005\u001a\u00020\u0006J\u0006\u0010\u0007\u001a\u00020\u0006R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/base/LoadingActivity;",
        "Ltop/niunaijun/blackboxa/view/base/BaseActivity;",
        "()V",
        "loadingView",
        "Lcom/roger/catloadinglibrary/CatLoadingView;",
        "hideLoading",
        "",
        "showLoading",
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
.field private loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;-><init>()V

    return-void
.end method

.method public static final synthetic access$getLoadingView$p(Ltop/niunaijun/blackboxa/view/base/LoadingActivity;)Lcom/roger/catloadinglibrary/CatLoadingView;
    .registers 2

    .line 13
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    if-nez p0, :cond_9

    const-string v0, "loadingView"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$setLoadingView$p(Ltop/niunaijun/blackboxa/view/base/LoadingActivity;Lcom/roger/catloadinglibrary/CatLoadingView;)V
    .registers 2

    .line 13
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    return-void
.end method


# virtual methods
.method public final hideLoading()V
    .registers 3

    .line 39
    move-object v0, p0

    check-cast v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    iget-object v0, v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    if-eqz v0, :cond_13

    .line 40
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    if-nez v0, :cond_10

    const-string v1, "loadingView"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_10
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/CatLoadingView;->dismiss()V

    :cond_13
    return-void
.end method

.method public final showLoading()V
    .registers 5

    .line 19
    move-object v0, p0

    check-cast v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    iget-object v0, v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    if-nez v0, :cond_e

    .line 20
    new-instance v0, Lcom/roger/catloadinglibrary/CatLoadingView;

    invoke-direct {v0}, Lcom/roger/catloadinglibrary/CatLoadingView;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    .line 23
    :cond_e
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    const-string v1, "loadingView"

    if-nez v0, :cond_17

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_17
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/CatLoadingView;->isAdded()Z

    move-result v0

    if-nez v0, :cond_60

    .line 24
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    if-nez v0, :cond_24

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_24
    const v2, 0x7f0500c1

    invoke-virtual {v0, v2}, Lcom/roger/catloadinglibrary/CatLoadingView;->setBackgroundColor(I)V

    .line 25
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    if-nez v0, :cond_31

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_31
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Lcom/roger/catloadinglibrary/CatLoadingView;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 26
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->executePendingTransactions()Z

    .line 27
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    if-nez v0, :cond_48

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_48
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/roger/catloadinglibrary/CatLoadingView;->setClickCancelAble(Z)V

    .line 28
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->loadingView:Lcom/roger/catloadinglibrary/CatLoadingView;

    if-nez v0, :cond_53

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_53
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/CatLoadingView;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_60

    sget-object v1, Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$2;->INSTANCE:Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$2;

    check-cast v1, Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    :cond_60
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.base.LoadingActivity.AnonymousClass1 (top.niunaijun.blackboxa.view.base.LoadingActivity$hideLoading$1)
.class final synthetic Ltop/niunaijun/blackboxa/view/base/LoadingActivity$hideLoading$1;
.super Lkotlin/jvm/internal/MutablePropertyReference0Impl;
.source "LoadingActivity.kt"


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
.method constructor <init>(Ltop/niunaijun/blackboxa/view/base/LoadingActivity;)V
    .registers 8

    const-class v2, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    const-string v3, "loadingView"

    const-string v4, "getLoadingView()Lcom/roger/catloadinglibrary/CatLoadingView;"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/MutablePropertyReference0Impl;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity$hideLoading$1;->receiver:Ljava/lang/Object;

    check-cast v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    .line 39
    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->access$getLoadingView$p(Ltop/niunaijun/blackboxa/view/base/LoadingActivity;)Lcom/roger/catloadinglibrary/CatLoadingView;

    move-result-object v0

    return-object v0
.end method

.method public set(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity$hideLoading$1;->receiver:Ljava/lang/Object;

    check-cast v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    .line 39
    check-cast p1, Lcom/roger/catloadinglibrary/CatLoadingView;

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->access$setLoadingView$p(Ltop/niunaijun/blackboxa/view/base/LoadingActivity;Lcom/roger/catloadinglibrary/CatLoadingView;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.base.LoadingActivity.C02141 (top.niunaijun.blackboxa.view.base.LoadingActivity$showLoading$1)
.class final synthetic Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$1;
.super Lkotlin/jvm/internal/MutablePropertyReference0Impl;
.source "LoadingActivity.kt"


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
.method constructor <init>(Ltop/niunaijun/blackboxa/view/base/LoadingActivity;)V
    .registers 8

    const-class v2, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    const-string v3, "loadingView"

    const-string v4, "getLoadingView()Lcom/roger/catloadinglibrary/CatLoadingView;"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/MutablePropertyReference0Impl;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$1;->receiver:Ljava/lang/Object;

    check-cast v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    .line 19
    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->access$getLoadingView$p(Ltop/niunaijun/blackboxa/view/base/LoadingActivity;)Lcom/roger/catloadinglibrary/CatLoadingView;

    move-result-object v0

    return-object v0
.end method

.method public set(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$1;->receiver:Ljava/lang/Object;

    check-cast v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;

    .line 19
    check-cast p1, Lcom/roger/catloadinglibrary/CatLoadingView;

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->access$setLoadingView$p(Ltop/niunaijun/blackboxa/view/base/LoadingActivity;Lcom/roger/catloadinglibrary/CatLoadingView;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.base.LoadingActivity.AnonymousClass2 (top.niunaijun.blackboxa.view.base.LoadingActivity$showLoading$2)
.class final Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$2;
.super Ljava/lang/Object;
.source "LoadingActivity.kt"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/base/LoadingActivity;->showLoading()V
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
        "\u0000\u001c\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u000e\u0010\u0007\u001a\n \u0004*\u0004\u0018\u00010\u00080\u0008H\n\u00a2\u0006\u0002\u0008\t"
    }
    d2 = {
        "<anonymous>",
        "",
        "<anonymous parameter 0>",
        "Landroid/content/DialogInterface;",
        "kotlin.jvm.PlatformType",
        "keyCode",
        "",
        "<anonymous parameter 2>",
        "Landroid/view/KeyEvent;",
        "onKey"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$2;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$2;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$2;->INSTANCE:Ltop/niunaijun/blackboxa/view/base/LoadingActivity$showLoading$2;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x4

    if-eq p2, p1, :cond_a

    const/16 p1, 0x6f

    if-ne p2, p1, :cond_8

    goto :goto_a

    :cond_8
    const/4 p1, 0x0

    return p1

    :cond_a
    :goto_a
    const/4 p1, 0x1

    return p1
.end method
