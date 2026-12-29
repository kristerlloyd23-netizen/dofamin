###### Class top.niunaijun.blackbox.entity.pm.InstalledModule (top.niunaijun.blackbox.entity.pm.InstalledModule)
.class public Ltop/niunaijun/blackbox/entity/pm/InstalledModule;
.super Ljava/lang/Object;
.source "InstalledModule.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ltop/niunaijun/blackbox/entity/pm/InstalledModule;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public desc:Ljava/lang/String;

.field public enable:Z

.field public main:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public packageName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 61
    new-instance v0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule$1;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/entity/pm/InstalledModule$1;-><init>()V

    sput-object v0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->packageName:Ljava/lang/String;

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->name:Ljava/lang/String;

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->desc:Ljava/lang/String;

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->main:Ljava/lang/String;

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_23

    const/4 p1, 0x1

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    iput-boolean p1, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->enable:Z

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getApplication()Landroid/content/pm/ApplicationInfo;
    .registers 5

    .line 32
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getBPackageManager()Ltop/niunaijun/blackbox/fake/frameworks/BPackageManager;

    move-result-object v0

    iget-object v1, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->packageName:Ljava/lang/String;

    const/16 v2, 0x80

    const/4 v3, -0x4

    invoke-virtual {v0, v1, v2, v3}, Ltop/niunaijun/blackbox/fake/frameworks/BPackageManager;->getApplicationInfo(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    return-object v0
.end method

.method public getPackageInfo()Landroid/content/pm/PackageInfo;
    .registers 5

    .line 36
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getBPackageManager()Ltop/niunaijun/blackbox/fake/frameworks/BPackageManager;

    move-result-object v0

    iget-object v1, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->packageName:Ljava/lang/String;

    const/16 v2, 0x80

    const/4 v3, -0x4

    invoke-virtual {v0, v1, v2, v3}, Ltop/niunaijun/blackbox/fake/frameworks/BPackageManager;->getPackageInfo(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 46
    iget-object p2, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 47
    iget-object p2, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 48
    iget-object p2, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->desc:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 49
    iget-object p2, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->main:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 50
    iget-boolean p2, p0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->enable:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method

###### Class top.niunaijun.blackbox.entity.pm.InstalledModule.AnonymousClass1 (top.niunaijun.blackbox.entity.pm.InstalledModule$1)
.class final Ltop/niunaijun/blackbox/entity/pm/InstalledModule$1;
.super Ljava/lang/Object;
.source "InstalledModule.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/entity/pm/InstalledModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Ltop/niunaijun/blackbox/entity/pm/InstalledModule;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 61
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/entity/pm/InstalledModule$1;->createFromParcel(Landroid/os/Parcel;)Ltop/niunaijun/blackbox/entity/pm/InstalledModule;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Ltop/niunaijun/blackbox/entity/pm/InstalledModule;
    .registers 3

    .line 64
    new-instance v0, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;

    invoke-direct {v0, p1}, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 61
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/entity/pm/InstalledModule$1;->newArray(I)[Ltop/niunaijun/blackbox/entity/pm/InstalledModule;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Ltop/niunaijun/blackbox/entity/pm/InstalledModule;
    .registers 2

    .line 69
    new-array p1, p1, [Ltop/niunaijun/blackbox/entity/pm/InstalledModule;

    return-object p1
.end method
