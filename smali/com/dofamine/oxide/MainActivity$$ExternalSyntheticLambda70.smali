###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda70 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda70)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->openGame()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
