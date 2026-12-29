###### Class top.niunaijun.blackbox.fake.service.IWindowManagerProxy (top.niunaijun.blackbox.fake.service.IWindowManagerProxy)
.class public Ltop/niunaijun/blackbox/fake/service/IWindowManagerProxy;
.super Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;
.source "IWindowManagerProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/IWindowManagerProxy$OpenSession;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "WindowManagerStub"


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 26
    invoke-static {}, Lblack/android/os/BRServiceManager;->get()Lblack/android/os/ServiceManagerStatic;

    move-result-object v0

    const-string v1, "window"

    invoke-interface {v0, v1}, Lblack/android/os/ServiceManagerStatic;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;-><init>(Landroid/os/IBinder;)V

    return-void
.end method


# virtual methods
.method protected getWho()Ljava/lang/Object;
    .registers 4

    .line 31
    invoke-static {}, Lblack/android/view/BRIWindowManagerStub;->get()Lblack/android/view/IWindowManagerStubStatic;

    move-result-object v0

    invoke-static {}, Lblack/android/os/BRServiceManager;->get()Lblack/android/os/ServiceManagerStatic;

    move-result-object v1

    const-string v2, "window"

    invoke-interface {v1, v2}, Lblack/android/os/ServiceManagerStatic;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1}, Lblack/android/view/IWindowManagerStubStatic;->asInterface(Landroid/os/IBinder;)Landroid/os/IInterface;

    move-result-object v0

    return-object v0
.end method

.method protected inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    const-string p1, "window"

    .line 36
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/fake/service/IWindowManagerProxy;->replaceSystemService(Ljava/lang/String;)V

    .line 37
    invoke-static {}, Lblack/android/view/BRWindowManagerGlobal;->get()Lblack/android/view/WindowManagerGlobalStatic;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lblack/android/view/WindowManagerGlobalStatic;->_set_sWindowManagerService(Ljava/lang/Object;)V

    return-void
.end method

.method public isBadEnv()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class top.niunaijun.blackbox.fake.service.IWindowManagerProxy.OpenSession (top.niunaijun.blackbox.fake.service.IWindowManagerProxy$OpenSession)
.class public Ltop/niunaijun/blackbox/fake/service/IWindowManagerProxy$OpenSession;
.super Ltop/niunaijun/blackbox/fake/hook/MethodHook;
.source "IWindowManagerProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/fake/service/IWindowManagerProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OpenSession"
.end annotation

.annotation runtime Ltop/niunaijun/blackbox/fake/hook/ProxyMethod;
    value = "openSession"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/hook/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected hook(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 49
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/IInterface;

    .line 50
    new-instance p2, Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;

    invoke-direct {p2, p1}, Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;-><init>(Landroid/os/IInterface;)V

    .line 51
    invoke-virtual {p2}, Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;->injectHook()V

    .line 52
    invoke-virtual {p2}, Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;->getProxyInvocation()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
