###### Class de.robv.android.xposed.callbacks.XC_InitPackageResources (de.robv.android.xposed.callbacks.XC_InitPackageResources)
.class public abstract Lde/robv/android/xposed/callbacks/XC_InitPackageResources;
.super Lde/robv/android/xposed/callbacks/XCallback;
.source "XC_InitPackageResources.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedHookInitPackageResources;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Lde/robv/android/xposed/callbacks/XCallback;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 29
    invoke-direct {p0, p1}, Lde/robv/android/xposed/callbacks/XCallback;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected call(Lde/robv/android/xposed/callbacks/XCallback$Param;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 54
    instance-of v0, p1, Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;

    if-eqz v0, :cond_9

    .line 55
    check-cast p1, Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;

    invoke-virtual {p0, p1}, Lde/robv/android/xposed/callbacks/XC_InitPackageResources;->handleInitPackageResources(Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;)V

    :cond_9
    return-void
.end method

###### Class de.robv.android.xposed.callbacks.XC_InitPackageResources.InitPackageResourcesParam (de.robv.android.xposed.callbacks.XC_InitPackageResources$InitPackageResourcesParam)
.class public final Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;
.super Lde/robv/android/xposed/callbacks/XCallback$Param;
.source "XC_InitPackageResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/robv/android/xposed/callbacks/XC_InitPackageResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InitPackageResourcesParam"
.end annotation


# instance fields
.field public packageName:Ljava/lang/String;

.field public res:Landroid/content/res/XResources;


# direct methods
.method public constructor <init>(Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet<",
            "Lde/robv/android/xposed/callbacks/XC_InitPackageResources;",
            ">;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1}, Lde/robv/android/xposed/callbacks/XCallback$Param;-><init>(Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V

    return-void
.end method
