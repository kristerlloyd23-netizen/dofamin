###### Class top.niunaijun.blackbox.fake.service.IAutofillManagerProxy (top.niunaijun.blackbox.fake.service.IAutofillManagerProxy)
.class public Ltop/niunaijun/blackbox/fake/service/IAutofillManagerProxy;
.super Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;
.source "IAutofillManagerProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/IAutofillManagerProxy$StartSession;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "AutofillManagerStub"


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 28
    invoke-static {}, Lblack/android/os/BRServiceManager;->get()Lblack/android/os/ServiceManagerStatic;

    move-result-object v0

    const-string v1, "autofill"

    invoke-interface {v0, v1}, Lblack/android/os/ServiceManagerStatic;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0}, Ltop/niunaijun/blackbox/fake/hook/BinderInvocationStub;-><init>(Landroid/os/IBinder;)V

    return-void
.end method


# virtual methods
.method protected getWho()Ljava/lang/Object;
    .registers 4

    .line 33
    invoke-static {}, Lblack/android/view/BRIAutoFillManagerStub;->get()Lblack/android/view/IAutoFillManagerStubStatic;

    move-result-object v0

    invoke-static {}, Lblack/android/os/BRServiceManager;->get()Lblack/android/os/ServiceManagerStatic;

    move-result-object v1

    const-string v2, "autofill"

    invoke-interface {v1, v2}, Lblack/android/os/ServiceManagerStatic;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1}, Lblack/android/view/IAutoFillManagerStubStatic;->asInterface(Landroid/os/IBinder;)Landroid/os/IInterface;

    move-result-object v0

    return-object v0
.end method

.method protected inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    const-string p1, "autofill"

    .line 38
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/fake/service/IAutofillManagerProxy;->replaceSystemService(Ljava/lang/String;)V

    return-void
.end method

.method public isBadEnv()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class top.niunaijun.blackbox.fake.service.IAutofillManagerProxy.StartSession (top.niunaijun.blackbox.fake.service.IAutofillManagerProxy$StartSession)
.class public Ltop/niunaijun/blackbox/fake/service/IAutofillManagerProxy$StartSession;
.super Ltop/niunaijun/blackbox/fake/hook/MethodHook;
.source "IAutofillManagerProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/fake/service/IAutofillManagerProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StartSession"
.end annotation

.annotation runtime Ltop/niunaijun/blackbox/fake/hook/ProxyMethod;
    value = "startSession"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 47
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

    if-eqz p3, :cond_27

    const/4 v0, 0x0

    .line 52
    :goto_3
    array-length v1, p3

    if-ge v0, v1, :cond_27

    .line 53
    aget-object v1, p3, v0

    if-nez v1, :cond_b

    goto :goto_24

    .line 55
    :cond_b
    aget-object v1, p3, v0

    instance-of v1, v1, Landroid/content/ComponentName;

    if-eqz v1, :cond_24

    .line 56
    new-instance v1, Landroid/content/ComponentName;

    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getHostPkg()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getAppPid()I

    move-result v3

    invoke-static {v3}, Ltop/niunaijun/blackbox/proxy/ProxyManifest;->getProxyActivity(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, p3, v0

    :cond_24
    :goto_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 60
    :cond_27
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
