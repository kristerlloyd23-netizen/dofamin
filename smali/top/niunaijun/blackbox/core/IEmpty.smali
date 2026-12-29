###### Class top.niunaijun.blackbox.core.IEmpty (top.niunaijun.blackbox.core.IEmpty)
.class public interface abstract Ltop/niunaijun/blackbox/core/IEmpty;
.super Ljava/lang/Object;
.source "IEmpty.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/core/IEmpty$Stub;,
        Ltop/niunaijun/blackbox/core/IEmpty$Default;
    }
.end annotation

###### Class top.niunaijun.blackbox.core.IEmpty.Default (top.niunaijun.blackbox.core.IEmpty$Default)
.class public Ltop/niunaijun/blackbox/core/IEmpty$Default;
.super Ljava/lang/Object;
.source "IEmpty.java"

# interfaces
.implements Ltop/niunaijun/blackbox/core/IEmpty;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/core/IEmpty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

###### Class top.niunaijun.blackbox.core.IEmpty.Stub (top.niunaijun.blackbox.core.IEmpty$Stub)
.class public abstract Ltop/niunaijun/blackbox/core/IEmpty$Stub;
.super Landroid/os/Binder;
.source "IEmpty.java"

# interfaces
.implements Ltop/niunaijun/blackbox/core/IEmpty;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/core/IEmpty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "top.niunaijun.blackbox.core.IEmpty"


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 23
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "top.niunaijun.blackbox.core.IEmpty"

    .line 24
    invoke-virtual {p0, p0, v0}, Ltop/niunaijun/blackbox/core/IEmpty$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Ltop/niunaijun/blackbox/core/IEmpty;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "top.niunaijun.blackbox.core.IEmpty"

    .line 35
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 36
    instance-of v1, v0, Ltop/niunaijun/blackbox/core/IEmpty;

    if-eqz v1, :cond_13

    .line 37
    check-cast v0, Ltop/niunaijun/blackbox/core/IEmpty;

    return-object v0

    .line 39
    :cond_13
    new-instance v0, Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Ltop/niunaijun/blackbox/core/IEmpty;
    .registers 1

    .line 86
    sget-object v0, Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;->sDefaultImpl:Ltop/niunaijun/blackbox/core/IEmpty;

    return-object v0
.end method

.method public static setDefaultImpl(Ltop/niunaijun/blackbox/core/IEmpty;)Z
    .registers 2

    .line 79
    sget-object v0, Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;->sDefaultImpl:Ltop/niunaijun/blackbox/core/IEmpty;

    if-nez v0, :cond_a

    if-eqz p0, :cond_a

    .line 80
    sput-object p0, Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;->sDefaultImpl:Ltop/niunaijun/blackbox/core/IEmpty;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const v0, 0x5f4e5446

    if-eq p1, v0, :cond_a

    .line 57
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :cond_a
    const-string p1, "top.niunaijun.blackbox.core.IEmpty"

    .line 52
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class top.niunaijun.blackbox.core.IEmpty.Stub.Proxy (top.niunaijun.blackbox.core.IEmpty$Stub$Proxy)
.class Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;
.super Ljava/lang/Object;
.source "IEmpty.java"

# interfaces
.implements Ltop/niunaijun/blackbox/core/IEmpty;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/core/IEmpty$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Ltop/niunaijun/blackbox/core/IEmpty;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 70
    iget-object v0, p0, Ltop/niunaijun/blackbox/core/IEmpty$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .registers 2

    const-string v0, "top.niunaijun.blackbox.core.IEmpty"

    return-object v0
.end method
