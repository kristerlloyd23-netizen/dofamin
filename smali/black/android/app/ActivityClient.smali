###### Class black.android.app.ActivityClient (black.android.app.ActivityClient)
.class public interface abstract Lblack/android/app/ActivityClient;
.super Ljava/lang/Object;
.source "ActivityClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lblack/android/app/ActivityClient$ActivityClientControllerSingleton;
    }
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.app.ActivityClient"
.end annotation


# virtual methods
.method public abstract INTERFACE_SINGLETON()Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BField;
    .end annotation
.end method

.method public abstract getActivityClientController()Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BStaticMethod;
    .end annotation
.end method

.method public abstract getInstance()Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BStaticMethod;
    .end annotation
.end method

.method public abstract setActivityClientController(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BStaticMethod;
    .end annotation
.end method

###### Class black.android.app.ActivityClient.ActivityClientControllerSingleton (black.android.app.ActivityClient$ActivityClientControllerSingleton)
.class public interface abstract Lblack/android/app/ActivityClient$ActivityClientControllerSingleton;
.super Ljava/lang/Object;
.source "ActivityClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lblack/android/app/ActivityClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ActivityClientControllerSingleton"
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.app.ActivityClient$ActivityClientControllerSingleton"
.end annotation


# virtual methods
.method public abstract mKnownInstance()Landroid/os/IInterface;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BField;
    .end annotation
.end method
