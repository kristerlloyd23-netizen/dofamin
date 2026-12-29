###### Class black.android.app.IApplicationThreadOreo (black.android.app.IApplicationThreadOreo)
.class public interface abstract Lblack/android/app/IApplicationThreadOreo;
.super Ljava/lang/Object;
.source "IApplicationThreadOreo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lblack/android/app/IApplicationThreadOreo$Stub;
    }
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.app.IApplicationThread"
.end annotation


# virtual methods
.method public abstract scheduleServiceArgs()V
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BMethod;
    .end annotation
.end method

###### Class black.android.app.IApplicationThreadOreo.Stub (black.android.app.IApplicationThreadOreo$Stub)
.class public interface abstract Lblack/android/app/IApplicationThreadOreo$Stub;
.super Ljava/lang/Object;
.source "IApplicationThreadOreo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lblack/android/app/IApplicationThreadOreo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Stub"
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.app.IApplicationThread$Stub"
.end annotation


# virtual methods
.method public abstract asInterface(Landroid/os/IBinder;)Landroid/os/IInterface;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BStaticMethod;
    .end annotation
.end method
