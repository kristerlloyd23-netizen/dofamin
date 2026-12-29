###### Class com.dofamine.oxide.OverlayVisibilityPolicy (com.dofamine.oxide.OverlayVisibilityPolicy)
.class final Lcom/dofamine/oxide/OverlayVisibilityPolicy;
.super Ljava/lang/Object;
.source "OverlayVisibilityPolicy.java"


# instance fields
.field private launcherVisible:Z

.field private userHidden:Z


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method declared-synchronized hidden()Z
    .registers 2

    monitor-enter p0

    .line 6
    :try_start_1
    iget-boolean v0, p0, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->launcherVisible:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->userHidden:Z
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_f

    if-eqz v0, :cond_a

    goto :goto_c

    :cond_a
    const/4 v0, 0x0

    goto :goto_d

    :cond_c
    :goto_c
    const/4 v0, 0x1

    :goto_d
    monitor-exit p0

    return v0

    .line 6
    :catchall_f
    move-exception v0

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw v0
.end method

.method declared-synchronized launcher(Z)V
    .registers 2

    monitor-enter p0

    .line 7
    :try_start_1
    iput-boolean p1, p0, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->launcherVisible:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    .line 7
    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method declared-synchronized toggle()V
    .registers 2

    monitor-enter p0

    .line 9
    :try_start_1
    invoke-virtual {p0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->hidden()Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->launcherVisible:Z

    iput-boolean v0, p0, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->userHidden:Z

    goto :goto_10

    .line 10
    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->userHidden:Z
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 11
    :goto_10
    monitor-exit p0

    return-void

    .line 8
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method
