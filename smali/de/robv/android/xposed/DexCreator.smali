###### Class de.robv.android.xposed.DexCreator (de.robv.android.xposed.DexCreator)
.class public Lde/robv/android/xposed/DexCreator;
.super Ljava/lang/Object;
.source "DexCreator.java"


# static fields
.field public static DALVIK_CACHE:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 26
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "dalvik-cache"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/robv/android/xposed/DexCreator;->DALVIK_CACHE:Ljava/io/File;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/lang/String;Ljava/lang/Class;)Ljava/nio/ByteBuffer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/nio/ByteBuffer;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "xposed.dummy."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "SuperClass"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lde/robv/android/xposed/DexCreator;->create(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static create(Ljava/lang/String;Ljava/lang/String;)[B
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 116
    :goto_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "L"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x2e

    const/16 v6, 0x2f

    invoke-virtual {p0, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ";"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/DexCreator;->stringToBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 117
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/DexCreator;->stringToBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 118
    array-length p1, v3

    array-length v4, p0

    add-int/2addr p1, v4

    neg-int v4, p1

    and-int/lit8 v4, v4, 0x3

    add-int/2addr p1, v4

    .line 122
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const-string v6, "dex\n035\u0000"

    .line 125
    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/16 v6, 0x18

    new-array v6, v6, [B

    .line 126
    invoke-virtual {v5, v6}, Ljava/io/ByteArrayOutputStream;->write([B)V

    add-int/lit16 v6, p1, 0xfc

    .line 127
    invoke-static {v5, v6}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    const/16 v6, 0x70

    .line 128
    invoke-static {v5, v6}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    const v7, 0x12345678

    .line 129
    invoke-static {v5, v7}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 130
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 131
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    add-int/lit16 v7, p1, 0xa4

    .line 132
    invoke-static {v5, v7}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    const/4 v8, 0x2

    .line 133
    invoke-static {v5, v8}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 134
    invoke-static {v5, v6}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 135
    invoke-static {v5, v8}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    const/16 v9, 0x78

    .line 136
    invoke-static {v5, v9}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 137
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 138
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 139
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 140
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 141
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 142
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 143
    invoke-static {v5, v1}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    const/16 v10, 0x80

    .line 144
    invoke-static {v5, v10}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    add-int/lit8 v11, p1, 0x5c

    .line 145
    invoke-static {v5, v11}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    const/16 v11, 0xa0

    .line 146
    invoke-static {v5, v11}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 149
    invoke-static {v5, v11}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    if-eqz v0, :cond_b8

    .line 150
    array-length v12, v3

    goto :goto_b9

    :cond_b8
    array-length v12, p0

    :goto_b9
    add-int/2addr v12, v11

    invoke-static {v5, v12}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 153
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 154
    invoke-static {v5, v1}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    xor-int/lit8 v12, v0, 0x1

    .line 157
    invoke-static {v5, v12}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 158
    invoke-static {v5, v1}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 159
    invoke-static {v5, v0}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 160
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    const/4 v12, -0x1

    .line 161
    invoke-static {v5, v12}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 162
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 163
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 164
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    if-eqz v0, :cond_e2

    move-object v12, v3

    goto :goto_e3

    :cond_e2
    move-object v12, p0

    .line 167
    :goto_e3
    invoke-virtual {v5, v12}, Ljava/io/ByteArrayOutputStream;->write([B)V

    if-eqz v0, :cond_e9

    move-object v3, p0

    .line 168
    :cond_e9
    invoke-virtual {v5, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 169
    new-array p0, v4, [B

    invoke-virtual {v5, p0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 172
    invoke-static {v5, v2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    const/4 p0, 0x7

    .line 175
    invoke-static {v5, p0}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 176
    invoke-static {v5, v2, v1, v2}, Lde/robv/android/xposed/DexCreator;->writeMapItem(Ljava/io/OutputStream;III)V

    .line 177
    invoke-static {v5, v1, v8, v6}, Lde/robv/android/xposed/DexCreator;->writeMapItem(Ljava/io/OutputStream;III)V

    .line 178
    invoke-static {v5, v8, v8, v9}, Lde/robv/android/xposed/DexCreator;->writeMapItem(Ljava/io/OutputStream;III)V

    const/4 p0, 0x6

    .line 179
    invoke-static {v5, p0, v1, v10}, Lde/robv/android/xposed/DexCreator;->writeMapItem(Ljava/io/OutputStream;III)V

    const/16 p0, 0x2002

    .line 180
    invoke-static {v5, p0, v8, v11}, Lde/robv/android/xposed/DexCreator;->writeMapItem(Ljava/io/OutputStream;III)V

    const/16 p0, 0x1003

    add-int/2addr p1, v11

    .line 181
    invoke-static {v5, p0, v1, p1}, Lde/robv/android/xposed/DexCreator;->writeMapItem(Ljava/io/OutputStream;III)V

    const/16 p0, 0x1000

    .line 182
    invoke-static {v5, p0, v1, v7}, Lde/robv/android/xposed/DexCreator;->writeMapItem(Ljava/io/OutputStream;III)V

    .line 184
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 185
    invoke-static {p0}, Lde/robv/android/xposed/DexCreator;->updateSignature([B)V

    .line 186
    invoke-static {p0}, Lde/robv/android/xposed/DexCreator;->updateChecksum([B)V

    return-object p0
.end method

.method public static ensure(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v0}, Lde/robv/android/xposed/XposedHelpers;->inputStreamToByteArray(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 62
    invoke-static {v0, p1, p2}, Lde/robv/android/xposed/DexCreator;->matches([BLjava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    return-object p0

    .line 65
    :cond_10
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_13} :catch_14

    goto :goto_17

    .line 68
    :catch_14
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 72
    :goto_17
    invoke-static {p1, p2}, Lde/robv/android/xposed/DexCreator;->create(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    .line 73
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 74
    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 75
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    return-object p0
.end method

.method public static ensure(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/File;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/io/File;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-static {p0}, Lde/robv/android/xposed/DexCreator;->getDefaultFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p0, p1}, Lde/robv/android/xposed/DexCreator;->ensure(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static ensure(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Ljava/io/File;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/io/File;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-virtual {p2, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 43
    :try_start_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "xposed.dummy."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "SuperClass"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lde/robv/android/xposed/DexCreator;->ensure(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/File;

    move-result-object p0
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_20} :catch_21

    return-object p0

    :catch_21
    move-exception p1

    .line 45
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to create a superclass for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 39
    :cond_39
    new-instance v0, Ljava/lang/ClassCastException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot initialize "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " because "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " does not extend "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getDefaultFile(Ljava/lang/String;)Ljava/io/File;
    .registers 5

    .line 30
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/robv/android/xposed/DexCreator;->DALVIK_CACHE:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dreamland_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2e

    invoke-virtual {p0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".dex"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static matches([BLjava/lang/String;Ljava/lang/String;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 85
    :goto_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "L"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x2e

    const/16 v6, 0x2f

    invoke-virtual {p1, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ";"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/DexCreator;->stringToBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 86
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/DexCreator;->stringToBytes(Ljava/lang/String;)[B

    move-result-object p1

    const/16 p2, 0xa0

    .line 89
    array-length v4, v3

    add-int/2addr v4, p2

    array-length v5, p1

    add-int/2addr v4, v5

    array-length v5, p0

    if-lt v4, v5, :cond_51

    return v2

    :cond_51
    if-eqz v0, :cond_55

    move-object v4, v3

    goto :goto_56

    :cond_55
    move-object v4, p1

    .line 93
    :goto_56
    array-length v5, v4

    const/4 v6, 0x0

    :goto_58
    if-ge v6, v5, :cond_67

    aget-byte v7, v4, v6

    add-int/lit8 v8, p2, 0x1

    .line 94
    aget-byte p2, p0, p2

    if-eq p2, v7, :cond_63

    return v2

    :cond_63
    add-int/lit8 v6, v6, 0x1

    move p2, v8

    goto :goto_58

    :cond_67
    if-eqz v0, :cond_6a

    move-object v3, p1

    .line 99
    :cond_6a
    array-length p1, v3

    const/4 v0, 0x0

    :goto_6c
    if-ge v0, p1, :cond_7b

    aget-byte v4, v3, v0

    add-int/lit8 v5, p2, 0x1

    .line 100
    aget-byte p2, p0, p2

    if-eq p2, v4, :cond_77

    return v2

    :cond_77
    add-int/lit8 v0, v0, 0x1

    move p2, v5

    goto :goto_6c

    :cond_7b
    return v1
.end method

.method private static stringToBytes(Ljava/lang/String;)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 235
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/DexCreator;->writeUleb128(Ljava/io/OutputStream;I)V

    .line 237
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/4 p0, 0x0

    .line 238
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 239
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static updateChecksum([B)V
    .registers 4

    .line 203
    new-instance v0, Ljava/util/zip/Adler32;

    invoke-direct {v0}, Ljava/util/zip/Adler32;-><init>()V

    .line 204
    array-length v1, p0

    const/16 v2, 0xc

    sub-int/2addr v1, v2

    invoke-virtual {v0, p0, v2, v1}, Ljava/util/zip/Adler32;->update([BII)V

    .line 205
    invoke-virtual {v0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v0

    long-to-int v1, v0

    and-int/lit16 v0, v1, 0xff

    int-to-byte v0, v0

    const/16 v2, 0x8

    .line 206
    aput-byte v0, p0, v2

    shr-int/lit8 v0, v1, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/16 v2, 0x9

    .line 207
    aput-byte v0, p0, v2

    shr-int/lit8 v0, v1, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/16 v2, 0xa

    .line 208
    aput-byte v0, p0, v2

    shr-int/lit8 v0, v1, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/16 v1, 0xb

    .line 209
    aput-byte v0, p0, v1

    return-void
.end method

.method private static updateSignature([B)V
    .registers 4

    :try_start_0
    const-string v0, "SHA-1"

    .line 193
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 194
    array-length v1, p0

    const/16 v2, 0x20

    sub-int/2addr v1, v2

    invoke-virtual {v0, p0, v2, v1}, Ljava/security/MessageDigest;->update([BII)V

    const/16 v1, 0xc

    const/16 v2, 0x14

    .line 195
    invoke-virtual {v0, p0, v1, v2}, Ljava/security/MessageDigest;->digest([BII)I
    :try_end_14
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_14} :catch_17
    .catch Ljava/security/DigestException; {:try_start_0 .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception p0

    goto :goto_18

    :catch_17
    move-exception p0

    .line 197
    :goto_18
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static writeInt(Ljava/io/OutputStream;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x8

    .line 222
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x10

    .line 223
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    shr-int/lit8 p1, p1, 0x18

    .line 224
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method private static writeMapItem(Ljava/io/OutputStream;III)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    invoke-static {p0, p1}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 229
    invoke-static {p0, p2}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    .line 230
    invoke-static {p0, p3}, Lde/robv/android/xposed/DexCreator;->writeInt(Ljava/io/OutputStream;I)V

    return-void
.end method

.method private static writeUleb128(Ljava/io/OutputStream;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    const/16 v0, 0x7f

    if-le p1, v0, :cond_e

    and-int/lit8 v0, p1, 0x7f

    or-int/lit16 v0, v0, 0x80

    .line 214
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 p1, p1, 0x7

    goto :goto_0

    .line 217
    :cond_e
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method
