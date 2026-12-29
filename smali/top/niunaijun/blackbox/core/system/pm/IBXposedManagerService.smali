###### Class top.niunaijun.blackbox.core.system.pm.IBXposedManagerService (top.niunaijun.blackbox.core.system.pm.IBXposedManagerService)
.class public interface abstract Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;
.super Ljava/lang/Object;
.source "IBXposedManagerService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;,
        Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Default;
    }
.end annotation


# virtual methods
.method public abstract getInstalledModules()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackbox/entity/pm/InstalledModule;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isModuleEnable(Ljava/lang/String;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isXPEnable()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setModuleEnable(Ljava/lang/String;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setXPEnable(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

###### Class top.niunaijun.blackbox.core.system.pm.IBXposedManagerService.Default (top.niunaijun.blackbox.core.system.pm.IBXposedManagerService$Default)
.class public Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Default;
.super Ljava/lang/Object;
.source "IBXposedManagerService.java"

# interfaces
.implements Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getInstalledModules()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackbox/entity/pm/InstalledModule;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public isModuleEnable(Ljava/lang/String;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public isXPEnable()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    return v0
.end method

.method public setModuleEnable(Ljava/lang/String;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public setXPEnable(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

###### Class top.niunaijun.blackbox.core.system.pm.IBXposedManagerService.Stub (top.niunaijun.blackbox.core.system.pm.IBXposedManagerService$Stub)
.class public abstract Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;
.super Landroid/os/Binder;
.source "IBXposedManagerService.java"

# interfaces
.implements Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

.field static final TRANSACTION_getInstalledModules:I = 0x5

.field static final TRANSACTION_isModuleEnable:I = 0x3

.field static final TRANSACTION_isXPEnable:I = 0x1

.field static final TRANSACTION_setModuleEnable:I = 0x4

.field static final TRANSACTION_setXPEnable:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    .line 40
    invoke-virtual {p0, p0, v0}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    .line 51
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 52
    instance-of v1, v0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    if-eqz v1, :cond_13

    .line 53
    check-cast v0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    return-object v0

    .line 55
    :cond_13
    new-instance v0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;
    .registers 1

    .line 253
    sget-object v0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->sDefaultImpl:Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    return-object v0
.end method

.method public static setDefaultImpl(Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;)Z
    .registers 2

    .line 246
    sget-object v0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->sDefaultImpl:Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    if-nez v0, :cond_a

    if-eqz p0, :cond_a

    .line 247
    sput-object p0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->sDefaultImpl:Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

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
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const-string v1, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    if-eq p1, v0, :cond_66

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq p1, v2, :cond_55

    const/4 v2, 0x3

    if-eq p1, v2, :cond_43

    const/4 v2, 0x4

    if-eq p1, v2, :cond_2e

    const/4 v2, 0x5

    if-eq p1, v2, :cond_20

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_1c

    .line 119
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 68
    :cond_1c
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 111
    :cond_20
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getInstalledModules()Ljava/util/List;

    move-result-object p1

    .line 113
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 114
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return v0

    .line 100
    :cond_2e
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 104
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_3c

    const/4 v3, 0x1

    .line 105
    :cond_3c
    invoke-virtual {p0, p1, v3}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->setModuleEnable(Ljava/lang/String;Z)V

    .line 106
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 90
    :cond_43
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 92
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 93
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->isModuleEnable(Ljava/lang/String;)Z

    move-result p1

    .line 94
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 95
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 81
    :cond_55
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_5f

    const/4 v3, 0x1

    .line 84
    :cond_5f
    invoke-virtual {p0, v3}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->setXPEnable(Z)V

    .line 85
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 73
    :cond_66
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->isXPEnable()Z

    move-result p1

    .line 75
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 76
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0
.end method

###### Class top.niunaijun.blackbox.core.system.pm.IBXposedManagerService.Stub.Proxy (top.niunaijun.blackbox.core.system.pm.IBXposedManagerService$Stub$Proxy)
.class Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;
.super Ljava/lang/Object;
.source "IBXposedManagerService.java"

# interfaces
.implements Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput-object p1, p0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 132
    iget-object v0, p0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getInstalledModules()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ltop/niunaijun/blackbox/entity/pm/InstalledModule;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 220
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 221
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    .line 224
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 225
    iget-object v2, p0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2c

    .line 226
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    if-eqz v2, :cond_2c

    .line 227
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    invoke-interface {v2}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;->getInstalledModules()Ljava/util/List;

    move-result-object v2
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_3c

    .line 233
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 234
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object v2

    .line 229
    :cond_2c
    :try_start_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 230
    sget-object v2, Ltop/niunaijun/blackbox/entity/pm/InstalledModule;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v2
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_3c

    .line 233
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 234
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object v2

    :catchall_3c
    move-exception v2

    .line 233
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 234
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 235
    throw v2
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .registers 2

    const-string v0, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    return-object v0
.end method

.method public isModuleEnable(Ljava/lang/String;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 179
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 180
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    .line 183
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 184
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 185
    iget-object v2, p0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 186
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    if-eqz v2, :cond_2f

    .line 187
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    invoke-interface {v2, p1}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;->isModuleEnable(Ljava/lang/String;)Z

    move-result p1
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_40

    .line 193
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 194
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    .line 189
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 190
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_40

    if-eqz p1, :cond_39

    const/4 v4, 0x1

    .line 193
    :cond_39
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 194
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return v4

    :catchall_40
    move-exception p1

    .line 193
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 194
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 195
    throw p1
.end method

.method public isXPEnable()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 140
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 141
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    .line 144
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 145
    iget-object v2, p0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {v2, v4, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2c

    .line 146
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    if-eqz v2, :cond_2c

    .line 147
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    invoke-interface {v2}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;->isXPEnable()Z

    move-result v2
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_3d

    .line 153
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 154
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return v2

    .line 149
    :cond_2c
    :try_start_2c
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 150
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v2
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_3d

    if-eqz v2, :cond_36

    const/4 v3, 0x1

    .line 153
    :cond_36
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 154
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return v3

    :catchall_3d
    move-exception v2

    .line 153
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 154
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 155
    throw v2
.end method

.method public setModuleEnable(Ljava/lang/String;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 200
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 201
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    .line 203
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p2, :cond_15

    const/4 v3, 0x1

    goto :goto_16

    :cond_15
    const/4 v3, 0x0

    .line 205
    :goto_16
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 206
    iget-object v3, p0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x4

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_36

    .line 207
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    if-eqz v2, :cond_36

    .line 208
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;->setModuleEnable(Ljava/lang/String;Z)V
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_40

    .line 214
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 215
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 211
    :cond_36
    :try_start_36
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_40

    .line 214
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 215
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_40
    move-exception p1

    .line 214
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 215
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 216
    throw p1
.end method

.method public setXPEnable(Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 160
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 161
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "top.niunaijun.blackbox.core.system.pm.IBXposedManagerService"

    .line 163
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_12

    const/4 v3, 0x1

    goto :goto_13

    :cond_12
    const/4 v3, 0x0

    .line 164
    :goto_13
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 165
    iget-object v3, p0, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x2

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_33

    .line 166
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 167
    invoke-static {}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService$Stub;->getDefaultImpl()Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;

    move-result-object v2

    invoke-interface {v2, p1}, Ltop/niunaijun/blackbox/core/system/pm/IBXposedManagerService;->setXPEnable(Z)V
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_3d

    .line 173
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 174
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 170
    :cond_33
    :try_start_33
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_3d

    .line 173
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 174
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3d
    move-exception p1

    .line 173
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 174
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 175
    throw p1
.end method
