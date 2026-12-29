###### Class top.niunaijun.blackbox.proxy.ProxyJobService (top.niunaijun.blackbox.proxy.ProxyJobService)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.super Landroid/app/job/JobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P49;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P48;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P47;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P46;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P45;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P44;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P43;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P42;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P41;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P40;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P39;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P38;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P37;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P36;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P35;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P34;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P33;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P32;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P31;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P30;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P29;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P28;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P27;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P26;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P25;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P24;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P23;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P22;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P21;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P20;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P19;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P18;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P17;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P16;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P15;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P14;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P13;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P12;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P11;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P10;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P9;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P8;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P7;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P6;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P5;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P4;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P3;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P2;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P1;,
        Ltop/niunaijun/blackbox/proxy/ProxyJobService$P0;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "StubJobService"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 44
    invoke-super {p0, p1}, Landroid/app/job/JobService;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 45
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 38
    invoke-super {p0}, Landroid/app/job/JobService;->onDestroy()V

    .line 39
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->onDestroy()V

    return-void
.end method

.method public onLowMemory()V
    .registers 2

    .line 50
    invoke-super {p0}, Landroid/app/job/JobService;->onLowMemory()V

    .line 51
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->onLowMemory()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 4

    const/4 p1, 0x2

    return p1
.end method

.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 3

    .line 23
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->onStartJob(Landroid/app/job/JobParameters;)Z

    move-result p1

    return p1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 3

    .line 28
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->onStopJob(Landroid/app/job/JobParameters;)Z

    move-result p1

    return p1
.end method

.method public onTrimMemory(I)V
    .registers 3

    .line 56
    invoke-super {p0, p1}, Landroid/app/job/JobService;->onTrimMemory(I)V

    .line 57
    invoke-static {}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->get()Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;

    move-result-object v0

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackbox/app/dispatcher/AppJobServiceDispatcher;->onTrimMemory(I)V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P0 (top.niunaijun.blackbox.proxy.ProxyJobService$P0)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P0;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P0"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P1 (top.niunaijun.blackbox.proxy.ProxyJobService$P1)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P1;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P1"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P10 (top.niunaijun.blackbox.proxy.ProxyJobService$P10)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P10;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P10"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 100
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P11 (top.niunaijun.blackbox.proxy.ProxyJobService$P11)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P11;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P11"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 104
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P12 (top.niunaijun.blackbox.proxy.ProxyJobService$P12)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P12;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P12"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 108
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P13 (top.niunaijun.blackbox.proxy.ProxyJobService$P13)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P13;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P13"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 112
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P14 (top.niunaijun.blackbox.proxy.ProxyJobService$P14)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P14;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P14"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 116
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P15 (top.niunaijun.blackbox.proxy.ProxyJobService$P15)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P15;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P15"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 120
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P16 (top.niunaijun.blackbox.proxy.ProxyJobService$P16)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P16;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P16"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 124
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P17 (top.niunaijun.blackbox.proxy.ProxyJobService$P17)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P17;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P17"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 128
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P18 (top.niunaijun.blackbox.proxy.ProxyJobService$P18)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P18;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P18"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 132
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P19 (top.niunaijun.blackbox.proxy.ProxyJobService$P19)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P19;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P19"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 136
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P2 (top.niunaijun.blackbox.proxy.ProxyJobService$P2)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P2;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P2"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 68
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P20 (top.niunaijun.blackbox.proxy.ProxyJobService$P20)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P20;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P20"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 140
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P21 (top.niunaijun.blackbox.proxy.ProxyJobService$P21)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P21;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P21"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 144
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P22 (top.niunaijun.blackbox.proxy.ProxyJobService$P22)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P22;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P22"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 148
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P23 (top.niunaijun.blackbox.proxy.ProxyJobService$P23)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P23;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P23"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 152
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P24 (top.niunaijun.blackbox.proxy.ProxyJobService$P24)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P24;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P24"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 156
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P25 (top.niunaijun.blackbox.proxy.ProxyJobService$P25)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P25;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P25"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 160
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P26 (top.niunaijun.blackbox.proxy.ProxyJobService$P26)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P26;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P26"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 164
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P27 (top.niunaijun.blackbox.proxy.ProxyJobService$P27)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P27;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P27"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 168
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P28 (top.niunaijun.blackbox.proxy.ProxyJobService$P28)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P28;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P28"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 172
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P29 (top.niunaijun.blackbox.proxy.ProxyJobService$P29)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P29;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P29"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 176
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P3 (top.niunaijun.blackbox.proxy.ProxyJobService$P3)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P3;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P3"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P30 (top.niunaijun.blackbox.proxy.ProxyJobService$P30)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P30;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P30"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 180
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P31 (top.niunaijun.blackbox.proxy.ProxyJobService$P31)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P31;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P31"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 184
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P32 (top.niunaijun.blackbox.proxy.ProxyJobService$P32)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P32;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P32"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 188
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P33 (top.niunaijun.blackbox.proxy.ProxyJobService$P33)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P33;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P33"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 192
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P34 (top.niunaijun.blackbox.proxy.ProxyJobService$P34)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P34;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P34"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 196
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P35 (top.niunaijun.blackbox.proxy.ProxyJobService$P35)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P35;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P35"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 200
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P36 (top.niunaijun.blackbox.proxy.ProxyJobService$P36)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P36;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P36"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 204
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P37 (top.niunaijun.blackbox.proxy.ProxyJobService$P37)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P37;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P37"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 208
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P38 (top.niunaijun.blackbox.proxy.ProxyJobService$P38)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P38;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P38"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 212
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P39 (top.niunaijun.blackbox.proxy.ProxyJobService$P39)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P39;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P39"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 216
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P4 (top.niunaijun.blackbox.proxy.ProxyJobService$P4)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P4;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P4"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P40 (top.niunaijun.blackbox.proxy.ProxyJobService$P40)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P40;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P40"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 220
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P41 (top.niunaijun.blackbox.proxy.ProxyJobService$P41)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P41;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P41"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 224
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P42 (top.niunaijun.blackbox.proxy.ProxyJobService$P42)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P42;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P42"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 228
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P43 (top.niunaijun.blackbox.proxy.ProxyJobService$P43)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P43;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P43"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 232
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P44 (top.niunaijun.blackbox.proxy.ProxyJobService$P44)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P44;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P44"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 236
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P45 (top.niunaijun.blackbox.proxy.ProxyJobService$P45)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P45;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P45"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 240
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P46 (top.niunaijun.blackbox.proxy.ProxyJobService$P46)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P46;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P46"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 244
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P47 (top.niunaijun.blackbox.proxy.ProxyJobService$P47)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P47;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P47"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 248
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P48 (top.niunaijun.blackbox.proxy.ProxyJobService$P48)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P48;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P48"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 252
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P49 (top.niunaijun.blackbox.proxy.ProxyJobService$P49)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P49;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P49"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 256
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P5 (top.niunaijun.blackbox.proxy.ProxyJobService$P5)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P5;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P5"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 80
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P6 (top.niunaijun.blackbox.proxy.ProxyJobService$P6)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P6;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P6"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 84
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P7 (top.niunaijun.blackbox.proxy.ProxyJobService$P7)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P7;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P7"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P8 (top.niunaijun.blackbox.proxy.ProxyJobService$P8)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P8;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P8"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 92
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyJobService.P9 (top.niunaijun.blackbox.proxy.ProxyJobService$P9)
.class public Ltop/niunaijun/blackbox/proxy/ProxyJobService$P9;
.super Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.source "ProxyJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P9"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 96
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyJobService;-><init>()V

    return-void
.end method
