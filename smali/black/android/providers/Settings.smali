###### Class black.android.providers.Settings (black.android.providers.Settings)
.class public interface abstract Lblack/android/providers/Settings;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lblack/android/providers/Settings$Global;,
        Lblack/android/providers/Settings$NameValueCache;,
        Lblack/android/providers/Settings$NameValueCacheOreo;,
        Lblack/android/providers/Settings$ContentProviderHolder;,
        Lblack/android/providers/Settings$Secure;,
        Lblack/android/providers/Settings$System;
    }
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.provider.Settings"
.end annotation

###### Class black.android.providers.Settings.ContentProviderHolder (black.android.providers.Settings$ContentProviderHolder)
.class public interface abstract Lblack/android/providers/Settings$ContentProviderHolder;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lblack/android/providers/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ContentProviderHolder"
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.provider.Settings$ContentProviderHolder"
.end annotation


# virtual methods
.method public abstract mContentProvider()Landroid/os/IInterface;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BField;
    .end annotation
.end method

###### Class black.android.providers.Settings.Global (black.android.providers.Settings$Global)
.class public interface abstract Lblack/android/providers/Settings$Global;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lblack/android/providers/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Global"
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.provider.Settings$Global"
.end annotation


# virtual methods
.method public abstract sNameValueCache()Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BStaticField;
    .end annotation
.end method

###### Class black.android.providers.Settings.NameValueCache (black.android.providers.Settings$NameValueCache)
.class public interface abstract Lblack/android/providers/Settings$NameValueCache;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lblack/android/providers/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "NameValueCache"
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.provider.Settings$NameValueCache"
.end annotation


# virtual methods
.method public abstract mContentProvider()Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BField;
    .end annotation
.end method

###### Class black.android.providers.Settings.NameValueCacheOreo (black.android.providers.Settings$NameValueCacheOreo)
.class public interface abstract Lblack/android/providers/Settings$NameValueCacheOreo;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lblack/android/providers/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "NameValueCacheOreo"
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.provider.Settings$NameValueCache"
.end annotation


# virtual methods
.method public abstract mProviderHolder()Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BField;
    .end annotation
.end method

###### Class black.android.providers.Settings.Secure (black.android.providers.Settings$Secure)
.class public interface abstract Lblack/android/providers/Settings$Secure;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lblack/android/providers/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Secure"
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.provider.Settings$Secure"
.end annotation


# virtual methods
.method public abstract sNameValueCache()Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BStaticField;
    .end annotation
.end method

###### Class black.android.providers.Settings.System (black.android.providers.Settings$System)
.class public interface abstract Lblack/android/providers/Settings$System;
.super Ljava/lang/Object;
.source "Settings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lblack/android/providers/Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "System"
.end annotation

.annotation runtime Ltop/niunaijun/blackreflection/annotation/BClassName;
    value = "android.provider.Settings$System"
.end annotation


# virtual methods
.method public abstract sNameValueCache()Ljava/lang/Object;
    .annotation runtime Ltop/niunaijun/blackreflection/annotation/BStaticField;
    .end annotation
.end method
