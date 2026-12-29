###### Class top.niunaijun.blackboxa.view.base.BaseActivity (top.niunaijun.blackboxa.view.base.BaseActivity)
.class public Ltop/niunaijun/blackboxa/view/base/BaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "BaseActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0004J4\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00042\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0010\u0008\u0002\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\rH\u0004\u00a8\u0006\u000e"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/base/BaseActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "currentUserID",
        "",
        "initToolbar",
        "",
        "toolbar",
        "Landroidx/appcompat/widget/Toolbar;",
        "title",
        "showBack",
        "",
        "onBack",
        "Lkotlin/Function0;",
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
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method public static synthetic initToolbar$default(Ltop/niunaijun/blackboxa/view/base/BaseActivity;Landroidx/appcompat/widget/Toolbar;IZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .registers 7

    if-nez p6, :cond_12

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_7

    const/4 p3, 0x0

    :cond_7
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_e

    const/4 p4, 0x0

    .line 14
    check-cast p4, Lkotlin/jvm/functions/Function0;

    :cond_e
    invoke-virtual {p0, p1, p2, p3, p4}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->initToolbar(Landroidx/appcompat/widget/Toolbar;IZLkotlin/jvm/functions/Function0;)V

    return-void

    .line 0
    :cond_12
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: initToolbar"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method protected final currentUserID()I
    .registers 4

    .line 31
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "userID"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method protected final initToolbar(Landroidx/appcompat/widget/Toolbar;IZLkotlin/jvm/functions/Function0;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/appcompat/widget/Toolbar;",
            "IZ",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "toolbar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 16
    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/Toolbar;->setTitle(I)V

    if-eqz p3, :cond_21

    .line 18
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p2

    if-eqz p2, :cond_21

    const/4 p3, 0x1

    .line 19
    invoke-virtual {p2, p3}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 20
    new-instance p2, Ltop/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$$inlined$let$lambda$1;

    invoke-direct {p2, p0, p1, p4}, Ltop/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$$inlined$let$lambda$1;-><init>(Ltop/niunaijun/blackboxa/view/base/BaseActivity;Landroidx/appcompat/widget/Toolbar;Lkotlin/jvm/functions/Function0;)V

    check-cast p2, Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_21
    return-void
.end method

###### Class top.niunaijun.blackboxa.view.base.BaseActivity$initToolbar$$inlined$let$lambda$1 (top.niunaijun.blackboxa.view.base.BaseActivity$initToolbar$$inlined$let$lambda$1)
.class final Ltop/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$$inlined$let$lambda$1;
.super Ljava/lang/Object;
.source "BaseActivity.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/base/BaseActivity;->initToolbar(Landroidx/appcompat/widget/Toolbar;IZLkotlin/jvm/functions/Function0;)V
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "onClick",
        "top/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $onBack$inlined:Lkotlin/jvm/functions/Function0;

.field final synthetic $toolbar$inlined:Landroidx/appcompat/widget/Toolbar;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/base/BaseActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/base/BaseActivity;Landroidx/appcompat/widget/Toolbar;Lkotlin/jvm/functions/Function0;)V
    .registers 4

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$$inlined$let$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/base/BaseActivity;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$$inlined$let$lambda$1;->$toolbar$inlined:Landroidx/appcompat/widget/Toolbar;

    iput-object p3, p0, Ltop/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$$inlined$let$lambda$1;->$onBack$inlined:Lkotlin/jvm/functions/Function0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    .line 21
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$$inlined$let$lambda$1;->$onBack$inlined:Lkotlin/jvm/functions/Function0;

    if-eqz p1, :cond_7

    .line 22
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 24
    :cond_7
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/base/BaseActivity$initToolbar$$inlined$let$lambda$1;->this$0:Ltop/niunaijun/blackboxa/view/base/BaseActivity;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/base/BaseActivity;->finish()V

    return-void
.end method
