###### Class com.dofamine.oxide.ScreenRecordService (com.dofamine.oxide.ScreenRecordService)
.class public final Lcom/dofamine/oxide/ScreenRecordService;
.super Landroid/app/Service;
.source "ScreenRecordService.java"


# static fields
.field static final EDGES:[I

.field static final MBPS:[I

.field private static final NOTIFICATION:I = 0x579

.field static final PREFS:Ljava/lang/String; = "recording"

.field static final RATES:[I

.field static final SESSION:Lcom/dofamine/oxide/RecordingSession;

.field static final START:Ljava/lang/String; = "com.dofamine.oxide.RECORD_START"

.field static final STOP:Ljava/lang/String; = "com.dofamine.oxide.RECORD_STOP"

.field static volatile actual:Lcom/dofamine/oxide/RecordingProfile;


# instance fields
.field private final callback:Landroid/media/projection/MediaProjection$Callback;

.field private closing:Z

.field private display:Landroid/hardware/display/VirtualDisplay;

.field private final heartbeat:Ljava/lang/Runnable;

.field private legacyFile:Ljava/io/File;

.field private output:Landroid/os/ParcelFileDescriptor;

.field private projection:Landroid/media/projection/MediaProjection;

.field private recorder:Landroid/media/MediaRecorder;

.field private startUptime:J

.field private started:Z

.field private thread:Landroid/os/HandlerThread;

.field private uri:Landroid/net/Uri;

.field private worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 24
    const/16 v0, 0x438

    const/4 v1, 0x0

    const/16 v2, 0x2d0

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/dofamine/oxide/ScreenRecordService;->EDGES:[I

    const/16 v0, 0x1e

    const/16 v1, 0x3c

    const/16 v2, 0x18

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/dofamine/oxide/ScreenRecordService;->RATES:[I

    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_28

    sput-object v0, Lcom/dofamine/oxide/ScreenRecordService;->MBPS:[I

    .line 25
    new-instance v0, Lcom/dofamine/oxide/RecordingSession;

    invoke-direct {v0}, Lcom/dofamine/oxide/RecordingSession;-><init>()V

    sput-object v0, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    return-void

    nop

    :array_28
    .array-data 4
        0x4
        0x6
        0x8
        0xc
        0x10
        0x18
        0x20
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 32
    new-instance v0, Lcom/dofamine/oxide/ScreenRecordService$1;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/ScreenRecordService$1;-><init>(Lcom/dofamine/oxide/ScreenRecordService;)V

    iput-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->callback:Landroid/media/projection/MediaProjection$Callback;

    .line 33
    new-instance v0, Lcom/dofamine/oxide/ScreenRecordService$2;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/ScreenRecordService$2;-><init>(Lcom/dofamine/oxide/ScreenRecordService;)V

    iput-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->heartbeat:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/dofamine/oxide/ScreenRecordService;Ljava/lang/Throwable;)V
    .registers 2

    .line 21
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$100(Lcom/dofamine/oxide/ScreenRecordService;)Z
    .registers 1

    .line 21
    iget-boolean p0, p0, Lcom/dofamine/oxide/ScreenRecordService;->closing:Z

    return p0
.end method

.method static synthetic access$200(Lcom/dofamine/oxide/ScreenRecordService;)V
    .registers 1

    .line 21
    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->writeStatus()V

    return-void
.end method

.method static synthetic access$300(Lcom/dofamine/oxide/ScreenRecordService;)Landroid/os/Handler;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    return-object p0
.end method

.method private cleanupOrphan()V
    .registers 16

    .line 64
    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->preferences()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "pending_uri"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 65
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const-string v5, "last_uri"

    const/4 v6, 0x0

    if-nez v4, :cond_a4

    :try_start_15
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    const-string v0, "media"

    invoke-virtual {v8}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_27
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_27} :catch_9c

    const-string v4, "is_pending"

    const/16 v13, 0x1d

    const/4 v14, 0x0

    if-lt v0, v13, :cond_61

    :try_start_2e
    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_3d} :catch_9c

    if-eqz v7, :cond_5a

    :try_start_3f
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_5a

    invoke-interface {v7, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_4d

    if-nez v0, :cond_5a

    const/4 v0, 0x1

    goto :goto_5b

    :catchall_4d
    move-exception v0

    move-object v4, v0

    if-eqz v7, :cond_59

    :try_start_51
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_55

    goto :goto_59

    :catchall_55
    move-exception v0

    :try_start_56
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_59
    :goto_59
    throw v4

    :cond_5a
    move v0, v14

    :goto_5b
    if-eqz v7, :cond_62

    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    goto :goto_62

    :cond_61
    move v0, v14

    :cond_62
    :goto_62
    if-nez v0, :cond_73

    invoke-direct {p0, v8}, Lcom/dofamine/oxide/ScreenRecordService;->validVideo(Landroid/net/Uri;)Z

    move-result v7

    if-eqz v7, :cond_6b

    goto :goto_73

    :cond_6b
    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v8, v6, v6}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_a4

    :cond_73
    :goto_73
    if-nez v0, :cond_8c

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v13, :cond_8c

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v4, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v8, v0, v6, v6}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_8c
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v8}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_9b
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_9b} :catch_9c

    goto :goto_a4

    :catch_9c
    move-exception v0

    const-string v4, "DofamineRecorder"

    const-string v7, "Cannot recover incomplete recording"

    invoke-static {v4, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    :cond_a4
    :goto_a4
    const-string v4, "pending_path"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_116

    :try_start_b0
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-static {}, Lcom/dofamine/oxide/RecordedVideoProvider;->directory()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_116

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "Dofamine_"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_116

    invoke-static {v0}, Lcom/dofamine/oxide/RecordedVideoProvider;->uri(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f4

    invoke-direct {p0, v7}, Lcom/dofamine/oxide/ScreenRecordService;->validVideo(Landroid/net/Uri;)Z

    move-result v3

    if-eqz v3, :cond_f0

    goto :goto_f4

    :cond_f0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_116

    :cond_f4
    :goto_f4
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v5, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "video/mp4"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v0, v3, v6}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_114
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_114} :catch_115

    goto :goto_116

    :catch_115
    move-exception v0

    .line 67
    :cond_116
    :goto_116
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 68
    return-void
.end method

.method private english()Z
    .registers 4

    .line 35
    const-string v0, "MainActivity"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "language"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_11

    move v1, v2

    :cond_11
    return v1
.end method

.method private finish(Ljava/lang/Throwable;)V
    .registers 11

    .line 103
    iget-boolean v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->closing:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->closing:Z

    sget-object v1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v1}, Lcom/dofamine/oxide/RecordingSession;->requestStop()V

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    iget-object v2, p0, Lcom/dofamine/oxide/ScreenRecordService;->heartbeat:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->writeStatus()V

    .line 104
    iget-boolean v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->started:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_28

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    if-eqz v1, :cond_28

    :try_start_20
    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->stop()V
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_25} :catch_26

    goto :goto_28

    :catch_26
    move-exception v1

    goto :goto_29

    .line 105
    :cond_28
    :goto_28
    move-object v1, v2

    :goto_29
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->display:Landroid/hardware/display/VirtualDisplay;

    if-eqz v3, :cond_36

    :try_start_2d
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->display:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v3}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_32} :catch_33

    goto :goto_34

    :catch_33
    move-exception v3

    :goto_34
    iput-object v2, p0, Lcom/dofamine/oxide/ScreenRecordService;->display:Landroid/hardware/display/VirtualDisplay;

    .line 106
    :cond_36
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    if-eqz v3, :cond_43

    :try_start_3a
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v3}, Landroid/media/MediaRecorder;->release()V
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_3f} :catch_40

    goto :goto_41

    :catch_40
    move-exception v3

    :goto_41
    iput-object v2, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    .line 107
    :cond_43
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->projection:Landroid/media/projection/MediaProjection;

    if-eqz v3, :cond_57

    :try_start_47
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->projection:Landroid/media/projection/MediaProjection;

    iget-object v4, p0, Lcom/dofamine/oxide/ScreenRecordService;->callback:Landroid/media/projection/MediaProjection$Callback;

    invoke-virtual {v3, v4}, Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V

    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->projection:Landroid/media/projection/MediaProjection;

    invoke-virtual {v3}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_53
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_53} :catch_54

    goto :goto_55

    :catch_54
    move-exception v3

    :goto_55
    iput-object v2, p0, Lcom/dofamine/oxide/ScreenRecordService;->projection:Landroid/media/projection/MediaProjection;

    .line 108
    :cond_57
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->output:Landroid/os/ParcelFileDescriptor;

    if-eqz v3, :cond_64

    :try_start_5b
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->output:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_60} :catch_61

    goto :goto_62

    :catch_61
    move-exception v3

    :goto_62
    iput-object v2, p0, Lcom/dofamine/oxide/ScreenRecordService;->output:Landroid/os/ParcelFileDescriptor;

    .line 109
    :cond_64
    iget-boolean v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->started:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_71

    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->validVideo()Z

    move-result v3

    if-eqz v3, :cond_71

    move v3, v0

    goto :goto_72

    :cond_71
    move v3, v4

    :goto_72
    iget-boolean v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->started:Z

    if-eqz v5, :cond_92

    if-nez v3, :cond_92

    move v5, v4

    :goto_79
    const/4 v6, 0x3

    if-ge v5, v6, :cond_92

    if-nez v3, :cond_92

    const-wide/16 v6, 0x96

    :try_start_80
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_83
    .catch Ljava/lang/InterruptedException; {:try_start_80 .. :try_end_83} :catch_8a

    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->validVideo()Z

    move-result v3

    add-int/lit8 v5, v5, 0x1

    goto :goto_79

    :catch_8a
    move-exception v5

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->interrupt()V

    .line 111
    :cond_92
    const/16 v5, 0x1d

    if-eqz v3, :cond_e8

    :try_start_96
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v6, v5, :cond_bd

    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    const-string v7, "is_pending"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    iget-object v8, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    invoke-virtual {v7, v8, v6, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v6

    if-ne v6, v0, :cond_b5

    goto :goto_d0

    :cond_b5
    new-instance v3, Ljava/io/IOException;

    const-string v6, "Cannot publish recording"

    invoke-direct {v3, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_bd
    iget-object v6, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "video/mp4"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v6, v7, v2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    :goto_d0
    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->preferences()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "last_uri"

    iget-object v8, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    invoke-virtual {v8}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_103

    .line 112
    :cond_e8
    iget-object v6, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    if-eqz v6, :cond_103

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v6, v5, :cond_fa

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    iget-object v7, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    invoke-virtual {v6, v7, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_103

    :cond_fa
    iget-object v6, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    if-eqz v6, :cond_103

    iget-object v6, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->delete()Z
    :try_end_103
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_103} :catch_105

    .line 113
    :cond_103
    :goto_103
    move v4, v3

    goto :goto_109

    :catch_105
    move-exception v3

    if-nez p1, :cond_109

    move-object p1, v3

    .line 114
    :cond_109
    :goto_109
    iget-boolean v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->started:Z

    if-eqz v3, :cond_121

    if-nez v4, :cond_121

    if-nez p1, :cond_121

    if-nez v1, :cond_120

    new-instance v1, Ljava/io/IOException;

    const-string p1, "\u041d\u0435\u0442 \u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0445 \u0432\u0438\u0434\u0435\u043e\u043a\u0430\u0434\u0440\u043e\u0432"

    const-string v3, "No valid video frames"

    invoke-direct {p0, p1, v3}, Lcom/dofamine/oxide/ScreenRecordService;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :cond_120
    move-object p1, v1

    .line 115
    :cond_121
    if-nez v4, :cond_140

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    if-eqz v1, :cond_140

    :try_start_127
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v5, :cond_135

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    invoke-virtual {v1, v3, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_140

    :cond_135
    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    if-eqz v1, :cond_140

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_13e
    .catch Ljava/lang/RuntimeException; {:try_start_127 .. :try_end_13e} :catch_13f

    goto :goto_140

    :catch_13f
    move-exception v1

    .line 116
    :cond_140
    :goto_140
    if-nez p1, :cond_145

    const-string p1, ""

    goto :goto_16c

    :cond_145
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_16c
    sget-object v1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v1, p1}, Lcom/dofamine/oxide/RecordingSession;->finish(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->preferences()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pending_uri"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pending_path"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_error"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->writeStatus()V

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->stopForeground(I)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->stopSelf()V

    .line 117
    return-void
.end method

.method static index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I
    .registers 4

    .line 37
    add-int/lit8 p2, p2, -0x1

    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private notification(Z)Landroid/app/Notification;
    .registers 8

    .line 57
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/dofamine/oxide/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "recorder_action"

    const-string v2, "config"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 58
    const/16 v1, 0x579

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 59
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "com.dofamine.oxide.RECORD_STOP"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/16 v3, 0x57a

    invoke-static {p0, v3, v1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 60
    new-instance v2, Landroid/app/Notification$Builder;

    const-string v3, "dofamine_recording"

    invoke-direct {v2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v3, 0x10800ae

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v3, "Dofamine"

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    if-eqz p1, :cond_4b

    const-string v3, "\u0418\u0434\u0451\u0442 \u0437\u0430\u043f\u0438\u0441\u044c \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v4, "Recording screen"

    goto :goto_4f

    :cond_4b
    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430 \u0437\u0430\u043f\u0438\u0441\u0438\u2026"

    const-string v4, "Preparing recording\u2026"

    :goto_4f
    invoke-direct {p0, v3, v4}, Lcom/dofamine/oxide/ScreenRecordService;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v4, "service"

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    new-instance v2, Landroid/app/Notification$Action$Builder;

    const-string v4, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    const-string v5, "Stop"

    invoke-direct {p0, v4, v5}, Lcom/dofamine/oxide/ScreenRecordService;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x1080023

    invoke-direct {v2, v5, v4, v1}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 61
    if-eqz p1, :cond_90

    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    :cond_90
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private openOutput()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dofamine_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd_HHmmss_SSS"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".mp4"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 80
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const-string v3, "Cannot track recording output"

    if-lt v1, v2, :cond_af

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "_display_name"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mime_type"

    const-string v2, "video/mp4"

    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/Dofamine"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "relative_path"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "is_pending"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_a7

    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->preferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pending_uri"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    const-string v2, "rw"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->output:Landroid/os/ParcelFileDescriptor;

    goto :goto_fb

    :cond_a1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot create recording"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_af
    invoke-static {}, Lcom/dofamine/oxide/RecordedVideoProvider;->directory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_c8

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_c0

    goto :goto_c8

    :cond_c0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot create Movies/Dofamine"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c8
    :goto_c8
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    invoke-static {v0}, Lcom/dofamine/oxide/RecordedVideoProvider;->uri(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->preferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pending_path"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-eqz v0, :cond_108

    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->legacyFile:Ljava/io/File;

    const/high16 v1, 0x3c000000    # 0.0078125f

    invoke-static {v0, v1}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->output:Landroid/os/ParcelFileDescriptor;

    .line 82
    :goto_fb
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->output:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_100

    .line 83
    return-void

    .line 82
    :cond_100
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Recording output is unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_108
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private preferences()Landroid/content/SharedPreferences;
    .registers 3

    .line 34
    const-string v0, "recording"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private profile(Landroid/util/DisplayMetrics;)Lcom/dofamine/oxide/RecordingProfile;
    .registers 18

    .line 70
    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/dofamine/oxide/ScreenRecordService;->preferences()Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v2, Lcom/dofamine/oxide/ScreenRecordService;->EDGES:[I

    sget-object v3, Lcom/dofamine/oxide/ScreenRecordService;->EDGES:[I

    array-length v3, v3

    const-string v4, "quality"

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v5}, Lcom/dofamine/oxide/ScreenRecordService;->index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v3

    aget v8, v2, v3

    sget-object v2, Lcom/dofamine/oxide/ScreenRecordService;->RATES:[I

    sget-object v3, Lcom/dofamine/oxide/ScreenRecordService;->RATES:[I

    array-length v3, v3

    const-string v4, "fps"

    const/4 v13, 0x1

    invoke-static {v0, v4, v3, v13}, Lcom/dofamine/oxide/ScreenRecordService;->index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v3

    aget v9, v2, v3

    sget-object v2, Lcom/dofamine/oxide/ScreenRecordService;->MBPS:[I

    sget-object v3, Lcom/dofamine/oxide/ScreenRecordService;->MBPS:[I

    array-length v3, v3

    const/4 v4, 0x2

    const-string v6, "bitrate"

    invoke-static {v0, v6, v3, v4}, Lcom/dofamine/oxide/ScreenRecordService;->index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v3

    aget v2, v2, v3

    const v3, 0xf4240

    mul-int v10, v2, v3

    const-string v2, "orientation"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_3f

    move v11, v13

    goto :goto_40

    :cond_3f
    move v11, v5

    .line 71
    :goto_40
    new-instance v0, Landroid/media/MediaCodecList;

    invoke-direct {v0, v5}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v4, v5

    :goto_4c
    if-ge v4, v3, :cond_ac

    aget-object v6, v2, v4

    .line 72
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v7

    if-nez v7, :cond_57

    :goto_56
    goto :goto_8b

    :cond_57
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v7

    array-length v12, v7

    move v14, v5

    move v15, v14

    :goto_5e
    const-string v5, "video/avc"

    if-ge v14, v12, :cond_70

    aget-object v13, v7, v14

    invoke-virtual {v5, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6b

    const/4 v15, 0x1

    :cond_6b
    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x0

    const/4 v13, 0x1

    goto :goto_5e

    :cond_70
    if-nez v15, :cond_73

    goto :goto_56

    .line 73
    :cond_73
    :try_start_73
    invoke-virtual {v6, v5}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v5

    iget-object v6, v5, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v7, v6

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_7c
    if-ge v12, v7, :cond_89

    aget v14, v6, v12

    const v15, 0x7f000789

    if-ne v14, v15, :cond_86

    const/4 v13, 0x1

    :cond_86
    add-int/lit8 v12, v12, 0x1

    goto :goto_7c

    :cond_89
    if-nez v13, :cond_8e

    .line 71
    :goto_8b
    move-object/from16 v5, p0

    goto :goto_a7

    .line 73
    :cond_8e
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v0

    .line 74
    iget v6, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v7, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    new-instance v12, Lcom/dofamine/oxide/ScreenRecordService$3;
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_73 .. :try_end_98} :catch_a4

    move-object/from16 v5, p0

    :try_start_9a
    invoke-direct {v12, v5, v0}, Lcom/dofamine/oxide/ScreenRecordService$3;-><init>(Lcom/dofamine/oxide/ScreenRecordService;Landroid/media/MediaCodecInfo$VideoCapabilities;)V

    invoke-static/range {v6 .. v12}, Lcom/dofamine/oxide/RecordingProfile;->choose(IIIIIZLcom/dofamine/oxide/RecordingProfile$Limits;)Lcom/dofamine/oxide/RecordingProfile;

    move-result-object v0
    :try_end_a1
    .catch Ljava/lang/RuntimeException; {:try_start_9a .. :try_end_a1} :catch_a2

    return-object v0

    .line 75
    :catch_a2
    move-exception v0

    goto :goto_a7

    :catch_a4
    move-exception v0

    move-object/from16 v5, p0

    .line 71
    :goto_a7
    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x0

    const/4 v13, 0x1

    goto :goto_4c

    .line 76
    :cond_ac
    move-object/from16 v5, p0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "No supported H.264 encoder"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private startRecording(ILandroid/content/Intent;Z)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    sget-object v0, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v0}, Lcom/dofamine/oxide/RecordingSession;->state()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_e

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void

    .line 86
    :cond_e
    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->cleanupOrphan()V

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v3, "window"

    invoke-virtual {p0, v3}, Lcom/dofamine/oxide/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->profile(Landroid/util/DisplayMetrics;)Lcom/dofamine/oxide/RecordingProfile;

    move-result-object v3

    sput-object v3, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    .line 87
    new-instance v3, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v3

    const-wide/32 v5, 0x4000000

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x2000000

    cmp-long v5, v3, v5

    if-ltz v5, :cond_1a5

    .line 88
    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->openOutput()V

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1f

    if-lt v5, v6, :cond_56

    new-instance v5, Landroid/media/MediaRecorder;

    invoke-direct {v5, p0}, Landroid/media/MediaRecorder;-><init>(Landroid/content/Context;)V

    goto :goto_5b

    :cond_56
    new-instance v5, Landroid/media/MediaRecorder;

    invoke-direct {v5}, Landroid/media/MediaRecorder;-><init>()V

    :goto_5b
    iput-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    if-eqz p3, :cond_64

    iget-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v5, v2}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    :cond_64
    iget-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    iget-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v5, v6}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    iget-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v5, v6}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    iget-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    sget-object v6, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget v6, v6, Lcom/dofamine/oxide/RecordingProfile;->width:I

    sget-object v7, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget v7, v7, Lcom/dofamine/oxide/RecordingProfile;->height:I

    invoke-virtual {v5, v6, v7}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    iget-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    sget-object v6, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget v6, v6, Lcom/dofamine/oxide/RecordingProfile;->fps:I

    invoke-virtual {v5, v6}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    iget-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    sget-object v6, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget v6, v6, Lcom/dofamine/oxide/RecordingProfile;->bitrate:I

    invoke-virtual {v5, v6}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    .line 89
    if-eqz p3, :cond_b0

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    const/4 v5, 0x3

    invoke-virtual {p3, v5}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    const v5, 0xac44

    invoke-virtual {p3, v5}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {p3, v2}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    const v5, 0x1f400

    invoke-virtual {p3, v5}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 90
    :cond_b0
    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    iget-object v5, p0, Lcom/dofamine/oxide/ScreenRecordService;->output:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {p3, v5}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/io/FileDescriptor;)V

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    const-wide v5, 0xffffffffL

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-virtual {p3, v3, v4}, Landroid/media/MediaRecorder;->setMaxFileSize(J)V

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    new-instance v3, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda0;-><init>(Lcom/dofamine/oxide/ScreenRecordService;)V

    invoke-virtual {p3, v3}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    new-instance v3, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda1;-><init>(Lcom/dofamine/oxide/ScreenRecordService;)V

    invoke-virtual {p3, v3}, Landroid/media/MediaRecorder;->setOnInfoListener(Landroid/media/MediaRecorder$OnInfoListener;)V

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {p3}, Landroid/media/MediaRecorder;->prepare()V

    .line 91
    const-string p3, "media_projection"

    invoke-virtual {p0, p3}, Lcom/dofamine/oxide/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {p3, p1, p2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->projection:Landroid/media/projection/MediaProjection;

    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->projection:Landroid/media/projection/MediaProjection;

    if-eqz p1, :cond_19d

    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->projection:Landroid/media/projection/MediaProjection;

    iget-object p2, p0, Lcom/dofamine/oxide/ScreenRecordService;->callback:Landroid/media/projection/MediaProjection$Callback;

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    invoke-virtual {p1, p2, p3}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    .line 92
    iget-object v3, p0, Lcom/dofamine/oxide/ScreenRecordService;->projection:Landroid/media/projection/MediaProjection;

    sget-object p1, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget v5, p1, Lcom/dofamine/oxide/RecordingProfile;->width:I

    sget-object p1, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget v6, p1, Lcom/dofamine/oxide/RecordingProfile;->height:I

    iget v7, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v9

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    const-string v4, "Dofamine recording"

    const/16 v8, 0x10

    invoke-virtual/range {v3 .. v11}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object p1

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->display:Landroid/hardware/display/VirtualDisplay;

    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->display:Landroid/hardware/display/VirtualDisplay;

    if-eqz p1, :cond_195

    .line 93
    sget-object p1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {p1}, Lcom/dofamine/oxide/RecordingSession;->state()I

    move-result p1

    if-eq p1, v2, :cond_12c

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void

    .line 94
    :cond_12c
    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->start()V

    iput-boolean v2, p0, Lcom/dofamine/oxide/ScreenRecordService;->started:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->startUptime:J

    sget-object p1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {p1}, Lcom/dofamine/oxide/RecordingSession;->markRecording()Z

    move-result p1

    if-nez p1, :cond_145

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void

    .line 95
    :cond_145
    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->preferences()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget p2, p2, Lcom/dofamine/oxide/RecordingProfile;->width:I

    const-string p3, "actual_width"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget p2, p2, Lcom/dofamine/oxide/RecordingProfile;->height:I

    const-string p3, "actual_height"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget p2, p2, Lcom/dofamine/oxide/RecordingProfile;->fps:I

    const-string p3, "actual_fps"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    iget p2, p2, Lcom/dofamine/oxide/RecordingProfile;->bitrate:I

    const-string p3, "actual_bitrate"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "last_error"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 96
    const-string p1, "notification"

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    const/16 p2, 0x579

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/ScreenRecordService;->notification(Z)Landroid/app/Notification;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->heartbeat:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 97
    return-void

    .line 92
    :cond_195
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Capture display unavailable"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 91
    :cond_19d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Screen capture unavailable"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 87
    :cond_1a5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041d\u0435\u0434\u043e\u0441\u0442\u0430\u0442\u043e\u0447\u043d\u043e \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430"

    const-string p3, "Not enough free space"

    invoke-direct {p0, p2, p3}, Lcom/dofamine/oxide/ScreenRecordService;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 36
    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->english()Z

    move-result v0

    if-eqz v0, :cond_7

    move-object p1, p2

    :cond_7
    return-object p1
.end method

.method private validVideo()Z
    .registers 2

    .line 98
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->uri:Landroid/net/Uri;

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->validVideo(Landroid/net/Uri;)Z

    move-result v0

    return v0
.end method

.method private validVideo(Landroid/net/Uri;)Z
    .registers 8

    .line 100
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    :try_start_9
    invoke-virtual {v1, p0, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    const/16 p1, 0x11

    invoke-virtual {v1, p1}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "yes"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2d

    if-eqz v2, :cond_2d

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_26} :catch_3e
    .catchall {:try_start_9 .. :try_end_26} :catchall_35

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_2d

    const/4 v0, 0x1

    :cond_2d
    :try_start_2d
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_33
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_30} :catch_31

    goto :goto_34

    :catch_31
    move-exception p1

    goto :goto_34

    :catch_33
    move-exception p1

    :goto_34
    return v0

    :catchall_35
    move-exception p1

    :try_start_36
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_39} :catch_3a

    goto :goto_3d

    :catch_3a
    move-exception v0

    goto :goto_3d

    :catch_3c
    move-exception v0

    :goto_3d
    throw p1

    :catch_3e
    move-exception p1

    :try_start_3f
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_42} :catch_45
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_42} :catch_43

    goto :goto_46

    :catch_43
    move-exception p1

    goto :goto_46

    :catch_45
    move-exception p1

    :goto_46
    return v0
.end method

.method private writeStatus()V
    .registers 9

    .line 122
    const-string v0, " "

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "recording.status"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "record-"

    const-string v4, ".tmp"

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v4

    if-eqz v4, :cond_e1

    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v4

    if-eqz v4, :cond_e1

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v4}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v5

    if-eqz v5, :cond_e1

    invoke-virtual {v1, v4, v4}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v4

    if-eqz v4, :cond_e1

    sget-object v4, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DofamineRecording 1\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v6}, Lcom/dofamine/oxide/RecordingSession;->state()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v6, p0, Lcom/dofamine/oxide/ScreenRecordService;->startUptime:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v4, :cond_75

    move v6, v3

    goto :goto_77

    :cond_75
    iget v6, v4, Lcom/dofamine/oxide/RecordingProfile;->width:I

    :goto_77
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v4, :cond_83

    move v6, v3

    goto :goto_85

    :cond_83
    iget v6, v4, Lcom/dofamine/oxide/RecordingProfile;->height:I

    :goto_85
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v4, :cond_91

    move v6, v3

    goto :goto_93

    :cond_91
    iget v6, v4, Lcom/dofamine/oxide/RecordingProfile;->fps:I

    :goto_93
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v4, :cond_9e

    goto :goto_a0

    :cond_9e
    iget v3, v4, Lcom/dofamine/oxide/RecordingProfile;->bitrate:I

    :goto_a0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_b3} :catch_eb
    .catchall {:try_start_3 .. :try_end_b3} :catchall_e9

    :try_start_b3
    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_c3
    .catchall {:try_start_b3 .. :try_end_c3} :catchall_d7

    :try_start_c3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_cf

    if-eqz v1, :cond_f8

    goto :goto_f5

    :cond_cf
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Cannot save recorder state"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_d6
    throw v0
    :try_end_d7
    .catch Ljava/io/IOException; {:try_start_c3 .. :try_end_d7} :catch_eb
    .catchall {:try_start_c3 .. :try_end_d7} :catchall_e9

    :catchall_d7
    move-exception v0

    :try_start_d8
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_dc

    goto :goto_d6

    :catchall_dc
    move-exception v2

    :try_start_dd
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_d6

    :cond_e1
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Cannot protect recorder state"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_e8
    .catch Ljava/io/IOException; {:try_start_dd .. :try_end_e8} :catch_eb
    .catchall {:try_start_dd .. :try_end_e8} :catchall_e9

    goto :goto_d6

    :catchall_e9
    move-exception v0

    goto :goto_f9

    :catch_eb
    move-exception v0

    :try_start_ec
    const-string v2, "DofamineRecorder"

    const-string v3, "Recorder state update failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_f3
    .catchall {:try_start_ec .. :try_end_f3} :catchall_e9

    if-eqz v1, :cond_f8

    :goto_f5
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 123
    :cond_f8
    return-void

    .line 122
    :goto_f9
    if-eqz v1, :cond_fe

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_fe
    throw v0
.end method

.method static writeUi(Landroid/content/Context;Z)V
    .registers 9

    .line 119
    const-string v0, " "

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "recording.ui"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "record-ui-"

    const-string v4, ".tmp"

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-static {v3, v4, p0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const/4 p0, 0x0

    invoke-virtual {v1, p0, p0}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v3

    if-eqz v3, :cond_94

    invoke-virtual {v1, p0, p0}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v3

    if-eqz v3, :cond_94

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v4

    if-eqz v4, :cond_94

    invoke-virtual {v1, v3, v3}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v4

    if-eqz v4, :cond_94

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DofamineCaptureUi 1\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_5a

    move p0, v3

    :cond_5a
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_6d} :catch_9e
    .catchall {:try_start_3 .. :try_end_6d} :catchall_9c

    :try_start_6d
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_76
    .catchall {:try_start_6d .. :try_end_76} :catchall_8a

    :try_start_76
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_82

    if-eqz v1, :cond_ab

    goto :goto_a8

    :cond_82
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot save UI state"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_89
    throw p0
    :try_end_8a
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_8a} :catch_9e
    .catchall {:try_start_76 .. :try_end_8a} :catchall_9c

    :catchall_8a
    move-exception p0

    :try_start_8b
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_89

    :catchall_8f
    move-exception p1

    :try_start_90
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_89

    :cond_94
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot protect UI state"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_9b
    .catch Ljava/io/IOException; {:try_start_90 .. :try_end_9b} :catch_9e
    .catchall {:try_start_90 .. :try_end_9b} :catchall_9c

    goto :goto_89

    :catchall_9c
    move-exception p0

    goto :goto_ac

    :catch_9e
    move-exception p0

    :try_start_9f
    const-string p1, "DofamineRecorder"

    const-string v0, "UI state update failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a6
    .catchall {:try_start_9f .. :try_end_a6} :catchall_9c

    if-eqz v1, :cond_ab

    :goto_a8
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 120
    :cond_ab
    return-void

    .line 119
    :goto_ac
    if-eqz v1, :cond_b1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_b1
    throw p0
.end method


# virtual methods
.method synthetic lambda$onDestroy$0$com-dofamine-oxide-ScreenRecordService()V
    .registers 2

    .line 124
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$0$com-dofamine-oxide-ScreenRecordService()V
    .registers 2

    .line 42
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$1$com-dofamine-oxide-ScreenRecordService(Ljava/lang/RuntimeException;)V
    .registers 2

    .line 51
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$2$com-dofamine-oxide-ScreenRecordService(ILandroid/content/Intent;Z)V
    .registers 5

    .line 53
    const/4 v0, -0x1

    if-ne p1, v0, :cond_9

    if-eqz p2, :cond_9

    :try_start_5
    invoke-direct {p0, p1, p2, p3}, Lcom/dofamine/oxide/ScreenRecordService;->startRecording(ILandroid/content/Intent;Z)V

    goto :goto_15

    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Screen capture consent missing"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_11} :catch_11

    :catch_11
    move-exception p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    :goto_15
    return-void
.end method

.method synthetic lambda$startRecording$0$com-dofamine-oxide-ScreenRecordService(Landroid/media/MediaRecorder;II)V
    .registers 5

    .line 90
    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    new-instance v0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2, p3}, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;-><init>(Lcom/dofamine/oxide/ScreenRecordService;II)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$startRecording$1$com-dofamine-oxide-ScreenRecordService(II)V
    .registers 6

    .line 90
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MediaRecorder error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic lambda$startRecording$2$com-dofamine-oxide-ScreenRecordService(Landroid/media/MediaRecorder;II)V
    .registers 4

    .line 90
    const/16 p1, 0x321

    if-ne p2, p1, :cond_e

    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    new-instance p2, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda4;-><init>(Lcom/dofamine/oxide/ScreenRecordService;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_e
    return-void
.end method

.method synthetic lambda$startRecording$3$com-dofamine-oxide-ScreenRecordService()V
    .registers 2

    .line 90
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->finish(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 39
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .registers 3

    .line 38
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DofamineRecorder"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->thread:Landroid/os/HandlerThread;

    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    return-void
.end method

.method public onDestroy()V
    .registers 3

    .line 124
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda2;-><init>(Lcom/dofamine/oxide/ScreenRecordService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    :cond_13
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 10

    .line 41
    const/4 p2, 0x2

    if-nez p1, :cond_7

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->stopSelf()V

    return p2

    .line 42
    :cond_7
    const-string p3, "com.dofamine.oxide.RECORD_STOP"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_23

    sget-object p1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {p1}, Lcom/dofamine/oxide/RecordingSession;->requestStop()V

    iget-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    new-instance p3, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda5;

    invoke-direct {p3, p0}, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda5;-><init>(Lcom/dofamine/oxide/ScreenRecordService;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return p2

    .line 43
    :cond_23
    const-string p3, "com.dofamine.oxide.RECORD_START"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_cb

    new-instance p3, Lcom/dofamine/oxide/KeyAccess;

    invoke-direct {p3, p0}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result p3

    if-nez p3, :cond_3c

    goto/16 :goto_cb

    .line 44
    :cond_3c
    iget-boolean p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->closing:Z

    if-eqz p3, :cond_4b

    sget-object p1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    const-string p3, "Recorder is stopping; try again"

    invoke-virtual {p1, p3}, Lcom/dofamine/oxide/RecordingSession;->finish(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->stopSelf()V

    return p2

    :cond_4b
    sget-object p3, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {p3}, Lcom/dofamine/oxide/RecordingSession;->begin()Z

    move-result p3

    if-nez p3, :cond_54

    return p2

    :cond_54
    const/4 p3, 0x0

    sput-object p3, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    .line 45
    invoke-direct {p0}, Lcom/dofamine/oxide/ScreenRecordService;->preferences()Landroid/content/SharedPreferences;

    move-result-object p3

    const-string v0, "mic"

    const/4 v1, 0x0

    invoke-interface {p3, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    .line 47
    :try_start_62
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "dofamine_recording"

    const-string v4, "\u0417\u0430\u043f\u0438\u0441\u044c \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v5, "Screen recording"

    invoke-direct {p0, v4, v5}, Lcom/dofamine/oxide/ScreenRecordService;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, p2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 48
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_85

    const/16 v0, 0x20

    goto :goto_86

    :cond_85
    move v0, v1

    .line 49
    :goto_86
    if-eqz p3, :cond_90

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v3, v4, :cond_90

    or-int/lit16 v0, v0, 0x80

    .line 50
    :cond_90
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x579

    if-lt v3, v2, :cond_9e

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->notification(Z)Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {p0, v4, v2, v0}, Lcom/dofamine/oxide/ScreenRecordService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_a5

    :cond_9e
    invoke-direct {p0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->notification(Z)Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p0, v4, v0}, Lcom/dofamine/oxide/ScreenRecordService;->startForeground(ILandroid/app/Notification;)V
    :try_end_a5
    .catch Ljava/lang/RuntimeException; {:try_start_62 .. :try_end_a5} :catch_bf

    .line 51
    :goto_a5
    nop

    .line 52
    const-string v0, "resultCode"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "consent"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 53
    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    new-instance v2, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0, p1, p3}, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;-><init>(Lcom/dofamine/oxide/ScreenRecordService;ILandroid/content/Intent;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 54
    return p2

    .line 51
    :catch_bf
    move-exception p1

    iget-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService;->worker:Landroid/os/Handler;

    new-instance v0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda6;-><init>(Lcom/dofamine/oxide/ScreenRecordService;Ljava/lang/RuntimeException;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return p2

    .line 43
    :cond_cb
    :goto_cb
    invoke-virtual {p0}, Lcom/dofamine/oxide/ScreenRecordService;->stopSelf()V

    return p2
.end method

###### Class com.dofamine.oxide.ScreenRecordService.AnonymousClass1 (com.dofamine.oxide.ScreenRecordService$1)
.class Lcom/dofamine/oxide/ScreenRecordService$1;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenRecordService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/ScreenRecordService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dofamine/oxide/ScreenRecordService;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$1;->this$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .registers 3

    .line 32
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$1;->this$0:Lcom/dofamine/oxide/ScreenRecordService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->access$000(Lcom/dofamine/oxide/ScreenRecordService;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService.AnonymousClass2 (com.dofamine.oxide.ScreenRecordService$2)
.class Lcom/dofamine/oxide/ScreenRecordService$2;
.super Ljava/lang/Object;
.source "ScreenRecordService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/ScreenRecordService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dofamine/oxide/ScreenRecordService;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$2;->this$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 33
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$2;->this$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-static {v0}, Lcom/dofamine/oxide/ScreenRecordService;->access$100(Lcom/dofamine/oxide/ScreenRecordService;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$2;->this$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-static {v0}, Lcom/dofamine/oxide/ScreenRecordService;->access$200(Lcom/dofamine/oxide/ScreenRecordService;)V

    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$2;->this$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-static {v0}, Lcom/dofamine/oxide/ScreenRecordService;->access$300(Lcom/dofamine/oxide/ScreenRecordService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService.AnonymousClass3 (com.dofamine.oxide.ScreenRecordService$3)
.class Lcom/dofamine/oxide/ScreenRecordService$3;
.super Ljava/lang/Object;
.source "ScreenRecordService.java"

# interfaces
.implements Lcom/dofamine/oxide/RecordingProfile$Limits;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dofamine/oxide/ScreenRecordService;->profile(Landroid/util/DisplayMetrics;)Lcom/dofamine/oxide/RecordingProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dofamine/oxide/ScreenRecordService;

.field final synthetic val$limits:Landroid/media/MediaCodecInfo$VideoCapabilities;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;Landroid/media/MediaCodecInfo$VideoCapabilities;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p2, p0, Lcom/dofamine/oxide/ScreenRecordService$3;->val$limits:Landroid/media/MediaCodecInfo$VideoCapabilities;

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$3;->this$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public heightAlignment()I
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$3;->val$limits:Landroid/media/MediaCodecInfo$VideoCapabilities;

    invoke-virtual {v0}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getHeightAlignment()I

    move-result v0

    return v0
.end method

.method public maxBitrate()I
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$3;->val$limits:Landroid/media/MediaCodecInfo$VideoCapabilities;

    invoke-virtual {v0}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getBitrateRange()Landroid/util/Range;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public minBitrate()I
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$3;->val$limits:Landroid/media/MediaCodecInfo$VideoCapabilities;

    invoke-virtual {v0}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getBitrateRange()Landroid/util/Range;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public supports(III)Z
    .registers 7

    .line 74
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$3;->val$limits:Landroid/media/MediaCodecInfo$VideoCapabilities;

    int-to-double v1, p3

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result p1

    return p1
.end method

.method public widthAlignment()I
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$3;->val$limits:Landroid/media/MediaCodecInfo$VideoCapabilities;

    invoke-virtual {v0}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getWidthAlignment()I

    move-result v0

    return v0
.end method

###### Class com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda0 (com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaRecorder$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ScreenRecordService;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaRecorder;II)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/dofamine/oxide/ScreenRecordService;->lambda$startRecording$0$com-dofamine-oxide-ScreenRecordService(Landroid/media/MediaRecorder;II)V

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda1 (com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaRecorder$OnInfoListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ScreenRecordService;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    return-void
.end method


# virtual methods
.method public final onInfo(Landroid/media/MediaRecorder;II)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/dofamine/oxide/ScreenRecordService;->lambda$startRecording$2$com-dofamine-oxide-ScreenRecordService(Landroid/media/MediaRecorder;II)V

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda2 (com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ScreenRecordService;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda2;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda2;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-virtual {v0}, Lcom/dofamine/oxide/ScreenRecordService;->lambda$onDestroy$0$com-dofamine-oxide-ScreenRecordService()V

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda3 (com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ScreenRecordService;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;II)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    iput p2, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;->f$1:I

    iput p3, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    iget v1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;->f$1:I

    iget v2, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda3;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/dofamine/oxide/ScreenRecordService;->lambda$startRecording$1$com-dofamine-oxide-ScreenRecordService(II)V

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda4 (com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ScreenRecordService;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda4;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda4;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-virtual {v0}, Lcom/dofamine/oxide/ScreenRecordService;->lambda$startRecording$3$com-dofamine-oxide-ScreenRecordService()V

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda5 (com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ScreenRecordService;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda5;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda5;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    invoke-virtual {v0}, Lcom/dofamine/oxide/ScreenRecordService;->lambda$onStartCommand$0$com-dofamine-oxide-ScreenRecordService()V

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda6 (com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ScreenRecordService;

.field public final synthetic f$1:Ljava/lang/RuntimeException;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;Ljava/lang/RuntimeException;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda6;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    iput-object p2, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda6;->f$1:Ljava/lang/RuntimeException;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda6;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    iget-object v1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda6;->f$1:Ljava/lang/RuntimeException;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->lambda$onStartCommand$1$com-dofamine-oxide-ScreenRecordService(Ljava/lang/RuntimeException;)V

    return-void
.end method

###### Class com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda7 (com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ScreenRecordService;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/Intent;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ScreenRecordService;ILandroid/content/Intent;Z)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    iput p2, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;->f$2:Landroid/content/Intent;

    iput-boolean p4, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;->f$0:Lcom/dofamine/oxide/ScreenRecordService;

    iget v1, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;->f$2:Landroid/content/Intent;

    iget-boolean v3, p0, Lcom/dofamine/oxide/ScreenRecordService$$ExternalSyntheticLambda7;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/dofamine/oxide/ScreenRecordService;->lambda$onStartCommand$2$com-dofamine-oxide-ScreenRecordService(ILandroid/content/Intent;Z)V

    return-void
.end method
