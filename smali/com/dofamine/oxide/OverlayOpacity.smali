###### Class com.dofamine.oxide.OverlayOpacity (com.dofamine.oxide.OverlayOpacity)
.class final Lcom/dofamine/oxide/OverlayOpacity;
.super Ljava/lang/Object;
.source "OverlayOpacity.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static renderAlpha(F)F
    .registers 3

    .line 4
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1b

    cmpg-float v0, p0, v1

    if-gtz v0, :cond_c

    goto :goto_1b

    :cond_c
    const v0, 0x3d4ccccd    # 0.05f

    sub-float/2addr p0, v0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x3f400000    # 0.75f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    :cond_1b
    :goto_1b
    return v1
.end method
