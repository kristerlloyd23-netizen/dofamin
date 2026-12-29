###### Class com.dofamine.oxide.VideoCatalog (com.dofamine.oxide.VideoCatalog)
.class final Lcom/dofamine/oxide/VideoCatalog;
.super Ljava/lang/Object;
.source "VideoCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dofamine/oxide/VideoCatalog$Clip;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static delete(Landroid/content/Context;Lcom/dofamine/oxide/VideoCatalog$Clip;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    sget-object v0, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v0}, Lcom/dofamine/oxide/RecordingSession;->busy()Z

    move-result v0

    if-nez v0, :cond_ad

    .line 36
    iget-object v0, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->file:Ljava/io/File;

    if-eqz v0, :cond_63

    invoke-static {}, Lcom/dofamine/oxide/RecordedVideoProvider;->directory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    iget-object v1, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    iget-object v2, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v2

    if-nez v2, :cond_5b

    iget-object v2, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Dofamine_[0-9_]+\\.mp4"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    goto :goto_7e

    :cond_5b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot delete recording"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 37
    :cond_63
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->uri:Landroid/net/Uri;

    iget-object v2, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->name:Ljava/lang/String;

    const-string v3, "Movies/Dofamine/"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "_display_name=? AND relative_path=? AND owner_package_name=? AND is_pending=0"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a5

    .line 38
    :goto_7e
    const-string v0, "recording"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    iget-object p1, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->uri:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    const-string v1, "last_uri"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a4

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 39
    :cond_a4
    return-void

    .line 37
    :cond_a5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Recording not found or cannot be deleted"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 35
    :cond_ad
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Stop recording before deleting videos"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$list$0(Ljava/io/File;Ljava/io/File;)I
    .registers 4

    .line 24
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static list(Landroid/content/Context;)Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/dofamine/oxide/VideoCatalog$Clip;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 16
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const-string v3, "Dofamine_[0-9_]+\\.mp4"

    const/16 v4, 0xc8

    const/4 v5, 0x0

    if-lt v1, v2, :cond_8d

    .line 17
    const-string v1, "duration"

    const-string v2, "date_added"

    const-string v6, "_id"

    const-string v7, "_display_name"

    const-string v8, "_size"

    filled-new-array {v6, v7, v8, v1, v2}, [Ljava/lang/String;

    move-result-object v11

    .line 18
    nop

    .line 19
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v1, "Dofamine_%"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v6, "Movies/Dofamine/"

    filled-new-array {v6, v1, v2}, [Ljava/lang/String;

    move-result-object v13

    const-string v14, "date_added DESC"

    const-string v12, "relative_path=? AND _display_name LIKE ? AND is_pending=0 AND owner_package_name=?"

    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 20
    if-eqz v1, :cond_86

    :goto_3b
    :try_start_3b
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v4, :cond_86

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_53

    goto :goto_3b

    :cond_53
    new-instance v6, Lcom/dofamine/oxide/VideoCatalog$Clip;

    sget-object v2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-static {v2, v9, v10}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v7

    const/4 v2, 0x2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    const/4 v2, 0x3

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    const/4 v2, 0x4

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    const-wide/16 v15, 0x3e8

    mul-long/2addr v13, v15

    const/4 v15, 0x0

    invoke-direct/range {v6 .. v15}, Lcom/dofamine/oxide/VideoCatalog$Clip;-><init>(Landroid/net/Uri;Ljava/lang/String;JJJLjava/io/File;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_78
    .catchall {:try_start_3b .. :try_end_78} :catchall_79

    goto :goto_3b

    .line 19
    :catchall_79
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_85

    :try_start_7d
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_81

    goto :goto_85

    :catchall_81
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_85
    :goto_85
    throw v2

    .line 21
    :cond_86
    if-eqz v1, :cond_8b

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 22
    :cond_8b
    goto/16 :goto_110

    .line 23
    :cond_8d
    invoke-static {}, Lcom/dofamine/oxide/RecordedVideoProvider;->directory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_9c

    return-object v0

    .line 24
    :cond_9c
    new-instance v6, Lcom/dofamine/oxide/VideoCatalog$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/dofamine/oxide/VideoCatalog$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v6}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 25
    const-string v6, "recording"

    move-object/from16 v7, p0

    invoke-virtual {v7, v6, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v7, "pending_path"

    const-string v8, ""

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 26
    array-length v7, v2

    :goto_b5
    if-ge v5, v7, :cond_110

    aget-object v17, v2, v5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    if-lt v8, v4, :cond_c0

    goto :goto_110

    :cond_c0
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_10d

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_10d

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v8

    invoke-static {v8}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v8

    if-nez v8, :cond_10d

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10d

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f3

    goto :goto_10d

    :cond_f3
    new-instance v8, Lcom/dofamine/oxide/VideoCatalog$Clip;

    invoke-static/range {v17 .. v17}, Lcom/dofamine/oxide/RecordedVideoProvider;->uri(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->length()J

    move-result-wide v11

    const-wide/16 v13, 0x0

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->lastModified()J

    move-result-wide v15

    invoke-direct/range {v8 .. v17}, Lcom/dofamine/oxide/VideoCatalog$Clip;-><init>(Landroid/net/Uri;Ljava/lang/String;JJJLjava/io/File;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10d
    :goto_10d
    add-int/lit8 v5, v5, 0x1

    goto :goto_b5

    .line 28
    :cond_110
    :goto_110
    return-object v0
.end method

.method static thumbnail(Landroid/content/Context;Lcom/dofamine/oxide/VideoCatalog$Clip;)Landroid/graphics/Bitmap;
    .registers 6

    .line 31
    iget-object v0, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->file:Ljava/io/File;

    if-eqz v0, :cond_10

    iget-object p0, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->file:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    invoke-static {p0, p1}, Landroid/media/ThumbnailUtils;->createVideoThumbnail(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 32
    :cond_10
    const/4 v0, 0x0

    :try_start_11
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    iget-object p1, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->uri:Landroid/net/Uri;

    new-instance v1, Landroid/util/Size;

    const/16 v2, 0x140

    const/16 v3, 0xb4

    invoke-direct {v1, v2, v3}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {p0, p1, v1, v0}, Landroid/content/ContentResolver;->loadThumbnail(Landroid/net/Uri;Landroid/util/Size;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_24} :catch_27
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_24} :catch_25

    return-object p0

    :catch_25
    move-exception p0

    goto :goto_28

    :catch_27
    move-exception p0

    :goto_28
    return-object v0
.end method

###### Class com.dofamine.oxide.VideoCatalog.Clip (com.dofamine.oxide.VideoCatalog$Clip)
.class final Lcom/dofamine/oxide/VideoCatalog$Clip;
.super Ljava/lang/Object;
.source "VideoCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/VideoCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Clip"
.end annotation


# instance fields
.field final date:J

.field final duration:J

.field final file:Ljava/io/File;

.field final name:Ljava/lang/String;

.field final size:J

.field final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/net/Uri;Ljava/lang/String;JJJLjava/io/File;)V
    .registers 10

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/VideoCatalog$Clip;->uri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/dofamine/oxide/VideoCatalog$Clip;->name:Ljava/lang/String;

    iput-wide p3, p0, Lcom/dofamine/oxide/VideoCatalog$Clip;->size:J

    iput-wide p5, p0, Lcom/dofamine/oxide/VideoCatalog$Clip;->duration:J

    iput-wide p7, p0, Lcom/dofamine/oxide/VideoCatalog$Clip;->date:J

    iput-object p9, p0, Lcom/dofamine/oxide/VideoCatalog$Clip;->file:Ljava/io/File;

    return-void
.end method

###### Class com.dofamine.oxide.VideoCatalog$$ExternalSyntheticLambda0 (com.dofamine.oxide.VideoCatalog$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/VideoCatalog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    invoke-static {p1, p2}, Lcom/dofamine/oxide/VideoCatalog;->lambda$list$0(Ljava/io/File;Ljava/io/File;)I

    move-result p1

    return p1
.end method
