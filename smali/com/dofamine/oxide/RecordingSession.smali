###### Class com.dofamine.oxide.RecordingSession (com.dofamine.oxide.RecordingSession)
.class final Lcom/dofamine/oxide/RecordingSession;
.super Ljava/lang/Object;
.source "RecordingSession.java"


# static fields
.field static final ERROR:I = 0x4

.field static final IDLE:I = 0x0

.field static final RECORDING:I = 0x2

.field static final STARTING:I = 0x1

.field static final STOPPING:I = 0x3


# instance fields
.field private completions:J

.field private error:Ljava/lang/String;

.field private state:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const/4 v0, 0x0

    iput v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I

    const-string v0, ""

    iput-object v0, p0, Lcom/dofamine/oxide/RecordingSession;->error:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method declared-synchronized begin()Z
    .registers 3

    monitor-enter p0

    .line 6
    :try_start_1
    invoke-virtual {p0}, Lcom/dofamine/oxide/RecordingSession;->busy()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_13

    if-eqz v0, :cond_a

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :cond_a
    const/4 v0, 0x1

    :try_start_b
    iput v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I

    const-string v1, ""

    iput-object v1, p0, Lcom/dofamine/oxide/RecordingSession;->error:Ljava/lang/String;
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_13

    monitor-exit p0

    return v0

    .line 6
    :catchall_13
    move-exception v0

    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v0
.end method

.method declared-synchronized busy()Z
    .registers 4

    monitor-enter p0

    .line 10
    :try_start_1
    iget v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_12

    iget v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_12

    iget v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_14

    const/4 v2, 0x3

    if-ne v0, v2, :cond_11

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :cond_12
    :goto_12
    monitor-exit p0

    return v1

    .line 10
    :catchall_14
    move-exception v0

    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw v0
.end method

.method declared-synchronized completions()J
    .registers 3

    monitor-enter p0

    .line 12
    :try_start_1
    iget-wide v0, p0, Lcom/dofamine/oxide/RecordingSession;->completions:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-wide v0

    .line 12
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized error()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 13
    :try_start_1
    iget-object v0, p0, Lcom/dofamine/oxide/RecordingSession;->error:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    .line 13
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized finish(Ljava/lang/String;)V
    .registers 6

    monitor-enter p0

    .line 9
    if-nez p1, :cond_8

    :try_start_3
    const-string p1, ""

    goto :goto_8

    .line 9
    :catchall_6
    move-exception p1

    goto :goto_20

    .line 9
    :cond_8
    :goto_8
    iput-object p1, p0, Lcom/dofamine/oxide/RecordingSession;->error:Ljava/lang/String;

    iget-object p1, p0, Lcom/dofamine/oxide/RecordingSession;->error:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x0

    goto :goto_15

    :cond_14
    const/4 p1, 0x4

    :goto_15
    iput p1, p0, Lcom/dofamine/oxide/RecordingSession;->state:I

    iget-wide v0, p0, Lcom/dofamine/oxide/RecordingSession;->completions:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/dofamine/oxide/RecordingSession;->completions:J
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_6

    monitor-exit p0

    return-void

    .line 9
    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_6

    throw p1
.end method

.method declared-synchronized markRecording()Z
    .registers 3

    monitor-enter p0

    .line 7
    :try_start_1
    iget v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_e

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :cond_9
    const/4 v0, 0x2

    :try_start_a
    iput v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_e

    monitor-exit p0

    return v1

    .line 7
    :catchall_e
    move-exception v0

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw v0
.end method

.method declared-synchronized requestStop()V
    .registers 2

    monitor-enter p0

    .line 8
    :try_start_1
    invoke-virtual {p0}, Lcom/dofamine/oxide/RecordingSession;->busy()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x3

    iput v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    :cond_a
    monitor-exit p0

    return-void

    .line 8
    :catchall_c
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v0
.end method

.method declared-synchronized state()I
    .registers 2

    monitor-enter p0

    .line 11
    :try_start_1
    iget v0, p0, Lcom/dofamine/oxide/RecordingSession;->state:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .line 11
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method
