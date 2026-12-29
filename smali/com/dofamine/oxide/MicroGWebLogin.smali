###### Class com.dofamine.oxide.MicroGWebLogin (com.dofamine.oxide.MicroGWebLogin)
.class final Lcom/dofamine/oxide/MicroGWebLogin;
.super Ljava/lang/Object;
.source "MicroGWebLogin.java"


# static fields
.field private static final attached:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/dofamine/oxide/MicroGWebLogin;->attached:Ljava/util/WeakHashMap;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;)Landroid/webkit/WebView;
    .registers 1

    .line 13
    invoke-static {p0}, Lcom/dofamine/oxide/MicroGWebLogin;->find(Landroid/view/View;)Landroid/webkit/WebView;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized attach(Landroid/app/Activity;)V
    .registers 6

    const-class v0, Lcom/dofamine/oxide/MicroGWebLogin;

    monitor-enter v0

    .line 16
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "org.microg.gms.auth.login.LoginActivity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    sget-object v1, Lcom/dofamine/oxide/MicroGWebLogin;->attached:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_3d

    .line 17
    :cond_1c
    sget-object v1, Lcom/dofamine/oxide/MicroGWebLogin;->attached:Ljava/util/WeakHashMap;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 18
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 19
    new-instance v2, Lcom/dofamine/oxide/MicroGWebLogin$1;

    invoke-direct {v2, v1, p0}, Lcom/dofamine/oxide/MicroGWebLogin$1;-><init>(Ljava/lang/ref/WeakReference;Landroid/os/Handler;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {p0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_3f

    .line 32
    monitor-exit v0

    return-void

    .line 16
    :cond_3d
    :goto_3d
    monitor-exit v0

    return-void

    .line 15
    :catchall_3f
    move-exception p0

    :try_start_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw p0
.end method

.method private static find(Landroid/view/View;)Landroid/webkit/WebView;
    .registers 3

    .line 34
    instance-of v0, p0, Landroid/webkit/WebView;

    if-eqz v0, :cond_7

    check-cast p0, Landroid/webkit/WebView;

    return-object p0

    .line 35
    :cond_7
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_22

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_e
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_22

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/MicroGWebLogin;->find(Landroid/view/View;)Landroid/webkit/WebView;

    move-result-object v1

    if-eqz v1, :cond_1f

    return-object v1

    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 36
    :cond_22
    const/4 p0, 0x0

    return-object p0
.end method

###### Class com.dofamine.oxide.MicroGWebLogin.AnonymousClass1 (com.dofamine.oxide.MicroGWebLogin$1)
.class Lcom/dofamine/oxide/MicroGWebLogin$1;
.super Ljava/lang/Object;
.source "MicroGWebLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dofamine/oxide/MicroGWebLogin;->attach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field attempts:I

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$ref:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lcom/dofamine/oxide/MicroGWebLogin$1;->val$ref:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/dofamine/oxide/MicroGWebLogin$1;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 21
    iget-object v0, p0, Lcom/dofamine/oxide/MicroGWebLogin$1;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_77

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_77

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_77

    .line 22
    :cond_17
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/dofamine/oxide/MicroGWebLogin;->access$000(Landroid/view/View;)Landroid/webkit/WebView;

    move-result-object v0

    .line 23
    if-eqz v0, :cond_65

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_65

    .line 24
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 25
    const-string v2, "https"

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_65

    const-string v2, "accounts.google.com"

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    invoke-virtual {v0}, Landroid/webkit/WebView;->getProgress()I

    move-result v1

    const/16 v2, 0x64

    if-ne v1, v2, :cond_65

    invoke-virtual {v0}, Landroid/webkit/WebView;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_65

    .line 26
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    const-string v0, "DofamineMicroG"

    const-string v1, "Displaying completed Google sign-in page"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 29
    :cond_65
    iget v0, p0, Lcom/dofamine/oxide/MicroGWebLogin$1;->attempts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dofamine/oxide/MicroGWebLogin$1;->attempts:I

    const/16 v1, 0xb4

    if-ge v0, v1, :cond_76

    iget-object v0, p0, Lcom/dofamine/oxide/MicroGWebLogin$1;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 30
    :cond_76
    return-void

    .line 21
    :cond_77
    :goto_77
    return-void
.end method
