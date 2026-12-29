###### Class top.niunaijun.blackbox.proxy.ProxyActivity (top.niunaijun.blackbox.proxy.ProxyActivity)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.super Landroid/app/Activity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P49;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P48;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P47;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P46;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P45;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P44;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P43;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P42;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P41;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P40;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P39;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P38;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P37;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P36;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P35;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P34;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P33;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P32;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P31;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P30;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P29;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P28;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P27;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P26;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P25;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P24;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P23;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P22;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P21;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P20;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P19;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P18;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P17;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P16;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P15;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P14;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P13;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P12;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P11;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P10;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P9;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P8;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P7;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P6;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P5;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P4;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P3;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P2;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P1;,
        Ltop/niunaijun/blackbox/proxy/ProxyActivity$P0;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ProxyActivity"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "ProxyActivity"

    const-string v0, "onCreate"

    .line 31
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;->finish()V

    .line 34
    invoke-static {}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->get()Ltop/niunaijun/blackbox/fake/hook/HookManager;

    move-result-object p1

    const-class v0, Ltop/niunaijun/blackbox/fake/service/HCallbackProxy;

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackbox/fake/hook/HookManager;->checkEnv(Ljava/lang/Class;)V

    .line 37
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Ltop/niunaijun/blackbox/proxy/record/ProxyActivityRecord;->create(Landroid/content/Intent;)Ltop/niunaijun/blackbox/proxy/record/ProxyActivityRecord;

    move-result-object p1

    .line 38
    iget-object v0, p1, Ltop/niunaijun/blackbox/proxy/record/ProxyActivityRecord;->mTarget:Landroid/content/Intent;

    if-eqz v0, :cond_34

    .line 39
    iget-object v0, p1, Ltop/niunaijun/blackbox/proxy/record/ProxyActivityRecord;->mTarget:Landroid/content/Intent;

    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setExtrasClassLoader(Ljava/lang/ClassLoader;)V

    .line 40
    iget-object p1, p1, Ltop/niunaijun/blackbox/proxy/record/ProxyActivityRecord;->mTarget:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;->startActivity(Landroid/content/Intent;)V

    :cond_34
    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P0 (top.niunaijun.blackbox.proxy.ProxyActivity$P0)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P0;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P0"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P1 (top.niunaijun.blackbox.proxy.ProxyActivity$P1)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P1;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P1"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P10 (top.niunaijun.blackbox.proxy.ProxyActivity$P10)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P10;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P10"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P11 (top.niunaijun.blackbox.proxy.ProxyActivity$P11)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P11;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P11"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 89
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P12 (top.niunaijun.blackbox.proxy.ProxyActivity$P12)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P12;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P12"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 93
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P13 (top.niunaijun.blackbox.proxy.ProxyActivity$P13)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P13;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P13"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 97
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P14 (top.niunaijun.blackbox.proxy.ProxyActivity$P14)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P14;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P14"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 101
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P15 (top.niunaijun.blackbox.proxy.ProxyActivity$P15)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P15;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P15"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 105
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P16 (top.niunaijun.blackbox.proxy.ProxyActivity$P16)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P16;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P16"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 109
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P17 (top.niunaijun.blackbox.proxy.ProxyActivity$P17)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P17;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P17"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 113
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P18 (top.niunaijun.blackbox.proxy.ProxyActivity$P18)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P18;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P18"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 117
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P19 (top.niunaijun.blackbox.proxy.ProxyActivity$P19)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P19;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P19"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 121
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P2 (top.niunaijun.blackbox.proxy.ProxyActivity$P2)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P2;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P2"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P20 (top.niunaijun.blackbox.proxy.ProxyActivity$P20)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P20;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P20"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 125
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P21 (top.niunaijun.blackbox.proxy.ProxyActivity$P21)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P21;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P21"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 129
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P22 (top.niunaijun.blackbox.proxy.ProxyActivity$P22)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P22;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P22"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 133
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P23 (top.niunaijun.blackbox.proxy.ProxyActivity$P23)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P23;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P23"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 137
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P24 (top.niunaijun.blackbox.proxy.ProxyActivity$P24)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P24;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P24"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 141
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P25 (top.niunaijun.blackbox.proxy.ProxyActivity$P25)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P25;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P25"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 145
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P26 (top.niunaijun.blackbox.proxy.ProxyActivity$P26)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P26;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P26"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 149
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P27 (top.niunaijun.blackbox.proxy.ProxyActivity$P27)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P27;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P27"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 153
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P28 (top.niunaijun.blackbox.proxy.ProxyActivity$P28)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P28;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P28"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 157
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P29 (top.niunaijun.blackbox.proxy.ProxyActivity$P29)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P29;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P29"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 161
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P3 (top.niunaijun.blackbox.proxy.ProxyActivity$P3)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P3;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P3"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P30 (top.niunaijun.blackbox.proxy.ProxyActivity$P30)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P30;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P30"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 165
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P31 (top.niunaijun.blackbox.proxy.ProxyActivity$P31)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P31;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P31"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 169
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P32 (top.niunaijun.blackbox.proxy.ProxyActivity$P32)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P32;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P32"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 173
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P33 (top.niunaijun.blackbox.proxy.ProxyActivity$P33)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P33;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P33"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 177
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P34 (top.niunaijun.blackbox.proxy.ProxyActivity$P34)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P34;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P34"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 181
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P35 (top.niunaijun.blackbox.proxy.ProxyActivity$P35)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P35;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P35"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 185
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P36 (top.niunaijun.blackbox.proxy.ProxyActivity$P36)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P36;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P36"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 189
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P37 (top.niunaijun.blackbox.proxy.ProxyActivity$P37)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P37;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P37"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 193
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P38 (top.niunaijun.blackbox.proxy.ProxyActivity$P38)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P38;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P38"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 197
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P39 (top.niunaijun.blackbox.proxy.ProxyActivity$P39)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P39;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P39"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 201
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P4 (top.niunaijun.blackbox.proxy.ProxyActivity$P4)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P4;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P4"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P40 (top.niunaijun.blackbox.proxy.ProxyActivity$P40)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P40;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P40"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 205
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P41 (top.niunaijun.blackbox.proxy.ProxyActivity$P41)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P41;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P41"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 209
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P42 (top.niunaijun.blackbox.proxy.ProxyActivity$P42)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P42;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P42"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 213
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P43 (top.niunaijun.blackbox.proxy.ProxyActivity$P43)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P43;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P43"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 217
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P44 (top.niunaijun.blackbox.proxy.ProxyActivity$P44)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P44;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P44"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 221
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P45 (top.niunaijun.blackbox.proxy.ProxyActivity$P45)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P45;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P45"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 225
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P46 (top.niunaijun.blackbox.proxy.ProxyActivity$P46)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P46;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P46"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 229
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P47 (top.niunaijun.blackbox.proxy.ProxyActivity$P47)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P47;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P47"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 233
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P48 (top.niunaijun.blackbox.proxy.ProxyActivity$P48)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P48;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P48"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 237
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P49 (top.niunaijun.blackbox.proxy.ProxyActivity$P49)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P49;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P49"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 241
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P5 (top.niunaijun.blackbox.proxy.ProxyActivity$P5)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P5;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P5"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P6 (top.niunaijun.blackbox.proxy.ProxyActivity$P6)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P6;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P6"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P7 (top.niunaijun.blackbox.proxy.ProxyActivity$P7)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P7;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P7"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 73
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P8 (top.niunaijun.blackbox.proxy.ProxyActivity$P8)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P8;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P8"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 77
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyActivity.P9 (top.niunaijun.blackbox.proxy.ProxyActivity$P9)
.class public Ltop/niunaijun/blackbox/proxy/ProxyActivity$P9;
.super Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.source "ProxyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P9"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyActivity;-><init>()V

    return-void
.end method
