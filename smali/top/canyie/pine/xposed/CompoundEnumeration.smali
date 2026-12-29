###### Class top.canyie.pine.xposed.CompoundEnumeration (top.canyie.pine.xposed.CompoundEnumeration)
.class public Ltop/canyie/pine/xposed/CompoundEnumeration;
.super Ljava/lang/Object;
.source "CompoundEnumeration.java"

# interfaces
.implements Ljava/util/Enumeration;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Enumeration<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private enums:[Ljava/util/Enumeration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Enumeration<",
            "TE;>;"
        }
    .end annotation
.end field

.field private index:I


# direct methods
.method public constructor <init>([Ljava/util/Enumeration;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/Enumeration<",
            "TE;>;)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Ltop/canyie/pine/xposed/CompoundEnumeration;->index:I

    .line 41
    iput-object p1, p0, Ltop/canyie/pine/xposed/CompoundEnumeration;->enums:[Ljava/util/Enumeration;

    return-void
.end method

.method private next()Z
    .registers 5

    .line 45
    :goto_0
    iget v0, p0, Ltop/canyie/pine/xposed/CompoundEnumeration;->index:I

    iget-object v1, p0, Ltop/canyie/pine/xposed/CompoundEnumeration;->enums:[Ljava/util/Enumeration;

    array-length v2, v1

    if-ge v0, v2, :cond_1b

    .line 46
    aget-object v2, v1, v0

    const/4 v3, 0x1

    if-eqz v2, :cond_15

    aget-object v0, v1, v0

    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_15

    return v3

    .line 49
    :cond_15
    iget v0, p0, Ltop/canyie/pine/xposed/CompoundEnumeration;->index:I

    add-int/2addr v0, v3

    iput v0, p0, Ltop/canyie/pine/xposed/CompoundEnumeration;->index:I

    goto :goto_0

    :cond_1b
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public hasMoreElements()Z
    .registers 2

    .line 55
    invoke-direct {p0}, Ltop/canyie/pine/xposed/CompoundEnumeration;->next()Z

    move-result v0

    return v0
.end method

.method public nextElement()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ltop/canyie/pine/xposed/CompoundEnumeration;->next()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 62
    iget-object v0, p0, Ltop/canyie/pine/xposed/CompoundEnumeration;->enums:[Ljava/util/Enumeration;

    iget v1, p0, Ltop/canyie/pine/xposed/CompoundEnumeration;->index:I

    aget-object v0, v0, v1

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 60
    :cond_11
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
