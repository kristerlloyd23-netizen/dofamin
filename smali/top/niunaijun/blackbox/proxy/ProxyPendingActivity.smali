###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity (top.niunaijun.blackbox.proxy.ProxyPendingActivity)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.super Landroid/app/Activity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P49;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P48;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P47;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P46;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P45;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P44;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P43;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P42;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P41;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P40;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P39;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P38;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P37;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P36;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P35;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P34;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P33;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P32;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P31;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P30;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P29;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P28;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P27;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P26;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P25;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P24;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P23;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P22;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P21;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P20;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P19;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P18;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P17;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P16;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P15;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P14;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P13;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P12;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P11;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P10;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P9;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P8;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P7;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P6;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P5;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P4;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P3;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P2;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P1;,
        Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P0;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ProxyPendingActivity"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 26
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 27
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;->finish()V

    .line 28
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Ltop/niunaijun/blackbox/proxy/record/ProxyPendingRecord;->create(Landroid/content/Intent;)Ltop/niunaijun/blackbox/proxy/record/ProxyPendingRecord;

    move-result-object p1

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ProxyPendingActivity: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ProxyPendingActivity"

    invoke-static {v1, v0}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    iget-object v0, p1, Ltop/niunaijun/blackbox/proxy/record/ProxyPendingRecord;->mTarget:Landroid/content/Intent;

    if-nez v0, :cond_29

    return-void

    .line 32
    :cond_29
    iget-object v0, p1, Ltop/niunaijun/blackbox/proxy/record/ProxyPendingRecord;->mTarget:Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 33
    iget-object v0, p1, Ltop/niunaijun/blackbox/proxy/record/ProxyPendingRecord;->mTarget:Landroid/content/Intent;

    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setExtrasClassLoader(Ljava/lang/ClassLoader;)V

    .line 34
    iget-object p1, p1, Ltop/niunaijun/blackbox/proxy/record/ProxyPendingRecord;->mTarget:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P0 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P0)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P0;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P0"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P1 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P1)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P1;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P1"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P10 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P10)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P10;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P10"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 77
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P11 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P11)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P11;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P11"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P12 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P12)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P12;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P12"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P13 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P13)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P13;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P13"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 89
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P14 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P14)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P14;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P14"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 93
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P15 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P15)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P15;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P15"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 97
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P16 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P16)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P16;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P16"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 101
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P17 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P17)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P17;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P17"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 105
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P18 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P18)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P18;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P18"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 109
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P19 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P19)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P19;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P19"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 113
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P2 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P2)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P2;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P2"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P20 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P20)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P20;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P20"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 117
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P21 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P21)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P21;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P21"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 121
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P22 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P22)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P22;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P22"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 125
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P23 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P23)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P23;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P23"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 129
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P24 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P24)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P24;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P24"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 133
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P25 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P25)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P25;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P25"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 137
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P26 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P26)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P26;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P26"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 141
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P27 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P27)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P27;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P27"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 145
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P28 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P28)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P28;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P28"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 149
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P29 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P29)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P29;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P29"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 153
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P3 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P3)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P3;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P3"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P30 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P30)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P30;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P30"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 157
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P31 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P31)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P31;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P31"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 161
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P32 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P32)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P32;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P32"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 165
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P33 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P33)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P33;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P33"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 169
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P34 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P34)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P34;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P34"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 173
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P35 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P35)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P35;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P35"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 177
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P36 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P36)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P36;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P36"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 181
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P37 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P37)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P37;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P37"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 185
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P38 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P38)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P38;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P38"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 189
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P39 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P39)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P39;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P39"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 193
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P4 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P4)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P4;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P4"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P40 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P40)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P40;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P40"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 197
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P41 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P41)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P41;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P41"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 201
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P42 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P42)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P42;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P42"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 205
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P43 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P43)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P43;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P43"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 209
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P44 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P44)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P44;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P44"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 213
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P45 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P45)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P45;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P45"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 217
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P46 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P46)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P46;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P46"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 221
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P47 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P47)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P47;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P47"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 225
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P48 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P48)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P48;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P48"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 229
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P49 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P49)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P49;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P49"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 233
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P5 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P5)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P5;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P5"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P6 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P6)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P6;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P6"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P7 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P7)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P7;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P7"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P8 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P8)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P8;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P8"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyPendingActivity.P9 (top.niunaijun.blackbox.proxy.ProxyPendingActivity$P9)
.class public Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity$P9;
.super Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.source "ProxyPendingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P9"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 73
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyPendingActivity;-><init>()V

    return-void
.end method
