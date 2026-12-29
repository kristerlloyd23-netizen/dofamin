###### Class top.niunaijun.blackbox.core.GmsCore (top.niunaijun.blackbox.core.GmsCore)
.class public Ltop/niunaijun/blackbox/core/GmsCore;
.super Ljava/lang/Object;
.source "GmsCore.java"


# static fields
.field public static final GMS_PKG:Ljava/lang/String; = "com.google.android.gms"

.field private static final GOOGLE_APP:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final GOOGLE_SERVICE:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final GSF_PKG:Ljava/lang/String; = "com.google.android.gsf"

.field private static final TAG:Ljava/lang/String; = "GmsCore"

.field public static final VENDING_PKG:Ljava/lang/String; = "com.android.vending"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 14
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    .line 15
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    .line 21
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    const-string v1, "com.android.vending"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 22
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    const-string v1, "com.google.android.play.games"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 23
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    const-string v1, "com.google.android.wearable.app"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 24
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    const-string v1, "com.google.android.wearable.app.cn"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 27
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.gms"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 28
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.gsf"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 29
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.gsf.login"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 30
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.backuptransport"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 31
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.backup"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 32
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.configupdater"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 33
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.syncadapters.contacts"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 34
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.feedback"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 35
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.onetimeinitializer"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 36
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.partnersetup"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 37
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.setupwizard"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 38
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    const-string v1, "com.google.android.syncadapters.calendar"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static installGApps(I)Ltop/niunaijun/blackbox/entity/pm/InstallResult;
    .registers 3

    .line 77
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 79
    sget-object v1, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 80
    sget-object v1, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 82
    invoke-static {v0, p0}, Ltop/niunaijun/blackbox/core/GmsCore;->installPackages(Ljava/util/Set;I)Ltop/niunaijun/blackbox/entity/pm/InstallResult;

    move-result-object v0

    .line 83
    iget-boolean v1, v0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->success:Z

    if-nez v1, :cond_1a

    .line 84
    invoke-static {p0}, Ltop/niunaijun/blackbox/core/GmsCore;->uninstallGApps(I)V

    :cond_1a
    return-object v0
.end method

.method private static installPackages(Ljava/util/Set;I)Ltop/niunaijun/blackbox/entity/pm/InstallResult;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)",
            "Ltop/niunaijun/blackbox/entity/pm/InstallResult;"
        }
    .end annotation

    .line 50
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    .line 51
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 52
    invoke-virtual {v0, v1, p1}, Ltop/niunaijun/blackbox/BlackBoxCore;->isInstalled(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1b

    goto :goto_8

    .line 56
    :cond_1b
    :try_start_1b
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_27
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1b .. :try_end_27} :catch_30

    .line 61
    invoke-virtual {v0, v1, p1}, Ltop/niunaijun/blackbox/BlackBoxCore;->installPackageAsUser(Ljava/lang/String;I)Ltop/niunaijun/blackbox/entity/pm/InstallResult;

    move-result-object v1

    .line 62
    iget-boolean v2, v1, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->success:Z

    if-nez v2, :cond_8

    return-object v1

    :catch_30
    nop

    goto :goto_8

    .line 66
    :cond_32
    new-instance p0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;

    invoke-direct {p0}, Ltop/niunaijun/blackbox/entity/pm/InstallResult;-><init>()V

    return-object p0
.end method

.method public static isGoogleAppOrService(Ljava/lang/String;)Z
    .registers 2

    .line 46
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method public static isGoogleService(Ljava/lang/String;)Z
    .registers 2

    .line 42
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isInstalledGoogleService(I)Z
    .registers 3

    .line 111
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    const-string v1, "com.google.android.gms"

    invoke-virtual {v0, v1, p0}, Ltop/niunaijun/blackbox/BlackBoxCore;->isInstalled(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public static isSupportGms()Z
    .registers 3

    const/4 v0, 0x0

    .line 103
    :try_start_1
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.google.android.gms"

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_a} :catch_b

    const/4 v0, 0x1

    :catch_b
    return v0
.end method

.method public static remove(Ljava/lang/String;)V
    .registers 2

    .line 96
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 97
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public static uninstallGApps(I)V
    .registers 2

    .line 91
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_SERVICE:Ljava/util/HashSet;

    invoke-static {v0, p0}, Ltop/niunaijun/blackbox/core/GmsCore;->uninstallPackages(Ljava/util/Set;I)V

    .line 92
    sget-object v0, Ltop/niunaijun/blackbox/core/GmsCore;->GOOGLE_APP:Ljava/util/HashSet;

    invoke-static {v0, p0}, Ltop/niunaijun/blackbox/core/GmsCore;->uninstallPackages(Ljava/util/Set;I)V

    return-void
.end method

.method private static uninstallPackages(Ljava/util/Set;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 70
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    .line 71
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 72
    invoke-virtual {v0, v1, p1}, Ltop/niunaijun/blackbox/BlackBoxCore;->uninstallPackageAsUser(Ljava/lang/String;I)V

    goto :goto_8

    :cond_18
    return-void
.end method
