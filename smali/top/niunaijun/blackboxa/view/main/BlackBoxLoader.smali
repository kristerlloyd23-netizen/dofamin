###### Class top.niunaijun.blackboxa.view.main.BlackBoxLoader (top.niunaijun.blackboxa.view.main.BlackBoxLoader)
.class public final Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;
.super Ljava/lang/Object;
.source "BlackBoxLoader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0014\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u0000 *2\u00020\u0001:\u0001*B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0018\u001a\u00020\u0019J\u000e\u0010\u001a\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\u001cJ\u0006\u0010\u001d\u001a\u00020\u0004J\u000e\u0010\u001e\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\u001cJ\u0006\u0010\u001f\u001a\u00020 J\u0006\u0010!\u001a\u00020\u0004J\u0006\u0010\"\u001a\u00020\u0004J\u000e\u0010#\u001a\u00020\u00192\u0006\u0010$\u001a\u00020\u0004J\u000e\u0010%\u001a\u00020\u00192\u0006\u0010!\u001a\u00020\u0004J\u000e\u0010&\u001a\u00020\u00192\u0006\u0010\"\u001a\u00020\u0004J\u000e\u0010\'\u001a\u00020\u00192\u0006\u0010(\u001a\u00020\u0004J\u0006\u0010)\u001a\u00020\u0004R+\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR+\u0010\u000c\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u000f\u0010\u000b\u001a\u0004\u0008\r\u0010\u0007\"\u0004\u0008\u000e\u0010\tR+\u0010\u0010\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0013\u0010\u000b\u001a\u0004\u0008\u0011\u0010\u0007\"\u0004\u0008\u0012\u0010\tR+\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u00048B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0017\u0010\u000b\u001a\u0004\u0008\u0015\u0010\u0007\"\u0004\u0008\u0016\u0010\t\u00a8\u0006+"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;",
        "",
        "()V",
        "<set-?>",
        "",
        "mDaemonEnable",
        "getMDaemonEnable",
        "()Z",
        "setMDaemonEnable",
        "(Z)V",
        "mDaemonEnable$delegate",
        "Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;",
        "mHideRoot",
        "getMHideRoot",
        "setMHideRoot",
        "mHideRoot$delegate",
        "mHideXposed",
        "getMHideXposed",
        "setMHideXposed",
        "mHideXposed$delegate",
        "mShowShortcutPermissionDialog",
        "getMShowShortcutPermissionDialog",
        "setMShowShortcutPermissionDialog",
        "mShowShortcutPermissionDialog$delegate",
        "addLifecycleCallback",
        "",
        "attachBaseContext",
        "context",
        "Landroid/content/Context;",
        "daemonEnable",
        "doOnCreate",
        "getBlackBoxCore",
        "Ltop/niunaijun/blackbox/BlackBoxCore;",
        "hideRoot",
        "hideXposed",
        "invalidDaemonEnable",
        "enable",
        "invalidHideRoot",
        "invalidHideXposed",
        "invalidShortcutPermissionDialog",
        "show",
        "showShortcutPermissionDialog",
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
.field static final synthetic $$delegatedProperties:[Lkotlin/reflect/KProperty;

.field public static final Companion:Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mDaemonEnable$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

.field private final mHideRoot$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

.field private final mHideXposed$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

.field private final mShowShortcutPermissionDialog$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const-class v0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    const/4 v1, 0x4

    new-array v1, v1, [Lkotlin/reflect/KProperty;

    new-instance v2, Lkotlin/jvm/internal/MutablePropertyReference1Impl;

    const-string v3, "mHideRoot"

    const-string v4, "getMHideRoot()Z"

    const/4 v5, 0x0

    invoke-direct {v2, v0, v3, v4, v5}, Lkotlin/jvm/internal/MutablePropertyReference1Impl;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->mutableProperty1(Lkotlin/jvm/internal/MutablePropertyReference1;)Lkotlin/reflect/KMutableProperty1;

    move-result-object v2

    check-cast v2, Lkotlin/reflect/KProperty;

    aput-object v2, v1, v5

    new-instance v2, Lkotlin/jvm/internal/MutablePropertyReference1Impl;

    const-string v3, "mHideXposed"

    const-string v4, "getMHideXposed()Z"

    invoke-direct {v2, v0, v3, v4, v5}, Lkotlin/jvm/internal/MutablePropertyReference1Impl;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->mutableProperty1(Lkotlin/jvm/internal/MutablePropertyReference1;)Lkotlin/reflect/KMutableProperty1;

    move-result-object v2

    check-cast v2, Lkotlin/reflect/KProperty;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    new-instance v2, Lkotlin/jvm/internal/MutablePropertyReference1Impl;

    const-string v3, "mDaemonEnable"

    const-string v4, "getMDaemonEnable()Z"

    invoke-direct {v2, v0, v3, v4, v5}, Lkotlin/jvm/internal/MutablePropertyReference1Impl;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->mutableProperty1(Lkotlin/jvm/internal/MutablePropertyReference1;)Lkotlin/reflect/KMutableProperty1;

    move-result-object v2

    check-cast v2, Lkotlin/reflect/KProperty;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    new-instance v2, Lkotlin/jvm/internal/MutablePropertyReference1Impl;

    const-string v3, "mShowShortcutPermissionDialog"

    const-string v4, "getMShowShortcutPermissionDialog()Z"

    invoke-direct {v2, v0, v3, v4, v5}, Lkotlin/jvm/internal/MutablePropertyReference1Impl;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->mutableProperty1(Lkotlin/jvm/internal/MutablePropertyReference1;)Lkotlin/reflect/KMutableProperty1;

    move-result-object v2

    check-cast v2, Lkotlin/reflect/KProperty;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sput-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    new-instance v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->Companion:Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;

    .line 134
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BlackBoxLoader::class.java.simpleName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 15

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v6, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v0, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/app/App$Companion;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, v6

    move-object v2, v13

    invoke-direct/range {v0 .. v5}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;-><init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v6, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mHideRoot$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    .line 26
    new-instance v0, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/app/App$Companion;->getContext()Landroid/content/Context;

    move-result-object v8

    const/4 v10, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    move-object v7, v0

    move-object v9, v13

    invoke-direct/range {v7 .. v12}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;-><init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mHideXposed$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    .line 27
    new-instance v0, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/app/App$Companion;->getContext()Landroid/content/Context;

    move-result-object v8

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;-><init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mDaemonEnable$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    .line 28
    new-instance v0, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/app/App$Companion;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;-><init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mShowShortcutPermissionDialog$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    return-void
.end method

.method public static final synthetic access$getMDaemonEnable$p(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;)Z
    .registers 1

    .line 22
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->getMDaemonEnable()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getMHideRoot$p(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;)Z
    .registers 1

    .line 22
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->getMHideRoot()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getMHideXposed$p(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;)Z
    .registers 1

    .line 22
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->getMHideXposed()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .registers 1

    .line 22
    sget-object v0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$setMDaemonEnable$p(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;Z)V
    .registers 2

    .line 22
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->setMDaemonEnable(Z)V

    return-void
.end method

.method public static final synthetic access$setMHideRoot$p(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;Z)V
    .registers 2

    .line 22
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->setMHideRoot(Z)V

    return-void
.end method

.method public static final synthetic access$setMHideXposed$p(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;Z)V
    .registers 2

    .line 22
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->setMHideXposed(Z)V

    return-void
.end method

.method private final getMDaemonEnable()Z
    .registers 4

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mDaemonEnable$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-virtual {v0, p0, v1}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private final getMHideRoot()Z
    .registers 4

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mHideRoot$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, p0, v1}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private final getMHideXposed()Z
    .registers 4

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mHideXposed$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, p0, v1}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private final getMShowShortcutPermissionDialog()Z
    .registers 4

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mShowShortcutPermissionDialog$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-virtual {v0, p0, v1}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private final setMDaemonEnable(Z)V
    .registers 5

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mDaemonEnable$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p0, v1, p1}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;->setValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;Ljava/lang/Object;)V

    return-void
.end method

.method private final setMHideRoot(Z)V
    .registers 5

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mHideRoot$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p0, v1, p1}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;->setValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;Ljava/lang/Object;)V

    return-void
.end method

.method private final setMHideXposed(Z)V
    .registers 5

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mHideXposed$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p0, v1, p1}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;->setValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;Ljava/lang/Object;)V

    return-void
.end method

.method private final setMShowShortcutPermissionDialog(Z)V
    .registers 5

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->mShowShortcutPermissionDialog$delegate:Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;

    sget-object v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p0, v1, p1}, Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;->setValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final addLifecycleCallback()V
    .registers 3

    .line 68
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    new-instance v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$addLifecycleCallback$1;

    invoke-direct {v1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$addLifecycleCallback$1;-><init>()V

    check-cast v1, Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->addAppLifecycleCallback(Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;)V

    return-void
.end method

.method public final attachBaseContext(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 101
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    new-instance v1, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1;

    invoke-direct {v1, p0, p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1;-><init>(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;Landroid/content/Context;)V

    check-cast v1, Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;

    invoke-virtual {v0, p1, v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->doAttachBaseContext(Landroid/content/Context;Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;)V

    return-void
.end method

.method public final daemonEnable()Z
    .registers 2

    .line 48
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->getMDaemonEnable()Z

    move-result v0

    return v0
.end method

.method public final doOnCreate(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackbox/BlackBoxCore;->doCreate()V

    return-void
.end method

.method public final getBlackBoxCore()Ltop/niunaijun/blackbox/BlackBoxCore;
    .registers 3

    .line 64
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    const-string v1, "BlackBoxCore.get()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final hideRoot()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final hideXposed()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final invalidDaemonEnable(Z)V
    .registers 2

    .line 52
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->setMDaemonEnable(Z)V

    return-void
.end method

.method public final invalidHideRoot(Z)V
    .registers 2

    return-void
.end method

.method public final invalidHideXposed(Z)V
    .registers 2

    return-void
.end method

.method public final invalidShortcutPermissionDialog(Z)V
    .registers 2

    .line 60
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->setMShowShortcutPermissionDialog(Z)V

    return-void
.end method

.method public final showShortcutPermissionDialog()Z
    .registers 2

    .line 56
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->getMShowShortcutPermissionDialog()Z

    move-result v0

    return v0
.end method

###### Class top.niunaijun.blackboxa.view.main.BlackBoxLoader.Companion (top.niunaijun.blackboxa.view.main.BlackBoxLoader$Companion)
.class public final Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;
.super Ljava/lang/Object;
.source "BlackBoxLoader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;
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
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;",
        "",
        "()V",
        "TAG",
        "",
        "getTAG",
        "()Ljava/lang/String;",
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

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 132
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getTAG()Ljava/lang/String;
    .registers 2

    .line 134
    invoke-static {}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.main.BlackBoxLoader.AnonymousClass1 (top.niunaijun.blackboxa.view.main.BlackBoxLoader$addLifecycleCallback$1)
.class public final Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$addLifecycleCallback$1;
.super Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;
.source "BlackBoxLoader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->addLifecycleCallback()V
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
        "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J.\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J.\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J.\u0010\u000c\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\t\u001a\u00020\nH\u0016\u00a8\u0006\u000f"
    }
    d2 = {
        "top/niunaijun/blackboxa/view/main/BlackBoxLoader$addLifecycleCallback$1",
        "Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;",
        "afterApplicationOnCreate",
        "",
        "packageName",
        "",
        "processName",
        "application",
        "Landroid/app/Application;",
        "userId",
        "",
        "beforeApplicationOnCreate",
        "beforeCreateApplication",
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
.method constructor <init>()V
    .registers 1

    .line 68
    invoke-direct {p0}, Ltop/niunaijun/blackbox/app/configuration/AppLifecycleCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public afterApplicationOnCreate(Ljava/lang/String;Ljava/lang/String;Landroid/app/Application;I)V
    .registers 6

    .line 94
    sget-object p3, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->Companion:Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;

    invoke-virtual {p3}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;->getTAG()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "afterApplicationOnCreate: pkg "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", processName "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public beforeApplicationOnCreate(Ljava/lang/String;Ljava/lang/String;Landroid/app/Application;I)V
    .registers 6

    .line 85
    sget-object p3, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->Companion:Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;

    invoke-virtual {p3}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;->getTAG()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "beforeApplicationOnCreate: pkg "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", processName "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public beforeCreateApplication(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;I)V
    .registers 6

    .line 75
    sget-object p3, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->Companion:Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;

    invoke-virtual {p3}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$Companion;->getTAG()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "beforeCreateApplication: pkg "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", processName "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",userID:"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getUserId()I

    move-result p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.main.BlackBoxLoader.C02261 (top.niunaijun.blackboxa.view.main.BlackBoxLoader$attachBaseContext$1)
.class public final Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1;
.super Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;
.source "BlackBoxLoader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->attachBaseContext(Landroid/content/Context;)V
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
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0005H\u0016J\u0008\u0010\u0007\u001a\u00020\u0005H\u0016J\u0012\u0010\u0008\u001a\u00020\u00052\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "top/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1",
        "Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;",
        "getHostPackageName",
        "",
        "isEnableDaemonService",
        "",
        "isHideRoot",
        "isHideXposed",
        "requestInstallPackage",
        "file",
        "Ljava/io/File;",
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 101
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1;->this$0:Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1;->$context:Landroid/content/Context;

    invoke-direct {p0}, Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;-><init>()V

    return-void
.end method


# virtual methods
.method public getHostPackageName()Ljava/lang/String;
    .registers 3

    .line 103
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1;->$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "context.packageName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public isEnableDaemonService()Z
    .registers 2

    .line 115
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1;->this$0:Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->access$getMDaemonEnable$p(Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;)Z

    move-result v0

    return v0
.end method

.method public isHideRoot()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public isHideXposed()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public requestInstallPackage(Ljava/io/File;)Z
    .registers 4

    .line 120
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader$attachBaseContext$1;->$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    return v1
.end method
