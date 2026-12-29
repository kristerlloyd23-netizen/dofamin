###### Class de.robv.android.xposed.callbacks.XC_LayoutInflated (de.robv.android.xposed.callbacks.XC_LayoutInflated)
.class public abstract Lde/robv/android/xposed/callbacks/XC_LayoutInflated;
.super Lde/robv/android/xposed/callbacks/XCallback;
.source "XC_LayoutInflated.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;,
        Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;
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

    .line 28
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

    .line 56
    instance-of v0, p1, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;

    if-eqz v0, :cond_9

    .line 57
    check-cast p1, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;

    invoke-virtual {p0, p1}, Lde/robv/android/xposed/callbacks/XC_LayoutInflated;->handleLayoutInflated(Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;)V

    :cond_9
    return-void
.end method

.method public abstract handleLayoutInflated(Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method

###### Class de.robv.android.xposed.callbacks.XC_LayoutInflated.LayoutInflatedParam (de.robv.android.xposed.callbacks.XC_LayoutInflated$LayoutInflatedParam)
.class public final Lde/robv/android/xposed/callbacks/XC_LayoutInflated$LayoutInflatedParam;
.super Lde/robv/android/xposed/callbacks/XCallback$Param;
.source "XC_LayoutInflated.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/robv/android/xposed/callbacks/XC_LayoutInflated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LayoutInflatedParam"
.end annotation


# instance fields
.field public res:Landroid/content/res/XResources;

.field public resNames:Landroid/content/res/XResources$ResourceNames;

.field public variant:Ljava/lang/String;

.field public view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet<",
            "Lde/robv/android/xposed/callbacks/XC_LayoutInflated;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1}, Lde/robv/android/xposed/callbacks/XCallback$Param;-><init>(Lde/robv/android/xposed/XposedBridge$CopyOnWriteSortedSet;)V

    return-void
.end method

###### Class de.robv.android.xposed.callbacks.XC_LayoutInflated.Unhook (de.robv.android.xposed.callbacks.XC_LayoutInflated$Unhook)
.class public Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;
.super Ljava/lang/Object;
.source "XC_LayoutInflated.java"

# interfaces
.implements Lde/robv/android/xposed/callbacks/IXUnhook;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/robv/android/xposed/callbacks/XC_LayoutInflated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Unhook"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/robv/android/xposed/callbacks/IXUnhook<",
        "Lde/robv/android/xposed/callbacks/XC_LayoutInflated;",
        ">;"
    }
.end annotation


# instance fields
.field private final id:I

.field private final resDir:Ljava/lang/String;

.field final synthetic this$0:Lde/robv/android/xposed/callbacks/XC_LayoutInflated;


# direct methods
.method public constructor <init>(Lde/robv/android/xposed/callbacks/XC_LayoutInflated;Ljava/lang/String;I)V
    .registers 4

    .line 76
    iput-object p1, p0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->this$0:Lde/robv/android/xposed/callbacks/XC_LayoutInflated;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p2, p0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->resDir:Ljava/lang/String;

    .line 78
    iput p3, p0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->id:I

    return-void
.end method


# virtual methods
.method public getCallback()Lde/robv/android/xposed/callbacks/XC_LayoutInflated;
    .registers 2

    .line 90
    iget-object v0, p0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->this$0:Lde/robv/android/xposed/callbacks/XC_LayoutInflated;

    return-object v0
.end method

.method public bridge synthetic getCallback()Ljava/lang/Object;
    .registers 2

    .line 71
    invoke-virtual {p0}, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->getCallback()Lde/robv/android/xposed/callbacks/XC_LayoutInflated;

    move-result-object v0

    return-object v0
.end method

.method public getId()I
    .registers 2

    .line 85
    iget v0, p0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->id:I

    return v0
.end method

.method public unhook()V
    .registers 4

    .line 95
    iget-object v0, p0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->resDir:Ljava/lang/String;

    iget v1, p0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->id:I

    iget-object v2, p0, Lde/robv/android/xposed/callbacks/XC_LayoutInflated$Unhook;->this$0:Lde/robv/android/xposed/callbacks/XC_LayoutInflated;

    invoke-static {v0, v1, v2}, Landroid/content/res/XResources;->unhookLayout(Ljava/lang/String;ILde/robv/android/xposed/callbacks/XC_LayoutInflated;)V

    return-void
.end method
