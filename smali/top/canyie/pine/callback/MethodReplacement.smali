###### Class top.canyie.pine.callback.MethodReplacement (top.canyie.pine.callback.MethodReplacement)
.class public abstract Ltop/canyie/pine/callback/MethodReplacement;
.super Ltop/canyie/pine/callback/MethodHook;
.source "MethodReplacement.java"


# static fields
.field public static final DO_NOTHING:Ltop/canyie/pine/callback/MethodReplacement;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    new-instance v0, Ltop/canyie/pine/callback/MethodReplacement$1;

    invoke-direct {v0}, Ltop/canyie/pine/callback/MethodReplacement$1;-><init>()V

    sput-object v0, Ltop/canyie/pine/callback/MethodReplacement;->DO_NOTHING:Ltop/canyie/pine/callback/MethodReplacement;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ltop/canyie/pine/callback/MethodHook;-><init>()V

    return-void
.end method

.method public static returnConstant(Ljava/lang/Object;)Ltop/canyie/pine/callback/MethodReplacement;
    .registers 2

    .line 53
    new-instance v0, Ltop/canyie/pine/callback/MethodReplacement$2;

    invoke-direct {v0, p0}, Ltop/canyie/pine/callback/MethodReplacement$2;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final afterCall(Ltop/canyie/pine/Pine$CallFrame;)V
    .registers 2

    return-void
.end method

.method public final beforeCall(Ltop/canyie/pine/Pine$CallFrame;)V
    .registers 3

    .line 38
    :try_start_0
    invoke-virtual {p0, p1}, Ltop/canyie/pine/callback/MethodReplacement;->replaceCall(Ltop/canyie/pine/Pine$CallFrame;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ltop/canyie/pine/Pine$CallFrame;->setResult(Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    goto :goto_c

    :catchall_8
    move-exception v0

    .line 40
    invoke-virtual {p1, v0}, Ltop/canyie/pine/Pine$CallFrame;->setThrowable(Ljava/lang/Throwable;)V

    :goto_c
    return-void
.end method

.method protected abstract replaceCall(Ltop/canyie/pine/Pine$CallFrame;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method

###### Class top.canyie.pine.callback.MethodReplacement.AnonymousClass1 (top.canyie.pine.callback.MethodReplacement$1)
.class final Ltop/canyie/pine/callback/MethodReplacement$1;
.super Ltop/canyie/pine/callback/MethodReplacement;
.source "MethodReplacement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/canyie/pine/callback/MethodReplacement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ltop/canyie/pine/callback/MethodReplacement;-><init>()V

    return-void
.end method


# virtual methods
.method protected replaceCall(Ltop/canyie/pine/Pine$CallFrame;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

###### Class top.canyie.pine.callback.MethodReplacement.AnonymousClass2 (top.canyie.pine.callback.MethodReplacement$2)
.class final Ltop/canyie/pine/callback/MethodReplacement$2;
.super Ltop/canyie/pine/callback/MethodReplacement;
.source "MethodReplacement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/canyie/pine/callback/MethodReplacement;->returnConstant(Ljava/lang/Object;)Ltop/canyie/pine/callback/MethodReplacement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2

    .line 53
    iput-object p1, p0, Ltop/canyie/pine/callback/MethodReplacement$2;->val$result:Ljava/lang/Object;

    invoke-direct {p0}, Ltop/canyie/pine/callback/MethodReplacement;-><init>()V

    return-void
.end method


# virtual methods
.method protected replaceCall(Ltop/canyie/pine/Pine$CallFrame;)Ljava/lang/Object;
    .registers 2

    .line 55
    iget-object p1, p0, Ltop/canyie/pine/callback/MethodReplacement$2;->val$result:Ljava/lang/Object;

    return-object p1
.end method
