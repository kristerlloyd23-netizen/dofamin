###### Class org.osmdroid.util.MapTileArea (org.osmdroid.util.MapTileArea)
.class public Lorg/osmdroid/util/MapTileArea;
.super Ljava/lang/Object;
.source "MapTileArea.java"

# interfaces
.implements Lorg/osmdroid/util/MapTileContainer;
.implements Lorg/osmdroid/util/IterableWithSize;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/osmdroid/util/MapTileContainer;",
        "Lorg/osmdroid/util/IterableWithSize<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field private mHeight:I

.field private mLeft:I

.field private mMapTileUpperBound:I

.field private mTop:I

.field private mWidth:I

.field private mZoom:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/osmdroid/util/MapTileArea;)I
    .registers 1

    .line 14
    iget p0, p0, Lorg/osmdroid/util/MapTileArea;->mLeft:I

    return p0
.end method

.method static synthetic access$100(Lorg/osmdroid/util/MapTileArea;)I
    .registers 1

    .line 14
    iget p0, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    return p0
.end method

.method static synthetic access$200(Lorg/osmdroid/util/MapTileArea;)I
    .registers 1

    .line 14
    iget p0, p0, Lorg/osmdroid/util/MapTileArea;->mTop:I

    return p0
.end method

.method static synthetic access$300(Lorg/osmdroid/util/MapTileArea;)I
    .registers 1

    .line 14
    iget p0, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    return p0
.end method

.method static synthetic access$400(Lorg/osmdroid/util/MapTileArea;)I
    .registers 1

    .line 14
    iget p0, p0, Lorg/osmdroid/util/MapTileArea;->mZoom:I

    return p0
.end method

.method private cleanValue(I)I
    .registers 3

    :goto_0
    if-gez p1, :cond_6

    .line 141
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    add-int/2addr p1, v0

    goto :goto_0

    .line 143
    :cond_6
    :goto_6
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    if-lt p1, v0, :cond_c

    sub-int/2addr p1, v0

    goto :goto_6

    :cond_c
    return p1
.end method

.method private computeSize(II)I
    .registers 4

    :goto_0
    if-le p1, p2, :cond_6

    .line 151
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    add-int/2addr p2, v0

    goto :goto_0

    .line 153
    :cond_6
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    sub-int/2addr p2, p1

    add-int/lit8 p2, p2, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private contains(III)Z
    .registers 5

    :goto_0
    if-ge p1, p2, :cond_6

    .line 134
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    add-int/2addr p1, v0

    goto :goto_0

    :cond_6
    add-int/2addr p2, p3

    if-ge p1, p2, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return p1
.end method


# virtual methods
.method public contains(J)Z
    .registers 7

    .line 123
    invoke-static {p1, p2}, Lorg/osmdroid/util/MapTileIndex;->getZoom(J)I

    move-result v0

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mZoom:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_a

    return v2

    .line 126
    :cond_a
    invoke-static {p1, p2}, Lorg/osmdroid/util/MapTileIndex;->getX(J)I

    move-result v0

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mLeft:I

    iget v3, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    invoke-direct {p0, v0, v1, v3}, Lorg/osmdroid/util/MapTileArea;->contains(III)Z

    move-result v0

    if-nez v0, :cond_19

    return v2

    .line 129
    :cond_19
    invoke-static {p1, p2}, Lorg/osmdroid/util/MapTileIndex;->getY(J)I

    move-result p1

    iget p2, p0, Lorg/osmdroid/util/MapTileArea;->mTop:I

    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mHeight:I

    invoke-direct {p0, p1, p2, v0}, Lorg/osmdroid/util/MapTileArea;->contains(III)Z

    move-result p1

    return p1
.end method

.method public getBottom()I
    .registers 3

    .line 78
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mTop:I

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mHeight:I

    add-int/2addr v0, v1

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    rem-int/2addr v0, v1

    return v0
.end method

.method public getHeight()I
    .registers 2

    .line 70
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mHeight:I

    return v0
.end method

.method public getLeft()I
    .registers 2

    .line 58
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mLeft:I

    return v0
.end method

.method public getRight()I
    .registers 3

    .line 74
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mLeft:I

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    add-int/2addr v0, v1

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    rem-int/2addr v0, v1

    return v0
.end method

.method public getTop()I
    .registers 2

    .line 62
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mTop:I

    return v0
.end method

.method public getWidth()I
    .registers 2

    .line 66
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    return v0
.end method

.method public getZoom()I
    .registers 2

    .line 54
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mZoom:I

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 88
    new-instance v0, Lorg/osmdroid/util/MapTileArea$1;

    invoke-direct {v0, p0}, Lorg/osmdroid/util/MapTileArea$1;-><init>(Lorg/osmdroid/util/MapTileArea;)V

    return-object v0
.end method

.method public reset()Lorg/osmdroid/util/MapTileArea;
    .registers 2

    const/4 v0, 0x0

    .line 49
    iput v0, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    return-object p0
.end method

.method public set(IIIII)Lorg/osmdroid/util/MapTileArea;
    .registers 7

    .line 24
    iput p1, p0, Lorg/osmdroid/util/MapTileArea;->mZoom:I

    const/4 v0, 0x1

    shl-int p1, v0, p1

    .line 25
    iput p1, p0, Lorg/osmdroid/util/MapTileArea;->mMapTileUpperBound:I

    .line 26
    invoke-direct {p0, p2, p4}, Lorg/osmdroid/util/MapTileArea;->computeSize(II)I

    move-result p1

    iput p1, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    .line 27
    invoke-direct {p0, p3, p5}, Lorg/osmdroid/util/MapTileArea;->computeSize(II)I

    move-result p1

    iput p1, p0, Lorg/osmdroid/util/MapTileArea;->mHeight:I

    .line 28
    invoke-direct {p0, p2}, Lorg/osmdroid/util/MapTileArea;->cleanValue(I)I

    move-result p1

    iput p1, p0, Lorg/osmdroid/util/MapTileArea;->mLeft:I

    .line 29
    invoke-direct {p0, p3}, Lorg/osmdroid/util/MapTileArea;->cleanValue(I)I

    move-result p1

    iput p1, p0, Lorg/osmdroid/util/MapTileArea;->mTop:I

    return-object p0
.end method

.method public set(ILandroid/graphics/Rect;)Lorg/osmdroid/util/MapTileArea;
    .registers 9

    .line 34
    iget v2, p2, Landroid/graphics/Rect;->left:I

    iget v3, p2, Landroid/graphics/Rect;->top:I

    iget v4, p2, Landroid/graphics/Rect;->right:I

    iget v5, p2, Landroid/graphics/Rect;->bottom:I

    move-object v0, p0

    move v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/osmdroid/util/MapTileArea;->set(IIIII)Lorg/osmdroid/util/MapTileArea;

    move-result-object p1

    return-object p1
.end method

.method public set(Lorg/osmdroid/util/MapTileArea;)Lorg/osmdroid/util/MapTileArea;
    .registers 8

    .line 38
    invoke-virtual {p1}, Lorg/osmdroid/util/MapTileArea;->size()I

    move-result v0

    if-nez v0, :cond_b

    .line 39
    invoke-virtual {p0}, Lorg/osmdroid/util/MapTileArea;->reset()Lorg/osmdroid/util/MapTileArea;

    move-result-object p1

    return-object p1

    .line 41
    :cond_b
    iget v1, p1, Lorg/osmdroid/util/MapTileArea;->mZoom:I

    iget v2, p1, Lorg/osmdroid/util/MapTileArea;->mLeft:I

    iget v3, p1, Lorg/osmdroid/util/MapTileArea;->mTop:I

    invoke-virtual {p1}, Lorg/osmdroid/util/MapTileArea;->getRight()I

    move-result v4

    invoke-virtual {p1}, Lorg/osmdroid/util/MapTileArea;->getBottom()I

    move-result v5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lorg/osmdroid/util/MapTileArea;->set(IIIII)Lorg/osmdroid/util/MapTileArea;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .registers 3

    .line 83
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mHeight:I

    mul-int v0, v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 158
    iget v0, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    if-nez v0, :cond_7

    const-string v0, "MapTileArea:empty"

    return-object v0

    .line 161
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MapTileArea:zoom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mZoom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",left="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mLeft:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mTop:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/osmdroid/util/MapTileArea;->mHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.osmdroid.util.MapTileArea.AnonymousClass1 (org.osmdroid.util.MapTileArea$1)
.class Lorg/osmdroid/util/MapTileArea$1;
.super Ljava/lang/Object;
.source "MapTileArea.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/osmdroid/util/MapTileArea;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field private mIndex:I

.field final synthetic this$0:Lorg/osmdroid/util/MapTileArea;


# direct methods
.method constructor <init>(Lorg/osmdroid/util/MapTileArea;)V
    .registers 2

    .line 88
    iput-object p1, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 94
    iget v0, p0, Lorg/osmdroid/util/MapTileArea$1;->mIndex:I

    iget-object v1, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-virtual {v1}, Lorg/osmdroid/util/MapTileArea;->size()I

    move-result v1

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public next()Ljava/lang/Long;
    .registers 5

    .line 99
    invoke-virtual {p0}, Lorg/osmdroid/util/MapTileArea$1;->hasNext()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 102
    :cond_8
    iget-object v0, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v0}, Lorg/osmdroid/util/MapTileArea;->access$000(Lorg/osmdroid/util/MapTileArea;)I

    move-result v0

    iget v1, p0, Lorg/osmdroid/util/MapTileArea$1;->mIndex:I

    iget-object v2, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v2}, Lorg/osmdroid/util/MapTileArea;->access$100(Lorg/osmdroid/util/MapTileArea;)I

    move-result v2

    rem-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 103
    iget-object v1, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v1}, Lorg/osmdroid/util/MapTileArea;->access$200(Lorg/osmdroid/util/MapTileArea;)I

    move-result v1

    iget v2, p0, Lorg/osmdroid/util/MapTileArea$1;->mIndex:I

    iget-object v3, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v3}, Lorg/osmdroid/util/MapTileArea;->access$100(Lorg/osmdroid/util/MapTileArea;)I

    move-result v3

    div-int/2addr v2, v3

    add-int/2addr v1, v2

    .line 104
    iget v2, p0, Lorg/osmdroid/util/MapTileArea$1;->mIndex:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/osmdroid/util/MapTileArea$1;->mIndex:I

    .line 105
    :goto_2e
    iget-object v2, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v2}, Lorg/osmdroid/util/MapTileArea;->access$300(Lorg/osmdroid/util/MapTileArea;)I

    move-result v2

    if-lt v0, v2, :cond_3e

    .line 106
    iget-object v2, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v2}, Lorg/osmdroid/util/MapTileArea;->access$300(Lorg/osmdroid/util/MapTileArea;)I

    move-result v2

    sub-int/2addr v0, v2

    goto :goto_2e

    .line 108
    :cond_3e
    :goto_3e
    iget-object v2, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v2}, Lorg/osmdroid/util/MapTileArea;->access$300(Lorg/osmdroid/util/MapTileArea;)I

    move-result v2

    if-lt v1, v2, :cond_4e

    .line 109
    iget-object v2, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v2}, Lorg/osmdroid/util/MapTileArea;->access$300(Lorg/osmdroid/util/MapTileArea;)I

    move-result v2

    sub-int/2addr v1, v2

    goto :goto_3e

    .line 111
    :cond_4e
    iget-object v2, p0, Lorg/osmdroid/util/MapTileArea$1;->this$0:Lorg/osmdroid/util/MapTileArea;

    invoke-static {v2}, Lorg/osmdroid/util/MapTileArea;->access$400(Lorg/osmdroid/util/MapTileArea;)I

    move-result v2

    invoke-static {v2, v0, v1}, Lorg/osmdroid/util/MapTileIndex;->getTileIndex(III)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 88
    invoke-virtual {p0}, Lorg/osmdroid/util/MapTileArea$1;->next()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 2

    .line 116
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
