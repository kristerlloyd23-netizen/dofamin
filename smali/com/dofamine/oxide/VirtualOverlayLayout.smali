###### Class com.dofamine.oxide.VirtualOverlayLayout (com.dofamine.oxide.VirtualOverlayLayout)
.class final Lcom/dofamine/oxide/VirtualOverlayLayout;
.super Ljava/lang/Object;
.source "VirtualOverlayLayout.java"


# instance fields
.field final height:I

.field final inputActive:Z

.field final renderVisible:Z

.field final width:I

.field final x:I

.field final y:I


# direct methods
.method private constructor <init>(IIIIZZ)V
    .registers 7

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlayLayout;->x:I

    iput p2, p0, Lcom/dofamine/oxide/VirtualOverlayLayout;->y:I

    iput p3, p0, Lcom/dofamine/oxide/VirtualOverlayLayout;->width:I

    iput p4, p0, Lcom/dofamine/oxide/VirtualOverlayLayout;->height:I

    iput-boolean p5, p0, Lcom/dofamine/oxide/VirtualOverlayLayout;->inputActive:Z

    iput-boolean p6, p0, Lcom/dofamine/oxide/VirtualOverlayLayout;->renderVisible:Z

    .line 9
    return-void
.end method

.method static input(IIZZZ[I)Lcom/dofamine/oxide/VirtualOverlayLayout;
    .registers 15

    .line 17
    if-eqz p4, :cond_7

    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlayLayout;->tiny()Lcom/dofamine/oxide/VirtualOverlayLayout;

    move-result-object p0

    return-object p0

    .line 18
    :cond_7
    const/4 p4, 0x1

    if-eqz p3, :cond_1e

    if-nez p2, :cond_1e

    new-instance v0, Lcom/dofamine/oxide/VirtualOverlayLayout;

    invoke-static {p4, p0}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {p4, p1}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/dofamine/oxide/VirtualOverlayLayout;-><init>(IIIIZZ)V

    return-object v0

    .line 19
    :cond_1e
    if-eqz p2, :cond_84

    if-eqz p5, :cond_84

    array-length p2, p5

    const/4 p3, 0x4

    if-lt p2, p3, :cond_84

    if-lez p0, :cond_84

    if-lez p1, :cond_84

    const/4 p2, 0x2

    aget p3, p5, p2

    if-lez p3, :cond_84

    const/4 p3, 0x3

    aget v0, p5, p3

    if-gtz v0, :cond_35

    goto :goto_84

    .line 20
    :cond_35
    const/4 v0, 0x0

    aget v1, p5, v0

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget v1, p5, p4

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 21
    int-to-long v1, p0

    aget p0, p5, v0

    int-to-long v5, p0

    aget p0, p5, p2

    int-to-long v7, p0

    add-long/2addr v5, v7

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int p0, v0

    .line 22
    int-to-long p1, p1

    aget p4, p5, p4

    int-to-long v0, p4

    aget p3, p5, p3

    int-to-long p3, p3

    add-long/2addr v0, p3

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    invoke-static {v5, v6, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    .line 23
    if-le p0, v3, :cond_7f

    if-gt p1, v4, :cond_73

    goto :goto_7f

    .line 24
    :cond_73
    new-instance v2, Lcom/dofamine/oxide/VirtualOverlayLayout;

    sub-int v5, p0, v3

    sub-int v6, p1, v4

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/dofamine/oxide/VirtualOverlayLayout;-><init>(IIIIZZ)V

    return-object v2

    .line 23
    :cond_7f
    :goto_7f
    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlayLayout;->tiny()Lcom/dofamine/oxide/VirtualOverlayLayout;

    move-result-object p0

    return-object p0

    .line 19
    :cond_84
    :goto_84
    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlayLayout;->tiny()Lcom/dofamine/oxide/VirtualOverlayLayout;

    move-result-object p0

    return-object p0
.end method

.method static render(IIZZZZ[I)Lcom/dofamine/oxide/VirtualOverlayLayout;
    .registers 14

    .line 11
    if-eqz p5, :cond_7

    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlayLayout;->tiny()Lcom/dofamine/oxide/VirtualOverlayLayout;

    move-result-object p0

    return-object p0

    .line 14
    :cond_7
    new-instance v0, Lcom/dofamine/oxide/VirtualOverlayLayout;

    const/4 p2, 0x1

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/dofamine/oxide/VirtualOverlayLayout;-><init>(IIIIZZ)V

    return-object v0
.end method

.method private static tiny()Lcom/dofamine/oxide/VirtualOverlayLayout;
    .registers 7

    .line 26
    new-instance v0, Lcom/dofamine/oxide/VirtualOverlayLayout;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/dofamine/oxide/VirtualOverlayLayout;-><init>(IIIIZZ)V

    return-object v0
.end method
