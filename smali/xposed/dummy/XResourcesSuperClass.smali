###### Class xposed.dummy.XResourcesSuperClass (xposed.dummy.XResourcesSuperClass)
.class public Lxposed/dummy/XResourcesSuperClass;
.super Landroid/content/res/Resources;
.source "XResourcesSuperClass.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 16
    invoke-direct {p0, v0, v0, v0}, Landroid/content/res/Resources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V

    .line 17
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
