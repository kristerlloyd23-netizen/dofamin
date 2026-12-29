###### Class de.robv.android.xposed.IXposedHookZygoteInit (de.robv.android.xposed.IXposedHookZygoteInit)
.class public interface abstract Lde/robv/android/xposed/IXposedHookZygoteInit;
.super Ljava/lang/Object;
.source "IXposedHookZygoteInit.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedMod;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;
    }
.end annotation


# virtual methods
.method public abstract initZygote(Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method

###### Class de.robv.android.xposed.IXposedHookZygoteInit.StartupParam (de.robv.android.xposed.IXposedHookZygoteInit$StartupParam)
.class public final Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;
.super Ljava/lang/Object;
.source "IXposedHookZygoteInit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/robv/android/xposed/IXposedHookZygoteInit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StartupParam"
.end annotation


# instance fields
.field public modulePath:Ljava/lang/String;

.field public startsSystemServer:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
