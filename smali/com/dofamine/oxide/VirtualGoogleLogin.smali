###### Class com.dofamine.oxide.VirtualGoogleLogin (com.dofamine.oxide.VirtualGoogleLogin)
.class final Lcom/dofamine/oxide/VirtualGoogleLogin;
.super Ljava/lang/Object;
.source "VirtualGoogleLogin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.accounts.IAccountManagerResponse"

.field private static pendingResponse:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$start$0(Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 20
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "asBinder"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    return-object p0

    .line 21
    :cond_d
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onResult"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p1, :cond_23

    aget-object p1, p3, v0

    check-cast p1, Landroid/os/Bundle;

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->result(Landroid/os/Bundle;)V

    return-object v1

    .line 22
    :cond_23
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onError"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    aget-object p1, p3, v0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 p2, 0x1

    aget-object p2, p3, p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->error(ILjava/lang/String;)V

    return-object v1

    .line 23
    :cond_40
    return-object v1
.end method

.method static start()Ljava/lang/String;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    const-string v0, "android.accounts.IAccountManagerResponse"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 17
    new-instance v8, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v8}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    new-instance v9, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 18
    new-instance v2, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;

    invoke-direct {v2, v8, v9}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;-><init>(Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 19
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v4

    new-instance v5, Lcom/dofamine/oxide/VirtualGoogleLogin$$ExternalSyntheticLambda0;

    invoke-direct {v5, v2}, Lcom/dofamine/oxide/VirtualGoogleLogin$$ExternalSyntheticLambda0;-><init>(Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;)V

    invoke-static {v3, v4, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v10

    .line 25
    move-object v3, v10

    check-cast v3, Landroid/os/IInterface;

    invoke-virtual {v2, v3, v0}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    sput-object v10, Lcom/dofamine/oxide/VirtualGoogleLogin;->pendingResponse:Ljava/lang/Object;

    .line 26
    const-string v0, "top.niunaijun.blackbox.fake.frameworks.BAccountManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v11, 0x0

    new-array v2, v11, [Ljava/lang/Class;

    const-string v3, "get"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v11, [Ljava/lang/Object;

    const/4 v12, 0x0

    invoke-virtual {v0, v12, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 27
    new-array v2, v11, [Ljava/lang/Class;

    new-array v3, v11, [Ljava/lang/Object;

    const-string v4, "getService"

    invoke-static {v0, v4, v2, v3}, Lcom/dofamine/oxide/UnifiedBridge;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 28
    if-eqz v0, :cond_ba

    .line 29
    new-instance v15, Landroid/os/Bundle;

    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->host()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "androidPackageName"

    invoke-virtual {v15, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    const-class v2, Ljava/lang/String;

    const-class v3, Ljava/lang/String;

    const-class v4, [Ljava/lang/String;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v6, Landroid/os/Bundle;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const-string v11, "com.google"

    move-object v3, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    filled-new-array/range {v10 .. v16}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "addAccount"

    invoke-static {v0, v5, v1, v4}, Lcom/dofamine/oxide/UnifiedBridge;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    :try_start_89
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x19

    invoke-virtual {v8, v4, v5, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_93
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_89 .. :try_end_93} :catch_a4
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_89 .. :try_end_93} :catch_98
    .catchall {:try_start_89 .. :try_end_93} :catchall_96

    .line 34
    sput-object v3, Lcom/dofamine/oxide/VirtualGoogleLogin;->pendingResponse:Ljava/lang/Object;

    .line 31
    return-object v0

    .line 34
    :catchall_96
    move-exception v0

    goto :goto_b7

    .line 33
    :catch_98
    move-exception v0

    :try_start_99
    invoke-virtual {v9, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Google \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b \u044d\u043a\u0440\u0430\u043d \u0432\u0445\u043e\u0434\u0430 \u0437\u0430 25 \u0441\u0435\u043a\u0443\u043d\u0434"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 32
    :catch_a4
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_b7
    .catchall {:try_start_99 .. :try_end_b7} :catchall_96

    .line 34
    :goto_b7
    sput-object v3, Lcom/dofamine/oxide/VirtualGoogleLogin;->pendingResponse:Ljava/lang/Object;

    throw v0

    .line 28
    :cond_ba
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0412\u0438\u0440\u0442\u0443\u0430\u043b\u044c\u043d\u0430\u044f \u0441\u043b\u0443\u0436\u0431\u0430 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u043e\u0432 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class com.dofamine.oxide.VirtualGoogleLogin.Callback (com.dofamine.oxide.VirtualGoogleLogin$Callback)
.class final Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;
.super Landroid/os/Binder;
.source "VirtualGoogleLogin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/VirtualGoogleLogin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Callback"
.end annotation


# instance fields
.field final cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final opened:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/concurrent/CompletableFuture;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ")V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->opened:Ljava/util/concurrent/CompletableFuture;

    iput-object p2, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method error(ILjava/lang/String;)V
    .registers 7

    .line 65
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->opened:Ljava/util/concurrent/CompletableFuture;

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Google: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " ("

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    :cond_35
    return-void
.end method

.method synthetic lambda$result$0$com-dofamine-oxide-VirtualGoogleLogin$Callback(Landroid/content/Intent;)V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 61
    :cond_9
    :try_start_9
    invoke-static {p1}, Lcom/dofamine/oxide/UnifiedBridge;->launchIntent(Landroid/content/Intent;)V

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->opened:Ljava/util/concurrent/CompletableFuture;

    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442 \u0432\u0445\u043e\u0434 Google \u0432\u043d\u0443\u0442\u0440\u0438 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0438"

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_13} :catch_14

    .line 62
    goto :goto_1a

    :catch_14
    move-exception p1

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->opened:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 63
    :goto_1a
    return-void
.end method

.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 67
    const v0, 0x5f4e5446

    const-string v1, "android.accounts.IAccountManagerResponse"

    const/4 v2, 0x1

    if-ne p1, v0, :cond_e

    if-eqz p3, :cond_d

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_d
    return v2

    .line 68
    :cond_e
    if-ne p1, v2, :cond_2c

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_22

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    :goto_23
    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->result(Landroid/os/Bundle;)V

    if-eqz p3, :cond_2b

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :cond_2b
    return v2

    .line 69
    :cond_2c
    const/4 v0, 0x2

    if-ne p1, v0, :cond_43

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->error(ILjava/lang/String;)V

    if-eqz p3, :cond_42

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :cond_42
    return v2

    .line 70
    :cond_43
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method

.method result(Landroid/os/Bundle;)V
    .registers 12

    .line 40
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_110

    if-nez p1, :cond_d

    goto/16 :goto_110

    .line 41
    :cond_d
    const-class v0, Landroid/content/Intent;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 42
    const-string v0, "intent"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    .line 43
    const/4 v2, 0x0

    if-nez v0, :cond_5b

    .line 44
    const-string v0, "errorCode"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_37

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "errorMessage"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->error(ILjava/lang/String;)V

    return-void

    .line 45
    :cond_37
    const-string v0, "authAccount"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_55

    const-string v0, "accountType"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.google"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->opened:Ljava/util/concurrent/CompletableFuture;

    const-string v0, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 Google \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d \u0432 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0443"

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    goto :goto_5a

    .line 46
    :cond_55
    const-string p1, "Google \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u043b \u0432\u0445\u043e\u0434"

    invoke-virtual {p0, v1, p1}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->error(ILjava/lang/String;)V

    .line 47
    :goto_5a
    return-void

    .line 49
    :cond_5b
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    const-string v3, "com.google.android.gms"

    if-nez p1, :cond_c0

    .line 52
    :try_start_63
    const-string p1, "top.niunaijun.blackbox.fake.frameworks.BPackageManager"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v4, "get"

    new-array v5, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v4, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {p1, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 53
    const-string v4, "resolveActivity"

    const-class v6, Landroid/content/Intent;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7, v8, v9}, [Ljava/lang/Class;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v7, v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v4, v6, v2}, Lcom/dofamine/oxide/UnifiedBridge;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    .line 54
    if-eqz p1, :cond_b8

    iget-object v2, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v2, :cond_b8

    iget-object v2, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b8

    .line 55
    new-instance v2, Landroid/content/ComponentName;

    iget-object v4, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v4, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_b8} :catch_b9

    .line 56
    :cond_b8
    goto :goto_c0

    :catch_b9
    move-exception p1

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u044c \u044d\u043a\u0440\u0430\u043d Google"

    invoke-virtual {p0, v1, p1}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->error(ILjava/lang/String;)V

    return-void

    .line 58
    :cond_c0
    :goto_c0
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_e7

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d5

    goto :goto_e7

    .line 59
    :cond_d5
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0;-><init>(Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;Landroid/content/Intent;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 64
    return-void

    .line 58
    :cond_e7
    :goto_e7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u044b\u0439 \u044d\u043a\u0440\u0430\u043d \u0432\u0445\u043e\u0434\u0430 Google: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " / "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->error(ILjava/lang/String;)V

    return-void

    .line 40
    :cond_110
    :goto_110
    if-nez p1, :cond_117

    const-string p1, "\u041f\u0443\u0441\u0442\u043e\u0439 \u043e\u0442\u0432\u0435\u0442 Google"

    invoke-virtual {p0, v1, p1}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->error(ILjava/lang/String;)V

    :cond_117
    return-void
.end method

###### Class com.dofamine.oxide.VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0 (com.dofamine.oxide.VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;

.field public final synthetic f$1:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;

    iput-object p2, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;->lambda$result$0$com-dofamine-oxide-VirtualGoogleLogin$Callback(Landroid/content/Intent;)V

    return-void
.end method

###### Class com.dofamine.oxide.VirtualGoogleLogin$$ExternalSyntheticLambda0 (com.dofamine.oxide.VirtualGoogleLogin$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/VirtualGoogleLogin$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualGoogleLogin$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;

    invoke-static {v0, p1, p2, p3}, Lcom/dofamine/oxide/VirtualGoogleLogin;->lambda$start$0(Lcom/dofamine/oxide/VirtualGoogleLogin$Callback;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
