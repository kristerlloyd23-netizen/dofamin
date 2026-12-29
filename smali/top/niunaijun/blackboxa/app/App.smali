###### Class top.niunaijun.blackboxa.app.App (top.niunaijun.blackboxa.app.App)
.class public final Ltop/niunaijun/blackboxa/app/App;
.super Landroid/app/Application;
.source "App.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/app/App$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u00082\u00020\u0001:\u0001\u0008B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0008\u0010\u0007\u001a\u00020\u0004H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/app/App;",
        "Landroid/app/Application;",
        "()V",
        "attachBaseContext",
        "",
        "base",
        "Landroid/content/Context;",
        "onCreate",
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
.field public static final Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

.field private static volatile mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ltop/niunaijun/blackboxa/app/App$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ltop/niunaijun/blackboxa/app/App$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static final synthetic access$getMContext$cp()Landroid/content/Context;
    .registers 1

    .line 13
    sget-object v0, Ltop/niunaijun/blackboxa/app/App;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public static final synthetic access$setMContext$cp(Landroid/content/Context;)V
    .registers 1

    .line 13
    sput-object p0, Ltop/niunaijun/blackboxa/app/App;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static final getContext()Landroid/content/Context;
    .registers 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/app/App$Companion;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 3

    .line 28
    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    invoke-static {}, Lcom/dofamine/oxide/WebViewBootstrap;->early()V

    .line 29
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sput-object p1, Ltop/niunaijun/blackboxa/app/App;->mContext:Landroid/content/Context;

    .line 30
    sget-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager;

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackboxa/app/AppManager;->doAttachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onCreate()V
    .registers 4

    .line 35
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 36
    sget-object v0, Ltop/niunaijun/blackboxa/app/AppManager;->INSTANCE:Ltop/niunaijun/blackboxa/app/AppManager;

    sget-object v1, Ltop/niunaijun/blackboxa/app/App;->mContext:Landroid/content/Context;

    if-nez v1, :cond_e

    const-string v2, "mContext"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_e
    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/app/AppManager;->doOnCreate(Landroid/content/Context;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.app.App.Companion (top.niunaijun.blackboxa.app.App$Companion)
.class public final Ltop/niunaijun/blackboxa/app/App$Companion;
.super Ljava/lang/Object;
.source "App.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/app/App;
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
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0005\u001a\u00020\u0004H\u0007R\u0012\u0010\u0003\u001a\u00020\u00048\u0002@\u0002X\u0083.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0006"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/app/App$Companion;",
        "",
        "()V",
        "mContext",
        "Landroid/content/Context;",
        "getContext",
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

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 15
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/app/App$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .registers 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 23
    invoke-static {}, Ltop/niunaijun/blackboxa/app/App;->access$getMContext$cp()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_b

    const-string v1, "mContext"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_b
    return-object v0
.end method
