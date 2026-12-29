###### Class org.osmdroid.util.MapTileAreaList (org.osmdroid.util.MapTileAreaList)
.class public Lorg/osmdroid/util/MapTileAreaList;
.super Ljava/lang/Object;
.source "MapTileAreaList.java"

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
.field private final mList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/osmdroid/util/MapTileArea;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/osmdroid/util/MapTileAreaList;->mList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lorg/osmdroid/util/MapTileAreaList;)Ljava/util/List;
    .registers 1

    .line 14
    iget-object p0, p0, Lorg/osmdroid/util/MapTileAreaList;->mList:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public contains(J)Z
    .registers 5

    .line 72
    iget-object v0, p0, Lorg/osmdroid/util/MapTileAreaList;->mList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/osmdroid/util/MapTileArea;

    .line 73
    invoke-virtual {v1, p1, p2}, Lorg/osmdroid/util/MapTileArea;->contains(J)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public getList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/osmdroid/util/MapTileArea;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lorg/osmdroid/util/MapTileAreaList;->mList:Ljava/util/List;

    return-object v0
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

    .line 33
    new-instance v0, Lorg/osmdroid/util/MapTileAreaList$1;

    invoke-direct {v0, p0}, Lorg/osmdroid/util/MapTileAreaList$1;-><init>(Lorg/osmdroid/util/MapTileAreaList;)V

    return-object v0
.end method

.method public size()I
    .registers 4

    .line 25
    iget-object v0, p0, Lorg/osmdroid/util/MapTileAreaList;->mList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/osmdroid/util/MapTileArea;

    .line 26
    invoke-virtual {v2}, Lorg/osmdroid/util/MapTileArea;->size()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_7

    :cond_19
    return v1
.end method

###### Class org.osmdroid.util.MapTileAreaList.AnonymousClass1 (org.osmdroid.util.MapTileAreaList$1)
.class Lorg/osmdroid/util/MapTileAreaList$1;
.super Ljava/lang/Object;
.source "MapTileAreaList.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/osmdroid/util/MapTileAreaList;->iterator()Ljava/util/Iterator;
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
.field private mCurrent:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mIndex:I

.field final synthetic this$0:Lorg/osmdroid/util/MapTileAreaList;


# direct methods
.method constructor <init>(Lorg/osmdroid/util/MapTileAreaList;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lorg/osmdroid/util/MapTileAreaList$1;->this$0:Lorg/osmdroid/util/MapTileAreaList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getCurrent()Ljava/util/Iterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lorg/osmdroid/util/MapTileAreaList$1;->mCurrent:Ljava/util/Iterator;

    if-eqz v0, :cond_5

    return-object v0

    .line 62
    :cond_5
    iget v0, p0, Lorg/osmdroid/util/MapTileAreaList$1;->mIndex:I

    iget-object v1, p0, Lorg/osmdroid/util/MapTileAreaList$1;->this$0:Lorg/osmdroid/util/MapTileAreaList;

    invoke-static {v1}, Lorg/osmdroid/util/MapTileAreaList;->access$000(Lorg/osmdroid/util/MapTileAreaList;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2c

    .line 63
    iget-object v0, p0, Lorg/osmdroid/util/MapTileAreaList$1;->this$0:Lorg/osmdroid/util/MapTileAreaList;

    invoke-static {v0}, Lorg/osmdroid/util/MapTileAreaList;->access$000(Lorg/osmdroid/util/MapTileAreaList;)Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lorg/osmdroid/util/MapTileAreaList$1;->mIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/osmdroid/util/MapTileAreaList$1;->mIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/osmdroid/util/MapTileArea;

    invoke-virtual {v0}, Lorg/osmdroid/util/MapTileArea;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lorg/osmdroid/util/MapTileAreaList$1;->mCurrent:Ljava/util/Iterator;

    return-object v0

    :cond_2c
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 40
    invoke-direct {p0}, Lorg/osmdroid/util/MapTileAreaList$1;->getCurrent()Ljava/util/Iterator;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 41
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public next()Ljava/lang/Long;
    .registers 4

    .line 46
    invoke-direct {p0}, Lorg/osmdroid/util/MapTileAreaList$1;->getCurrent()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 47
    invoke-direct {p0}, Lorg/osmdroid/util/MapTileAreaList$1;->getCurrent()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1b

    const/4 v2, 0x0

    .line 48
    iput-object v2, p0, Lorg/osmdroid/util/MapTileAreaList$1;->mCurrent:Ljava/util/Iterator;

    .line 50
    :cond_1b
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 33
    invoke-virtual {p0}, Lorg/osmdroid/util/MapTileAreaList$1;->next()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 2

    .line 55
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
