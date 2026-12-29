###### Class com.dofamine.oxide.BrandFonts (com.dofamine.oxide.BrandFonts)
.class final Lcom/dofamine/oxide/BrandFonts;
.super Ljava/lang/Object;
.source "BrandFonts.java"


# static fields
.field private static final cache:[Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 5
    const/4 v0, 0x3

    new-array v0, v0, [Landroid/graphics/Typeface;

    sput-object v0, Lcom/dofamine/oxide/BrandFonts;->cache:[Landroid/graphics/Typeface;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bold(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 11
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/dofamine/oxide/BrandFonts;->get(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method static display(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 12
    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/dofamine/oxide/BrandFonts;->get(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized get(Landroid/content/Context;I)Landroid/graphics/Typeface;
    .registers 8

    const-class v0, Lcom/dofamine/oxide/BrandFonts;

    monitor-enter v0

    .line 7
    :try_start_3
    sget-object v1, Lcom/dofamine/oxide/BrandFonts;->cache:[Landroid/graphics/Typeface;

    aget-object v1, v1, p1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_4b

    if-nez v1, :cond_45

    :try_start_9
    sget-object v1, Lcom/dofamine/oxide/BrandFonts;->cache:[Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fonts/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "DejaVuSans.ttf"

    const-string v4, "DejaVuSans-Bold.ttf"

    const-string v5, "DejaVuSans-ExtraLight.ttf"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    aput-object p0, v1, p1
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_34} :catch_35
    .catchall {:try_start_9 .. :try_end_34} :catchall_4b

    goto :goto_45

    :catch_35
    move-exception p0

    :try_start_36
    sget-object p0, Lcom/dofamine/oxide/BrandFonts;->cache:[Landroid/graphics/Typeface;

    const-string v1, "sans-serif"

    const/4 v2, 0x1

    if-ne p1, v2, :cond_3e

    goto :goto_3f

    :cond_3e
    const/4 v2, 0x0

    :goto_3f
    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    aput-object v1, p0, p1

    .line 8
    :cond_45
    :goto_45
    sget-object p0, Lcom/dofamine/oxide/BrandFonts;->cache:[Landroid/graphics/Typeface;

    aget-object p0, p0, p1
    :try_end_49
    .catchall {:try_start_36 .. :try_end_49} :catchall_4b

    monitor-exit v0

    return-object p0

    .line 6
    :catchall_4b
    move-exception p0

    :try_start_4c
    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_4b

    throw p0
.end method

.method static regular(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 10
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/dofamine/oxide/BrandFonts;->get(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method
