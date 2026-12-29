###### Class com.dofamine.oxide.UnityCrashReports (com.dofamine.oxide.UnityCrashReports)
.class final Lcom/dofamine/oxide/UnityCrashReports;
.super Ljava/lang/Object;
.source "UnityCrashReports.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static quarantine(Ljava/io/File;)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 9
    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 10
    if-eqz v0, :cond_a1

    .line 11
    nop

    .line 12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 13
    array-length v2, v0

    move v3, v1

    :goto_28
    if-ge v1, v2, :cond_a0

    aget-object v4, v0, v1

    .line 14
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_33

    goto :goto_9d

    .line 15
    :cond_33
    new-instance v5, Ljava/io/File;

    const-string v6, "PerformanceReporting/active_report"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 16
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_9d

    invoke-virtual {v5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4b

    goto :goto_9d

    .line 18
    :cond_4b
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 19
    :try_start_50
    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v6

    const/16 v7, 0x55

    if-ne v6, v7, :cond_8f

    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v6

    const/16 v7, 0x4e

    if-ne v6, v7, :cond_8f

    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v6
    :try_end_64
    .catchall {:try_start_50 .. :try_end_64} :catchall_93

    const/16 v7, 0x43

    if-eq v6, v7, :cond_69

    goto :goto_8f

    .line 20
    :cond_69
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 21
    const-string v4, ".backup"

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    const-string v7, "native-report-"

    invoke-static {v7, v4, v6}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    .line 22
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v6

    if-eqz v6, :cond_87

    invoke-virtual {v5, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_87

    .line 24
    add-int/lit8 v3, v3, 0x1

    goto :goto_9d

    .line 23
    :cond_87
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043f\u0440\u0435\u0434\u044b\u0434\u0443\u0449\u0438\u0439 \u043e\u0442\u0447\u0451\u0442 \u043e \u0441\u0431\u043e\u0435 Unity"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :cond_8f
    :goto_8f
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 19
    goto :goto_9d

    .line 18
    :catchall_93
    move-exception p0

    :try_start_94
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_97
    .catchall {:try_start_94 .. :try_end_97} :catchall_98

    goto :goto_9c

    :catchall_98
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9c
    throw p0

    .line 13
    :cond_9d
    :goto_9d
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 26
    :cond_a0
    return v3

    .line 10
    :cond_a1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u043e\u0442\u0447\u0451\u0442\u044b Unity"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
