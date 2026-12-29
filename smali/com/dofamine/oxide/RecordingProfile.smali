###### Class com.dofamine.oxide.RecordingProfile (com.dofamine.oxide.RecordingProfile)
.class final Lcom/dofamine/oxide/RecordingProfile;
.super Ljava/lang/Object;
.source "RecordingProfile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dofamine/oxide/RecordingProfile$Limits;
    }
.end annotation


# instance fields
.field final bitrate:I

.field final fps:I

.field final height:I

.field final width:I


# direct methods
.method constructor <init>(IIII)V
    .registers 5

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dofamine/oxide/RecordingProfile;->width:I

    iput p2, p0, Lcom/dofamine/oxide/RecordingProfile;->height:I

    iput p3, p0, Lcom/dofamine/oxide/RecordingProfile;->fps:I

    iput p4, p0, Lcom/dofamine/oxide/RecordingProfile;->bitrate:I

    return-void
.end method

.method static choose(IIIIIZLcom/dofamine/oxide/RecordingProfile$Limits;)Lcom/dofamine/oxide/RecordingProfile;
    .registers 23

    .line 8
    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    const/4 v5, 0x1

    if-lt v0, v5, :cond_e5

    if-lt v1, v5, :cond_e5

    const/16 v6, 0x4000

    if-gt v0, v6, :cond_e5

    if-gt v1, v6, :cond_e5

    if-lt v3, v5, :cond_e5

    const/16 v5, 0x3c

    if-gt v3, v5, :cond_e5

    const v5, 0x186a0

    if-lt v4, v5, :cond_e5

    const v5, 0x2faf080

    if-gt v4, v5, :cond_e5

    .line 9
    if-eqz p5, :cond_2c

    invoke-static/range {p0 .. p1}, Ljava/lang/Math;->max(II)I

    move-result v5

    goto :goto_2d

    :cond_2c
    move v5, v0

    :goto_2d
    if-eqz p5, :cond_34

    invoke-static/range {p0 .. p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_35

    :cond_34
    move v0, v1

    .line 10
    :goto_35
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    if-lez v2, :cond_41

    int-to-double v1, v2

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v8

    int-to-double v8, v8

    div-double/2addr v1, v8

    goto :goto_42

    :cond_41
    move-wide v1, v6

    :goto_42
    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-double v6, v6

    const-wide/high16 v8, 0x40b0000000000000L    # 4096.0

    div-double/2addr v8, v6

    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    .line 11
    invoke-interface/range {p6 .. p6}, Lcom/dofamine/oxide/RecordingProfile$Limits;->widthAlignment()I

    move-result v6

    const/4 v7, 0x2

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-interface/range {p6 .. p6}, Lcom/dofamine/oxide/RecordingProfile$Limits;->heightAlignment()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/16 v8, 0x100

    if-gt v6, v8, :cond_dd

    if-gt v7, v8, :cond_dd

    invoke-interface/range {p6 .. p6}, Lcom/dofamine/oxide/RecordingProfile$Limits;->minBitrate()I

    move-result v8

    invoke-interface/range {p6 .. p6}, Lcom/dofamine/oxide/RecordingProfile$Limits;->maxBitrate()I

    move-result v9

    if-gt v8, v9, :cond_dd

    .line 12
    const/4 v8, 0x6

    new-array v9, v8, [D

    fill-array-data v9, :array_ee

    const/16 v10, 0x18

    const/16 v11, 0xf

    const/16 v12, 0x1e

    filled-new-array {v3, v12, v10, v11}, [I

    move-result-object v10

    .line 13
    const/4 v12, 0x0

    :goto_84
    if-ge v12, v8, :cond_d5

    aget-wide v13, v9, v12

    move-object/from16 p1, v9

    int-to-double v8, v5

    mul-double/2addr v8, v1

    mul-double/2addr v8, v13

    double-to-int v8, v8

    div-int/2addr v8, v6

    mul-int/2addr v8, v6

    move v9, v12

    int-to-double v11, v0

    mul-double/2addr v11, v1

    mul-double/2addr v11, v13

    double-to-int v11, v11

    div-int/2addr v11, v7

    mul-int/2addr v11, v7

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v12

    const/16 v13, 0xf0

    if-ge v12, v13, :cond_a2

    move-object/from16 v14, p6

    goto :goto_cf

    .line 14
    :cond_a2
    const/4 v12, 0x0

    :goto_a3
    const/4 v13, 0x4

    if-ge v12, v13, :cond_cd

    aget v13, v10, v12

    if-gt v13, v3, :cond_c8

    move-object/from16 v14, p6

    invoke-interface {v14, v8, v11, v13}, Lcom/dofamine/oxide/RecordingProfile$Limits;->supports(III)Z

    move-result v15

    if-eqz v15, :cond_ca

    new-instance v0, Lcom/dofamine/oxide/RecordingProfile;

    invoke-interface {v14}, Lcom/dofamine/oxide/RecordingProfile$Limits;->minBitrate()I

    move-result v1

    invoke-interface {v14}, Lcom/dofamine/oxide/RecordingProfile$Limits;->maxBitrate()I

    move-result v2

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v8, v11, v13, v1}, Lcom/dofamine/oxide/RecordingProfile;-><init>(IIII)V

    return-object v0

    :cond_c8
    move-object/from16 v14, p6

    :cond_ca
    add-int/lit8 v12, v12, 0x1

    goto :goto_a3

    :cond_cd
    move-object/from16 v14, p6

    .line 13
    :goto_cf
    add-int/lit8 v12, v9, 0x1

    move-object/from16 v9, p1

    const/4 v8, 0x6

    goto :goto_84

    .line 16
    :cond_d5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "No supported H.264 recording profile"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 11
    :cond_dd
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid encoder limits"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 8
    :cond_e5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid recording profile"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_ee
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x3fe8000000000000L    # 0.75
        0x3fe5555555555555L    # 0.6666666666666666
        0x3fe0000000000000L    # 0.5
        0x3fd8000000000000L    # 0.375
        0x3fd0000000000000L    # 0.25
    .end array-data
.end method

###### Class com.dofamine.oxide.RecordingProfile.Limits (com.dofamine.oxide.RecordingProfile$Limits)
.class interface abstract Lcom/dofamine/oxide/RecordingProfile$Limits;
.super Ljava/lang/Object;
.source "RecordingProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/RecordingProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Limits"
.end annotation


# virtual methods
.method public abstract heightAlignment()I
.end method

.method public abstract maxBitrate()I
.end method

.method public abstract minBitrate()I
.end method

.method public abstract supports(III)Z
.end method

.method public abstract widthAlignment()I
.end method
