###### Class top.niunaijun.blackboxa.view.main.WelcomeActivity (top.niunaijun.blackboxa.view.main.WelcomeActivity)
.class public final Ltop/niunaijun/blackboxa/view/main/WelcomeActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "WelcomeActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0002J\u0012\u0010\u0005\u001a\u00020\u00042\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0014J\u0012\u0010\u0008\u001a\u00020\u00042\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u0014J\u0008\u0010\u000b\u001a\u00020\u0004H\u0002\u00a8\u0006\u000c"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/main/WelcomeActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "jump",
        "",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onNewIntent",
        "intent",
        "Landroid/content/Intent;",
        "previewInstalledAppList",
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

    .line 10
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private final jump()V
    .registers 3

    .line 24
    sget-object v0, Ltop/niunaijun/blackboxa/view/main/MainActivity;->Companion:Ltop/niunaijun/blackboxa/view/main/MainActivity$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/view/main/MainActivity$Companion;->start(Landroid/content/Context;)V

    .line 25
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/main/WelcomeActivity;->finish()V

    return-void
.end method

.method private final previewInstalledAppList()V
    .registers 4

    .line 29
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

    const-string v1, "ViewModelProvider(this,I\u2026istViewModel::class.java)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ltop/niunaijun/blackboxa/view/list/ListViewModel;

    .line 30
    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/list/ListViewModel;->previewInstalledList()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 18
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 19
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/WelcomeActivity;->previewInstalledAppList()V

    .line 20
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/WelcomeActivity;->jump()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 2

    .line 13
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 14
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/WelcomeActivity;->jump()V

    return-void
.end method
