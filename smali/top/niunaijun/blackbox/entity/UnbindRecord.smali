###### Class top.niunaijun.blackbox.entity.UnbindRecord (top.niunaijun.blackbox.entity.UnbindRecord)
.class public Ltop/niunaijun/blackbox/entity/UnbindRecord;
.super Ljava/lang/Object;
.source "UnbindRecord.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ltop/niunaijun/blackbox/entity/UnbindRecord;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBindCount:I

.field private mComponentName:Landroid/content/ComponentName;

.field private mStartId:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 69
    new-instance v0, Ltop/niunaijun/blackbox/entity/UnbindRecord$1;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/entity/UnbindRecord$1;-><init>()V

    sput-object v0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mBindCount:I

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mStartId:I

    .line 66
    const-class v0, Landroid/content/ComponentName;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/ComponentName;

    iput-object p1, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mComponentName:Landroid/content/ComponentName;

    return-void
.end method

.method public static getCREATOR()Landroid/os/Parcelable$Creator;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/os/Parcelable$Creator<",
            "Ltop/niunaijun/blackbox/entity/UnbindRecord;",
            ">;"
        }
    .end annotation

    .line 45
    sget-object v0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->CREATOR:Landroid/os/Parcelable$Creator;

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getBindCount()I
    .registers 2

    .line 29
    iget v0, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mBindCount:I

    return v0
.end method

.method public getComponentName()Landroid/content/ComponentName;
    .registers 2

    .line 37
    iget-object v0, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mComponentName:Landroid/content/ComponentName;

    return-object v0
.end method

.method public getStartId()I
    .registers 2

    .line 21
    iget v0, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mStartId:I

    return v0
.end method

.method public setBindCount(I)V
    .registers 2

    .line 33
    iput p1, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mBindCount:I

    return-void
.end method

.method public setComponentName(Landroid/content/ComponentName;)V
    .registers 2

    .line 41
    iput-object p1, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mComponentName:Landroid/content/ComponentName;

    return-void
.end method

.method public setStartId(I)V
    .registers 2

    .line 25
    iput p1, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mStartId:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 58
    iget v0, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mBindCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    iget v0, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mStartId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    iget-object v0, p0, Ltop/niunaijun/blackbox/entity/UnbindRecord;->mComponentName:Landroid/content/ComponentName;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

###### Class top.niunaijun.blackbox.entity.UnbindRecord.AnonymousClass1 (top.niunaijun.blackbox.entity.UnbindRecord$1)
.class final Ltop/niunaijun/blackbox/entity/UnbindRecord$1;
.super Ljava/lang/Object;
.source "UnbindRecord.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/entity/UnbindRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Ltop/niunaijun/blackbox/entity/UnbindRecord;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 69
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/entity/UnbindRecord$1;->createFromParcel(Landroid/os/Parcel;)Ltop/niunaijun/blackbox/entity/UnbindRecord;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Ltop/niunaijun/blackbox/entity/UnbindRecord;
    .registers 3

    .line 72
    new-instance v0, Ltop/niunaijun/blackbox/entity/UnbindRecord;

    invoke-direct {v0, p1}, Ltop/niunaijun/blackbox/entity/UnbindRecord;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 69
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/entity/UnbindRecord$1;->newArray(I)[Ltop/niunaijun/blackbox/entity/UnbindRecord;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Ltop/niunaijun/blackbox/entity/UnbindRecord;
    .registers 2

    .line 77
    new-array p1, p1, [Ltop/niunaijun/blackbox/entity/UnbindRecord;

    return-object p1
.end method
