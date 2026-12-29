###### Class top.niunaijun.blackbox.entity.ServiceRecord (top.niunaijun.blackbox.entity.ServiceRecord)
.class public Ltop/niunaijun/blackbox/entity/ServiceRecord;
.super Ljava/lang/Object;
.source "ServiceRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;
    }
.end annotation


# instance fields
.field private mBounds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/content/Intent$FilterComparison;",
            "Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mService:Landroid/app/Service;

.field private mStartId:I

.field private rebind:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mBounds:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Ltop/niunaijun/blackbox/entity/ServiceRecord;)Ljava/util/Map;
    .registers 1

    .line 20
    iget-object p0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mBounds:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public addBinder(Landroid/content/Intent;Landroid/os/IBinder;)V
    .registers 5

    .line 74
    new-instance v0, Landroid/content/Intent$FilterComparison;

    invoke-direct {v0, p1}, Landroid/content/Intent$FilterComparison;-><init>(Landroid/content/Intent;)V

    .line 75
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/entity/ServiceRecord;->getOrCreateBoundInfo(Landroid/content/Intent;)Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;

    move-result-object p1

    if-nez p1, :cond_15

    .line 77
    new-instance p1, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;

    invoke-direct {p1, p0}, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;-><init>(Ltop/niunaijun/blackbox/entity/ServiceRecord;)V

    .line 78
    iget-object v1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mBounds:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    :cond_15
    invoke-virtual {p1, p2}, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->setIBinder(Landroid/os/IBinder;)V

    .line 82
    :try_start_18
    new-instance p1, Ltop/niunaijun/blackbox/entity/ServiceRecord$1;

    invoke-direct {p1, p0, p2, v0}, Ltop/niunaijun/blackbox/entity/ServiceRecord$1;-><init>(Ltop/niunaijun/blackbox/entity/ServiceRecord;Landroid/os/IBinder;Landroid/content/Intent$FilterComparison;)V

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_21} :catch_22

    goto :goto_26

    :catch_22
    move-exception p1

    .line 90
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_26
    return-void
.end method

.method public decreaseConnectionCount(Landroid/content/Intent;)Z
    .registers 3

    .line 100
    new-instance v0, Landroid/content/Intent$FilterComparison;

    invoke-direct {v0, p1}, Landroid/content/Intent$FilterComparison;-><init>(Landroid/content/Intent;)V

    .line 101
    iget-object p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mBounds:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;

    const/4 v0, 0x1

    if-nez p1, :cond_11

    return v0

    .line 104
    :cond_11
    invoke-virtual {p1}, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->decrementAndGetBindCount()I

    move-result p1

    if-gtz p1, :cond_18

    return v0

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method public getBinder(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 64
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/entity/ServiceRecord;->getOrCreateBoundInfo(Landroid/content/Intent;)Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;

    move-result-object p1

    .line 65
    invoke-virtual {p1}, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->getIBinder()Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public getOrCreateBoundInfo(Landroid/content/Intent;)Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;
    .registers 4

    .line 113
    new-instance v0, Landroid/content/Intent$FilterComparison;

    invoke-direct {v0, p1}, Landroid/content/Intent$FilterComparison;-><init>(Landroid/content/Intent;)V

    .line 114
    iget-object p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mBounds:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;

    if-nez p1, :cond_19

    .line 116
    new-instance p1, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;

    invoke-direct {p1, p0}, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;-><init>(Ltop/niunaijun/blackbox/entity/ServiceRecord;)V

    .line 117
    iget-object v1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mBounds:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    return-object p1
.end method

.method public getService()Landroid/app/Service;
    .registers 2

    .line 56
    iget-object v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mService:Landroid/app/Service;

    return-object v0
.end method

.method public getStartId()I
    .registers 2

    .line 48
    iget v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mStartId:I

    return v0
.end method

.method public hasBinder(Landroid/content/Intent;)Z
    .registers 2

    .line 69
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/entity/ServiceRecord;->getOrCreateBoundInfo(Landroid/content/Intent;)Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;

    move-result-object p1

    .line 70
    invoke-virtual {p1}, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->getIBinder()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    return p1
.end method

.method public incrementAndGetBindCount(Landroid/content/Intent;)I
    .registers 2

    .line 95
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/entity/ServiceRecord;->getOrCreateBoundInfo(Landroid/content/Intent;)Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;

    move-result-object p1

    .line 96
    invoke-virtual {p1}, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->incrementAndGetBindCount()I

    move-result p1

    return p1
.end method

.method public isRebind()Z
    .registers 2

    .line 123
    iget-boolean v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->rebind:Z

    return v0
.end method

.method public setRebind(Z)V
    .registers 2

    .line 127
    iput-boolean p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->rebind:Z

    return-void
.end method

.method public setService(Landroid/app/Service;)V
    .registers 2

    .line 60
    iput-object p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mService:Landroid/app/Service;

    return-void
.end method

.method public setStartId(I)V
    .registers 2

    .line 52
    iput p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord;->mStartId:I

    return-void
.end method

###### Class top.niunaijun.blackbox.entity.ServiceRecord.AnonymousClass1 (top.niunaijun.blackbox.entity.ServiceRecord$1)
.class Ltop/niunaijun/blackbox/entity/ServiceRecord$1;
.super Ljava/lang/Object;
.source "ServiceRecord.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackbox/entity/ServiceRecord;->addBinder(Landroid/content/Intent;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackbox/entity/ServiceRecord;

.field final synthetic val$filterComparison:Landroid/content/Intent$FilterComparison;

.field final synthetic val$iBinder:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackbox/entity/ServiceRecord;Landroid/os/IBinder;Landroid/content/Intent$FilterComparison;)V
    .registers 4

    .line 82
    iput-object p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$1;->this$0:Ltop/niunaijun/blackbox/entity/ServiceRecord;

    iput-object p2, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$1;->val$iBinder:Landroid/os/IBinder;

    iput-object p3, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$1;->val$filterComparison:Landroid/content/Intent$FilterComparison;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 85
    iget-object v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$1;->val$iBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 86
    iget-object v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$1;->this$0:Ltop/niunaijun/blackbox/entity/ServiceRecord;

    invoke-static {v0}, Ltop/niunaijun/blackbox/entity/ServiceRecord;->access$000(Ltop/niunaijun/blackbox/entity/ServiceRecord;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$1;->val$filterComparison:Landroid/content/Intent$FilterComparison;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class top.niunaijun.blackbox.entity.ServiceRecord.BoundInfo (top.niunaijun.blackbox.entity.ServiceRecord$BoundInfo)
.class public Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;
.super Ljava/lang/Object;
.source "ServiceRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/entity/ServiceRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BoundInfo"
.end annotation


# instance fields
.field private mBindCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mIBinder:Landroid/os/IBinder;

.field final synthetic this$0:Ltop/niunaijun/blackbox/entity/ServiceRecord;


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackbox/entity/ServiceRecord;)V
    .registers 3

    .line 26
    iput-object p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->this$0:Ltop/niunaijun/blackbox/entity/ServiceRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->mBindCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public decrementAndGetBindCount()I
    .registers 2

    .line 35
    iget-object v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->mBindCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    return v0
.end method

.method public getIBinder()Landroid/os/IBinder;
    .registers 2

    .line 39
    iget-object v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->mIBinder:Landroid/os/IBinder;

    return-object v0
.end method

.method public incrementAndGetBindCount()I
    .registers 2

    .line 31
    iget-object v0, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->mBindCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    return v0
.end method

.method public setIBinder(Landroid/os/IBinder;)V
    .registers 2

    .line 43
    iput-object p1, p0, Ltop/niunaijun/blackbox/entity/ServiceRecord$BoundInfo;->mIBinder:Landroid/os/IBinder;

    return-void
.end method
