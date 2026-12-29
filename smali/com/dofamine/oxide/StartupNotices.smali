###### Class com.dofamine.oxide.StartupNotices (com.dofamine.oxide.StartupNotices)
.class final Lcom/dofamine/oxide/StartupNotices;
.super Ljava/lang/Object;
.source "StartupNotices.java"


# static fields
.field private static generation:I

.field private static final main:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 8
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/dofamine/oxide/StartupNotices;->main:Landroid/os/Handler;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$show$0(Landroid/content/Context;)V
    .registers 1

    .line 11
    invoke-static {p0}, Lcom/dofamine/oxide/StartupNotices;->show(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$show$1(ILandroid/content/Context;)V
    .registers 3

    .line 14
    sget v0, Lcom/dofamine/oxide/StartupNotices;->generation:I

    if-ne v0, p0, :cond_e

    const-string p0, "OXIDE BYPASSED"

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_e
    return-void
.end method

.method static show(Landroid/content/Context;)V
    .registers 6

    .line 11
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    sget-object v0, Lcom/dofamine/oxide/StartupNotices;->main:Landroid/os/Handler;

    new-instance v1, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 12
    :cond_15
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget v0, Lcom/dofamine/oxide/StartupNotices;->generation:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dofamine/oxide/StartupNotices;->generation:I

    .line 13
    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0444\u0430\u0439\u043b\u0430 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 14
    sget-object v1, Lcom/dofamine/oxide/StartupNotices;->main:Landroid/os/Handler;

    new-instance v2, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, p0}, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda1;-><init>(ILandroid/content/Context;)V

    const-wide/16 v3, 0x898

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 15
    return-void
.end method

###### Class com.dofamine.oxide.StartupNotices$$ExternalSyntheticLambda0 (com.dofamine.oxide.StartupNotices$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    invoke-static {v0}, Lcom/dofamine/oxide/StartupNotices;->lambda$show$0(Landroid/content/Context;)V

    return-void
.end method

###### Class com.dofamine.oxide.StartupNotices$$ExternalSyntheticLambda1 (com.dofamine.oxide.StartupNotices$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(ILandroid/content/Context;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda1;->f$0:I

    iput-object p2, p0, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget v0, p0, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda1;->f$0:I

    iget-object v1, p0, Lcom/dofamine/oxide/StartupNotices$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/dofamine/oxide/StartupNotices;->lambda$show$1(ILandroid/content/Context;)V

    return-void
.end method
