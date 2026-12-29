###### Class de.robv.android.xposed.IXposedHookInitPackageResources (de.robv.android.xposed.IXposedHookInitPackageResources)
.class public interface abstract Lde/robv/android/xposed/IXposedHookInitPackageResources;
.super Ljava/lang/Object;
.source "IXposedHookInitPackageResources.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedMod;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/robv/android/xposed/IXposedHookInitPackageResources$Wrapper;
    }
.end annotation


# virtual methods
.method public abstract handleInitPackageResources(Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method

###### Class de.robv.android.xposed.IXposedHookInitPackageResources.Wrapper (de.robv.android.xposed.IXposedHookInitPackageResources$Wrapper)
.class public final Lde/robv/android/xposed/IXposedHookInitPackageResources$Wrapper;
.super Lde/robv/android/xposed/callbacks/XC_InitPackageResources;
.source "IXposedHookInitPackageResources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/robv/android/xposed/IXposedHookInitPackageResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Wrapper"
.end annotation


# instance fields
.field private final instance:Lde/robv/android/xposed/IXposedHookInitPackageResources;


# direct methods
.method public constructor <init>(Lde/robv/android/xposed/IXposedHookInitPackageResources;)V
    .registers 2

    .line 28
    invoke-direct {p0}, Lde/robv/android/xposed/callbacks/XC_InitPackageResources;-><init>()V

    .line 29
    iput-object p1, p0, Lde/robv/android/xposed/IXposedHookInitPackageResources$Wrapper;->instance:Lde/robv/android/xposed/IXposedHookInitPackageResources;

    return-void
.end method


# virtual methods
.method public handleInitPackageResources(Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lde/robv/android/xposed/IXposedHookInitPackageResources$Wrapper;->instance:Lde/robv/android/xposed/IXposedHookInitPackageResources;

    invoke-interface {v0, p1}, Lde/robv/android/xposed/IXposedHookInitPackageResources;->handleInitPackageResources(Lde/robv/android/xposed/callbacks/XC_InitPackageResources$InitPackageResourcesParam;)V

    return-void
.end method
