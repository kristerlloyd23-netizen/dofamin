###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider (top.niunaijun.blackbox.proxy.ProxyContentProvider)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.super Landroid/content/ContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P49;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P48;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P47;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P46;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P45;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P44;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P43;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P42;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P41;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P40;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P39;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P38;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P37;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P36;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P35;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P34;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P33;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P32;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P31;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P30;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P29;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P28;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P27;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P26;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P25;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P24;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P23;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P22;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P21;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P20;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P19;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P18;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P17;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P16;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P15;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P14;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P13;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P12;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P11;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P10;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P9;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P8;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P7;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P6;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P5;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P4;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P3;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P2;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P1;,
        Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P0;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 5

    const-string v0, "_Black_|_init_process_"

    .line 33
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 35
    const-class p1, Ltop/niunaijun/blackbox/entity/AppConfig;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string p1, "BlackBox_client_config"

    .line 36
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackbox/entity/AppConfig;

    .line 37
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object p2

    invoke-virtual {p2, p1}, Ltop/niunaijun/blackbox/app/BActivityThread;->initProcess(Ltop/niunaijun/blackbox/entity/AppConfig;)V

    .line 39
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 40
    invoke-static {}, Ltop/niunaijun/blackbox/app/BActivityThread;->currentActivityThread()Ltop/niunaijun/blackbox/app/BActivityThread;

    move-result-object p2

    const-string p3, "_Black_|_client_"

    invoke-static {p1, p3, p2}, Ltop/niunaijun/blackbox/utils/compat/BundleCompat;->putBinder(Landroid/os/Bundle;Ljava/lang/String;Landroid/os/IBinder;)V

    return-object p1

    .line 43
    :cond_2f
    invoke-super {p0, p1, p2, p3}, Landroid/content/ContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 6

    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P0 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P0)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P0;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P0"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 74
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P1 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P1)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P1;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P1"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P10 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P10)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P10;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P10"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 114
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P11 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P11)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P11;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P11"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 118
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P12 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P12)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P12;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P12"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 122
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P13 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P13)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P13;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P13"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 126
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P14 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P14)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P14;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P14"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 130
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P15 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P15)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P15;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P15"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 134
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P16 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P16)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P16;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P16"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 138
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P17 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P17)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P17;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P17"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 142
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P18 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P18)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P18;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P18"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 146
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P19 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P19)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P19;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P19"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 150
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P2 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P2)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P2;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P2"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 82
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P20 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P20)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P20;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P20"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 154
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P21 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P21)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P21;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P21"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 158
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P22 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P22)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P22;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P22"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 162
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P23 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P23)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P23;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P23"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 166
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P24 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P24)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P24;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P24"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 170
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P25 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P25)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P25;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P25"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 174
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P26 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P26)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P26;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P26"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 178
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P27 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P27)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P27;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P27"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 182
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P28 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P28)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P28;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P28"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 186
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P29 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P29)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P29;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P29"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 190
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P3 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P3)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P3;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P3"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P30 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P30)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P30;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P30"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 194
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P31 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P31)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P31;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P31"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 198
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P32 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P32)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P32;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P32"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 202
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P33 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P33)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P33;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P33"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 206
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P34 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P34)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P34;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P34"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 210
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P35 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P35)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P35;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P35"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 214
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P36 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P36)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P36;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P36"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 218
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P37 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P37)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P37;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P37"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 222
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P38 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P38)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P38;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P38"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 226
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P39 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P39)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P39;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P39"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 230
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P4 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P4)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P4;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P4"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P40 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P40)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P40;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P40"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 234
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P41 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P41)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P41;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P41"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 238
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P42 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P42)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P42;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P42"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 242
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P43 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P43)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P43;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P43"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 246
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P44 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P44)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P44;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P44"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 250
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P45 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P45)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P45;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P45"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 254
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P46 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P46)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P46;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P46"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 258
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P47 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P47)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P47;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P47"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 262
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P48 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P48)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P48;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P48"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 266
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P49 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P49)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P49;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P49"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 270
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P5 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P5)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P5;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P5"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 94
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P6 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P6)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P6;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P6"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 98
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P7 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P7)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P7;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P7"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 102
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P8 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P8)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P8;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P8"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 106
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method

###### Class top.niunaijun.blackbox.proxy.ProxyContentProvider.P9 (top.niunaijun.blackbox.proxy.ProxyContentProvider$P9)
.class public Ltop/niunaijun/blackbox/proxy/ProxyContentProvider$P9;
.super Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.source "ProxyContentProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "P9"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 110
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyContentProvider;-><init>()V

    return-void
.end method
