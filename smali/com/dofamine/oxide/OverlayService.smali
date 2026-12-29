###### Class com.dofamine.oxide.OverlayService (com.dofamine.oxide.OverlayService)
.class public final Lcom/dofamine/oxide/OverlayService;
.super Landroid/app/Service;
.source "OverlayService.java"


# instance fields
.field private stop:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private requestStop()V
    .registers 2

    .line 36
    new-instance v0, Lcom/dofamine/oxide/VipAccess;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/VipAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/VipAccess;->revokeRuntime()V

    iget-object v0, p0, Lcom/dofamine/oxide/OverlayService;->stop:Ljava/io/File;

    if-eqz v0, :cond_13

    :try_start_c
    iget-object v0, p0, Lcom/dofamine/oxide/OverlayService;->stop:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_11} :catch_12

    goto :goto_13

    :catch_12
    move-exception v0

    :cond_13
    :goto_13
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 13
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .registers 1

    .line 37
    invoke-direct {p0}, Lcom/dofamine/oxide/OverlayService;->requestStop()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 11

    .line 15
    new-instance p2, Lcom/dofamine/oxide/VipAccess;

    invoke-direct {p2, p0}, Lcom/dofamine/oxide/VipAccess;-><init>(Landroid/content/Context;)V

    .line 16
    const-string p2, "stop"

    if-eqz p1, :cond_1a

    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1a

    new-instance p3, Ljava/io/File;

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Lcom/dofamine/oxide/OverlayService;->stop:Ljava/io/File;

    .line 17
    :cond_1a
    const/4 p3, 0x2

    if-eqz p1, :cond_2e

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-direct {p0}, Lcom/dofamine/oxide/OverlayService;->requestStop()V

    invoke-virtual {p0}, Lcom/dofamine/oxide/OverlayService;->stopSelf()V

    return p3

    .line 18
    :cond_2e
    const-string v0, "visibility"

    if-eqz p1, :cond_3f

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3f

    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlay;->toggleWindows()V

    .line 19
    :cond_3f
    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlay;->windowsHidden()Z

    move-result p1

    .line 20
    nop

    .line 21
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lcom/dofamine/oxide/OverlayService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "\u041c\u0435\u043d\u044e \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b"

    const-string v4, "nonroot_overlay"

    invoke-direct {v2, v4, v3, p3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 23
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/dofamine/oxide/MainActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 24
    new-instance v2, Landroid/content/Intent;

    const-class v5, Lcom/dofamine/oxide/OverlayService;

    invoke-direct {v2, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const/4 v2, 0x1

    invoke-static {p0, v2, p2, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    .line 25
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v6, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v2, v0, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 26
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 27
    const v4, 0x1080057

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    const-string v4, "Dofamine \u00b7 \u043c\u0435\u043d\u044e \u0430\u043a\u0442\u0438\u0432\u043d\u043e"

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 28
    if-eqz p1, :cond_9a

    const-string v4, "\u041e\u043a\u043d\u0430 \u0441\u043a\u0440\u044b\u0442\u044b: \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0435 \u044d\u043a\u0440\u0430\u043d\u044b \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b"

    goto :goto_9c

    :cond_9a
    const-string v4, "\u041f\u0435\u0440\u0435\u0434 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u043c\u0438 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u044f\u043c\u0438 \u0441\u043a\u0440\u043e\u0439\u0442\u0435 \u043e\u043a\u043d\u0430"

    :goto_9c
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 29
    invoke-virtual {v3, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v2, Landroid/app/Notification$Action$Builder;

    .line 30
    if-eqz p1, :cond_af

    const-string p1, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u043e\u043a\u043d\u0430"

    goto :goto_b1

    :cond_af
    const-string p1, "\u0421\u043a\u0440\u044b\u0442\u044c \u043e\u043a\u043d\u0430"

    :goto_b1
    const/4 v3, 0x0

    invoke-direct {v2, v3, p1, v0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v0, Landroid/app/Notification$Action$Builder;

    const-string v1, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-direct {v0, v3, v1, p2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 31
    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 32
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    const/16 v1, 0x2da

    if-lt p2, v0, :cond_de

    const/high16 p2, 0x40000000    # 2.0f

    invoke-virtual {p0, v1, p1, p2}, Lcom/dofamine/oxide/OverlayService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_e1

    .line 33
    :cond_de
    invoke-virtual {p0, v1, p1}, Lcom/dofamine/oxide/OverlayService;->startForeground(ILandroid/app/Notification;)V

    .line 34
    :goto_e1
    return p3
.end method
