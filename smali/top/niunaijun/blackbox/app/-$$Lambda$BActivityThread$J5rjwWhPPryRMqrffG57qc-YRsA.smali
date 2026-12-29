###### Class top.niunaijun.blackbox.app.$$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qcYRsA (top.niunaijun.blackbox.app.-$$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qc-YRsA)
.class public final synthetic Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qc-YRsA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Intent;

.field public final synthetic f$1:Landroid/os/IBinder;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Intent;Landroid/os/IBinder;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qc-YRsA;->f$0:Landroid/content/Intent;

    iput-object p2, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qc-YRsA;->f$1:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qc-YRsA;->f$0:Landroid/content/Intent;

    iget-object v1, p0, Ltop/niunaijun/blackbox/app/-$$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qc-YRsA;->f$1:Landroid/os/IBinder;

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/app/BActivityThread;->lambda$handleNewIntent$2(Landroid/content/Intent;Landroid/os/IBinder;)V

    return-void
.end method
