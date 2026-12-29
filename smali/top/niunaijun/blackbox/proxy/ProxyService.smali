###### Class top.niunaijun.blackbox.proxy.ProxyService (top.niunaijun.blackbox.proxy.ProxyService)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService;
.super Landroid/app/Service;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/proxy/ProxyService$P49;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P48;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P47;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P46;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P45;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P44;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P43;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P42;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P41;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P40;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P39;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P38;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P37;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P36;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P35;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P34;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P33;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P32;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P31;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P30;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P29;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P28;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P27;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P26;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P25;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P24;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P23;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P22;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P21;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P20;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P19;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P18;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P17;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P16;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P15;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P14;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P13;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P12;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P11;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P10;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P9;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P8;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P7;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P6;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P5;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P4;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P3;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P2;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P1;,
        Ltop/niunaijun/blackbox/proxy/ProxyService$P0;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "StubService"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private showNotification()V
    .registers 5

    .line 69
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".blackbox_proxy"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x2

    .line 70
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 71
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isOreo()Z

    move-result v1

    if-eqz v1, :cond_38

    .line 72
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getHostPkg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Ltop/niunaijun/blackbox/proxy/ProxyService;->startForeground(ILandroid/app/Notification;)V

    :cond_38
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    .line 29
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 46
    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 47
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 40
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 41
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->onDestroy()V

    return-void
.end method

.method public onLowMemory()V
    .registers 2

    .line 52
    invoke-super {p0}, Landroid/app/Service;->onLowMemory()V

    .line 53
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->onLowMemory()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 5

    .line 34
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->onStartCommand(Landroid/content/Intent;II)I

    const/4 p1, 0x2

    return p1
.end method

.method public onTrimMemory(I)V
    .registers 3

    .line 58
    invoke-super {p0, p1}, Landroid/app/Service;->onTrimMemory(I)V

    .line 59
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->onTrimMemory(I)V

    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .registers 3

    .line 64
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppServiceDispatcher;->onUnbind(Landroid/content/Intent;)Z

    const/4 p1, 0x0

    return p1
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P0 (top.niunaijun.blackbox.proxy.ProxyService$P0)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P0;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P0"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P1 (top.niunaijun.blackbox.proxy.ProxyService$P1)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P1;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P1"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 80
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P10 (top.niunaijun.blackbox.proxy.ProxyService$P10)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P10;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P10"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 116
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P11 (top.niunaijun.blackbox.proxy.ProxyService$P11)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P11;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P11"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 120
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P12 (top.niunaijun.blackbox.proxy.ProxyService$P12)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P12;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P12"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 124
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P13 (top.niunaijun.blackbox.proxy.ProxyService$P13)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P13;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P13"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 128
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P14 (top.niunaijun.blackbox.proxy.ProxyService$P14)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P14;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P14"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 132
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P15 (top.niunaijun.blackbox.proxy.ProxyService$P15)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P15;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P15"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 136
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P16 (top.niunaijun.blackbox.proxy.ProxyService$P16)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P16;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P16"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 140
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P17 (top.niunaijun.blackbox.proxy.ProxyService$P17)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P17;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P17"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 144
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P18 (top.niunaijun.blackbox.proxy.ProxyService$P18)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P18;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P18"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 148
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P19 (top.niunaijun.blackbox.proxy.ProxyService$P19)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P19;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P19"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 152
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P2 (top.niunaijun.blackbox.proxy.ProxyService$P2)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P2;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P2"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 84
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P20 (top.niunaijun.blackbox.proxy.ProxyService$P20)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P20;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P20"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 156
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P21 (top.niunaijun.blackbox.proxy.ProxyService$P21)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P21;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P21"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 160
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P22 (top.niunaijun.blackbox.proxy.ProxyService$P22)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P22;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P22"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 164
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P23 (top.niunaijun.blackbox.proxy.ProxyService$P23)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P23;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P23"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 168
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P24 (top.niunaijun.blackbox.proxy.ProxyService$P24)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P24;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P24"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 172
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P25 (top.niunaijun.blackbox.proxy.ProxyService$P25)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P25;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P25"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 176
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P26 (top.niunaijun.blackbox.proxy.ProxyService$P26)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P26;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P26"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 180
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P27 (top.niunaijun.blackbox.proxy.ProxyService$P27)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P27;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P27"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 184
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P28 (top.niunaijun.blackbox.proxy.ProxyService$P28)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P28;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P28"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 188
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P29 (top.niunaijun.blackbox.proxy.ProxyService$P29)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P29;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P29"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 192
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P3 (top.niunaijun.blackbox.proxy.ProxyService$P3)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P3;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P3"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P30 (top.niunaijun.blackbox.proxy.ProxyService$P30)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P30;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P30"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 196
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P31 (top.niunaijun.blackbox.proxy.ProxyService$P31)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P31;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P31"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 200
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P32 (top.niunaijun.blackbox.proxy.ProxyService$P32)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P32;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P32"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 204
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P33 (top.niunaijun.blackbox.proxy.ProxyService$P33)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P33;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P33"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 208
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P34 (top.niunaijun.blackbox.proxy.ProxyService$P34)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P34;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P34"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 212
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P35 (top.niunaijun.blackbox.proxy.ProxyService$P35)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P35;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P35"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 216
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P36 (top.niunaijun.blackbox.proxy.ProxyService$P36)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P36;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P36"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 220
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P37 (top.niunaijun.blackbox.proxy.ProxyService$P37)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P37;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P37"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 224
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P38 (top.niunaijun.blackbox.proxy.ProxyService$P38)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P38;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P38"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 228
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P39 (top.niunaijun.blackbox.proxy.ProxyService$P39)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P39;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P39"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 232
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P4 (top.niunaijun.blackbox.proxy.ProxyService$P4)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P4;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P4"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 92
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P40 (top.niunaijun.blackbox.proxy.ProxyService$P40)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P40;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P40"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 236
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P41 (top.niunaijun.blackbox.proxy.ProxyService$P41)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P41;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P41"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 240
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P42 (top.niunaijun.blackbox.proxy.ProxyService$P42)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P42;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P42"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 244
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P43 (top.niunaijun.blackbox.proxy.ProxyService$P43)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P43;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P43"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 248
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P44 (top.niunaijun.blackbox.proxy.ProxyService$P44)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P44;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P44"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 252
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P45 (top.niunaijun.blackbox.proxy.ProxyService$P45)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P45;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P45"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 256
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P46 (top.niunaijun.blackbox.proxy.ProxyService$P46)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P46;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P46"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 260
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P47 (top.niunaijun.blackbox.proxy.ProxyService$P47)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P47;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P47"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 264
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P48 (top.niunaijun.blackbox.proxy.ProxyService$P48)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P48;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P48"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 268
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P49 (top.niunaijun.blackbox.proxy.ProxyService$P49)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P49;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P49"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 272
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P5 (top.niunaijun.blackbox.proxy.ProxyService$P5)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P5;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P5"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 96
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P6 (top.niunaijun.blackbox.proxy.ProxyService$P6)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P6;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P6"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 100
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P7 (top.niunaijun.blackbox.proxy.ProxyService$P7)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P7;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P7"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 104
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P8 (top.niunaijun.blackbox.proxy.ProxyService$P8)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P8;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P8"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 108
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyService.P9 (top.niunaijun.blackbox.proxy.ProxyService$P9)
.class public Ltop/niunaijun/blackbox/proxy/ProxyService$P9;
.super Ltop/niunaijun/blackbox/proxy/ProxyService;
.source "ProxyService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P9"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 112
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyService;-><init>()V

    return-void
.end method
