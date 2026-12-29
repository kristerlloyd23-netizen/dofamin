###### Class top.niunaijun.blackbox.fake.service.IWindowSessionProxy (top.niunaijun.blackbox.fake.service.IWindowSessionProxy)
.class public Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;
.super Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;
.source "IWindowSessionProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy$AddToDisplayAsUser;,
        Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy$AddToDisplay;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "WindowSessionStub"


# instance fields
.field private mSession:Landroid/os/IInterface;


# direct methods
.method public constructor <init>(Landroid/os/IInterface;)V
    .registers 3

    .line 28
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;-><init>(Landroid/os/IBinder;)V

    .line 29
    iput-object p1, p0, Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;->mSession:Landroid/os/IInterface;

    return-void
.end method


# virtual methods
.method public getProxyInvocation()Ljava/lang/Object;
    .registers 2

    .line 49
    invoke-super {p0}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;->getProxyInvocation()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected getWho()Ljava/lang/Object;
    .registers 2

    .line 34
    iget-object v0, p0, Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;->mSession:Landroid/os/IInterface;

    return-object v0
.end method

.method protected inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    return-void
.end method

.method public isBadEnv()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class top.niunaijun.blackbox.fake.service.IWindowSessionProxy.AddToDisplay (top.niunaijun.blackbox.fake.service.IWindowSessionProxy$AddToDisplay)
.class public Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy$AddToDisplay;
.super Ltop/niunaijun/blackbox/fake/hook/MethodHook;
.source "IWindowSessionProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddToDisplay"
.end annotation

.annotation runtime Ltop/niunaijun/blackbox/fake/hook/ProxyMethod;
    value = "addToDisplay"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/hook/MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected hook(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 56
    array-length v0, p3

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_18

    aget-object v2, p3, v1

    if-nez v2, :cond_9

    goto :goto_15

    .line 60
    :cond_9
    instance-of v3, v2, Landroid/view/WindowManager$LayoutParams;

    if-eqz v3, :cond_15

    .line 61
    check-cast v2, Landroid/view/WindowManager$LayoutParams;

    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getHostPkg()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    :cond_15
    :goto_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 64
    :cond_18
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class top.niunaijun.blackbox.fake.service.IWindowSessionProxy.AddToDisplayAsUser (top.niunaijun.blackbox.fake.service.IWindowSessionProxy$AddToDisplayAsUser)
.class public Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy$AddToDisplayAsUser;
.super Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy$AddToDisplay;
.source "IWindowSessionProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddToDisplayAsUser"
.end annotation

.annotation runtime Ltop/niunaijun/blackbox/fake/hook/ProxyMethod;
    value = "addToDisplayAsUser"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/service/IWindowSessionProxy$AddToDisplay;-><init>()V

    return-void
.end method
