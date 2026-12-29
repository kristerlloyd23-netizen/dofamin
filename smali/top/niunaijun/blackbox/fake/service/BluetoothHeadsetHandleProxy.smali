###### Class top.niunaijun.blackbox.fake.service.BluetoothHeadsetHandleProxy (top.niunaijun.blackbox.fake.service.BluetoothHeadsetHandleProxy)
.class public Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;
.super Ljava/lang/Object;
.source "BluetoothHeadsetHandleProxy.java"

# interfaces
.implements Ltop/niunaijun/blackbox/fake/hook/IInjectHook;
.implements Landroid/os/Handler$Callback;


# static fields
.field public static final TAG:Ljava/lang/String; = "BluetoothHeadsetHandleProxy"


# instance fields
.field private final mBeing:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mOtherCallback:Landroid/os/Handler$Callback;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->mBeing:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private getH()Landroid/os/Handler;
    .registers 2

    .line 30
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->mainThread()Ljava/lang/Object;

    move-result-object v0

    .line 31
    invoke-static {v0}, Lblack/android/app/BRActivityThread;->get(Ljava/lang/Object;)Lblack/android/app/ActivityThreadContext;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/app/ActivityThreadContext;->mH()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method private getHCallback()Landroid/os/Handler$Callback;
    .registers 2

    .line 26
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->getH()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Lblack/android/os/BRHandler;->get(Ljava/lang/Object;)Lblack/android/os/HandlerContext;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/os/HandlerContext;->mCallback()Landroid/os/Handler$Callback;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 4

    .line 51
    iget-object v0, p0, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->mBeing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1b

    .line 53
    :try_start_a
    iget p1, p1, Landroid/os/Message;->what:I

    sget p1, Ltop/niunaijun/blackbox/utils/compat/BluetoothHeadsetCompat;->MESSAGE_HEADSET_SERVICE_CONNECTED:I
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_14

    .line 57
    iget-object p1, p0, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->mBeing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_1b

    :catchall_14
    move-exception p1

    iget-object v0, p0, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->mBeing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 58
    throw p1

    :cond_1b
    :goto_1b
    return v1
.end method

.method public injectHook()V
    .registers 3

    .line 36
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->getHCallback()Landroid/os/Handler$Callback;

    move-result-object v0

    iput-object v0, p0, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->mOtherCallback:Landroid/os/Handler$Callback;

    if-eqz v0, :cond_23

    if-eq v0, p0, :cond_20

    .line 37
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    :cond_20
    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->mOtherCallback:Landroid/os/Handler$Callback;

    .line 40
    :cond_23
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->getH()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Lblack/android/os/BRHandler;->get(Ljava/lang/Object;)Lblack/android/os/HandlerContext;

    move-result-object v0

    invoke-interface {v0, p0}, Lblack/android/os/HandlerContext;->_set_mCallback(Ljava/lang/Object;)V

    return-void
.end method

.method public isBadEnv()Z
    .registers 2

    .line 45
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/service/BluetoothHeadsetHandleProxy;->getHCallback()Landroid/os/Handler$Callback;

    move-result-object v0

    if-eqz v0, :cond_a

    if-eq v0, p0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method
