###### Class android.content.res.XModuleResources (android.content.res.XModuleResources)
.class public Landroid/content/res/XModuleResources;
.super Landroid/content/res/Resources;
.source "XModuleResources.java"


# direct methods
.method private constructor <init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V
    .registers 4

    .line 17
    invoke-direct {p0, p1, p2, p3}, Landroid/content/res/Resources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V

    return-void
.end method

.method public static createInstance(Ljava/lang/String;Landroid/content/res/XResources;)Landroid/content/res/XModuleResources;
    .registers 5

    if-eqz p0, :cond_30

    .line 36
    new-instance v0, Landroid/content/res/AssetManager;

    invoke-direct {v0}, Landroid/content/res/AssetManager;-><init>()V

    .line 37
    invoke-static {v0}, Lblack/android/content/res/BRAssetManager;->get(Ljava/lang/Object;)Lblack/android/content/res/AssetManagerContext;

    move-result-object v1

    invoke-interface {v1, p0}, Lblack/android/content/res/AssetManagerContext;->addAssetPath(Ljava/lang/String;)Ljava/lang/Integer;

    if-eqz p1, :cond_26

    .line 41
    new-instance p1, Landroid/content/res/XModuleResources;

    .line 42
    invoke-static {v0}, Lblack/android/content/res/BRAssetManager;->get(Ljava/lang/Object;)Lblack/android/content/res/AssetManagerContext;

    move-result-object v1

    invoke-interface {v1}, Lblack/android/content/res/AssetManagerContext;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 43
    invoke-static {v0}, Lblack/android/content/res/BRAssetManager;->get(Ljava/lang/Object;)Lblack/android/content/res/AssetManagerContext;

    move-result-object v2

    invoke-interface {v2}, Lblack/android/content/res/AssetManagerContext;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {p1, v0, v1, v2}, Landroid/content/res/XModuleResources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V

    goto :goto_2c

    .line 45
    :cond_26
    new-instance p1, Landroid/content/res/XModuleResources;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, v1}, Landroid/content/res/XModuleResources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V

    .line 47
    :goto_2c
    invoke-static {p0, p1}, Landroid/app/AndroidAppHelper;->addActiveResource(Ljava/lang/String;Landroid/content/res/Resources;)V

    return-object p1

    .line 34
    :cond_30
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "path must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public fwd(I)Landroid/content/res/XResForwarder;
    .registers 3

    .line 55
    new-instance v0, Landroid/content/res/XResForwarder;

    invoke-direct {v0, p0, p1}, Landroid/content/res/XResForwarder;-><init>(Landroid/content/res/Resources;I)V

    return-object v0
.end method
