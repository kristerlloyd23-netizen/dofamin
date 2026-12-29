###### Class com.dofamine.oxide.LocalStopTask (com.dofamine.oxide.LocalStopTask)
.class final Lcom/dofamine/oxide/LocalStopTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lcom/dofamine/oxide/MainActivity;

.field private final generation:I


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/MainActivity;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/LocalStopTask;->activity:Lcom/dofamine/oxide/MainActivity;

    iput p2, p0, Lcom/dofamine/oxide/LocalStopTask;->generation:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/dofamine/oxide/LocalStopTask;->activity:Lcom/dofamine/oxide/MainActivity;

    iget v1, p0, Lcom/dofamine/oxide/LocalStopTask;->generation:I

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/MainActivity;->stopLocalForGeneration(I)V

    return-void
.end method
