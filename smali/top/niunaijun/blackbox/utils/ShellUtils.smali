###### Class top.niunaijun.blackbox.utils.ShellUtils (top.niunaijun.blackbox.utils.ShellUtils)
.class public Ltop/niunaijun/blackbox/utils/ShellUtils;
.super Ljava/lang/Object;
.source "ShellUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;
    }
.end annotation


# static fields
.field public static final COMMAND_EXIT:Ljava/lang/String; = "exit\n"

.field public static final COMMAND_LINE_END:Ljava/lang/String; = "\n"

.field public static final COMMAND_SH:Ljava/lang/String; = "sh"

.field public static final COMMAND_SU:Ljava/lang/String; = "su"


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public static checkRootPermission()Z
    .registers 3

    const-string v0, "echo root"

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 27
    invoke-static {v0, v1, v2}, Ltop/niunaijun/blackbox/utils/ShellUtils;->execCommand(Ljava/lang/String;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;

    move-result-object v0

    iget v0, v0, Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;->result:I

    if-nez v0, :cond_d

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    return v1
.end method

.method public static execCommand(Ljava/lang/String;Z)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;
    .registers 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    .line 40
    invoke-static {v1, p1, v0}, Ltop/niunaijun/blackbox/utils/ShellUtils;->execCommand([Ljava/lang/String;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand(Ljava/lang/String;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 79
    invoke-static {v0, p1, p2}, Ltop/niunaijun/blackbox/utils/ShellUtils;->execCommand([Ljava/lang/String;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand(Ljava/util/List;Z)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_d

    :cond_4
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 53
    invoke-interface {p0, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    :goto_d
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Ltop/niunaijun/blackbox/utils/ShellUtils;->execCommand([Ljava/lang/String;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand(Ljava/util/List;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZZ)",
            "Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_d

    :cond_4
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 93
    invoke-interface {p0, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    :goto_d
    invoke-static {p0, p1, p2}, Ltop/niunaijun/blackbox/utils/ShellUtils;->execCommand([Ljava/lang/String;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand([Ljava/lang/String;Z)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;
    .registers 3

    const/4 v0, 0x1

    .line 65
    invoke-static {p0, p1, v0}, Ltop/niunaijun/blackbox/utils/ShellUtils;->execCommand([Ljava/lang/String;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand([Ljava/lang/String;ZZ)Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;
    .registers 11

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eqz p0, :cond_14d

    .line 109
    array-length v2, p0

    if-nez v2, :cond_9

    goto/16 :goto_14d

    .line 117
    :cond_9
    :try_start_9
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    if-eqz p1, :cond_12

    const-string p1, "su"

    goto :goto_14

    :cond_12
    const-string p1, "sh"

    :goto_14
    invoke-virtual {v2, p1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_18} :catch_104
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_18} :catch_e7
    .catchall {:try_start_9 .. :try_end_18} :catchall_e2

    .line 118
    :try_start_18
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_21} :catch_dd
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_21} :catch_d8
    .catchall {:try_start_18 .. :try_end_21} :catchall_d4

    .line 119
    :try_start_21
    array-length v3, p0
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_22} :catch_ce
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_22} :catch_c8
    .catchall {:try_start_21 .. :try_end_22} :catchall_c3

    const/4 v4, 0x0

    :goto_23
    const-string v5, "\n"

    if-ge v4, v3, :cond_3c

    :try_start_27
    aget-object v6, p0, v4

    if-nez v6, :cond_2c

    goto :goto_39

    .line 123
    :cond_2c
    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/io/DataOutputStream;->write([B)V

    .line 124
    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 125
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->flush()V

    :goto_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    :cond_3c
    const-string p0, "exit\n"

    .line 127
    invoke-virtual {v2, p0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 128
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->flush()V

    .line 129
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result v1
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_48} :catch_ce
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_48} :catch_c8
    .catchall {:try_start_27 .. :try_end_48} :catchall_c3

    if-eqz p2, :cond_ad

    .line 131
    :try_start_4a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4f} :catch_a5
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_4f} :catch_9d
    .catchall {:try_start_4a .. :try_end_4f} :catchall_c3

    .line 132
    :try_start_4f
    new-instance p2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_5d} :catch_93
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_5d} :catch_89
    .catchall {:try_start_4f .. :try_end_5d} :catchall_c3

    .line 134
    :goto_5d
    :try_start_5d
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_af

    .line 135
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_75
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_75} :catch_81
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_75} :catch_79
    .catchall {:try_start_5d .. :try_end_75} :catchall_76

    goto :goto_5d

    :catchall_76
    move-exception p0

    goto/16 :goto_c5

    :catch_79
    move-exception v3

    move-object v7, p1

    move-object p1, p0

    move-object p0, v3

    move-object v3, v2

    move v2, v1

    move-object v1, p2

    goto :goto_90

    :catch_81
    move-exception v3

    move-object v7, p1

    move-object p1, p0

    move-object p0, v3

    move-object v3, v2

    move v2, v1

    move-object v1, p2

    goto :goto_9a

    :catch_89
    move-exception p2

    move-object v3, v2

    move v2, v1

    move-object v1, v0

    move-object v7, p1

    move-object p1, p0

    move-object p0, p2

    :goto_90
    move-object p2, v7

    goto/16 :goto_ed

    :catch_93
    move-exception p2

    move-object v3, v2

    move v2, v1

    move-object v1, v0

    move-object v7, p1

    move-object p1, p0

    move-object p0, p2

    :goto_9a
    move-object p2, v7

    goto/16 :goto_10a

    :catch_9d
    move-exception p0

    move-object p2, p1

    move-object p1, v0

    move-object v3, v2

    move v2, v1

    move-object v1, p1

    goto/16 :goto_ed

    :catch_a5
    move-exception p0

    move-object p2, p1

    move-object p1, v0

    move-object v3, v2

    move v2, v1

    move-object v1, p1

    goto/16 :goto_10a

    :cond_ad
    move-object p0, v0

    move-object p2, p0

    .line 145
    :cond_af
    :try_start_af
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    if-eqz p2, :cond_bc

    .line 148
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_b7
    .catch Ljava/io/IOException; {:try_start_af .. :try_end_b7} :catch_b8

    goto :goto_bc

    :catch_b8
    move-exception p2

    .line 151
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_bc
    :goto_bc
    if-eqz p1, :cond_125

    .line 154
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V

    goto/16 :goto_125

    :catchall_c3
    move-exception p0

    move-object p2, v0

    :goto_c5
    move-object v0, v2

    goto/16 :goto_136

    :catch_c8
    move-exception p0

    move-object p2, p1

    move-object p1, v0

    move-object v1, p1

    move-object v3, v2

    goto :goto_ec

    :catch_ce
    move-exception p0

    move-object p2, p1

    move-object p1, v0

    move-object v1, p1

    move-object v3, v2

    goto :goto_109

    :catchall_d4
    move-exception p0

    move-object p2, v0

    goto/16 :goto_136

    :catch_d8
    move-exception p0

    move-object p2, p1

    move-object p1, v0

    move-object v1, p1

    goto :goto_eb

    :catch_dd
    move-exception p0

    move-object p2, p1

    move-object p1, v0

    move-object v1, p1

    goto :goto_108

    :catchall_e2
    move-exception p0

    move-object p1, v0

    move-object p2, p1

    goto/16 :goto_136

    :catch_e7
    move-exception p0

    move-object p1, v0

    move-object p2, p1

    move-object v1, p2

    :goto_eb
    move-object v3, v1

    :goto_ec
    const/4 v2, -0x1

    .line 141
    :goto_ed
    :try_start_ed
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_f0
    .catchall {:try_start_ed .. :try_end_f0} :catchall_132

    if-eqz v3, :cond_f8

    .line 145
    :try_start_f2
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V

    goto :goto_f8

    :catch_f6
    move-exception p0

    goto :goto_fe

    :cond_f8
    :goto_f8
    if-eqz v1, :cond_101

    .line 148
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_fd
    .catch Ljava/io/IOException; {:try_start_f2 .. :try_end_fd} :catch_f6

    goto :goto_101

    .line 151
    :goto_fe
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_101
    :goto_101
    if-eqz p2, :cond_123

    goto :goto_120

    :catch_104
    move-exception p0

    move-object p1, v0

    move-object p2, p1

    move-object v1, p2

    :goto_108
    move-object v3, v1

    :goto_109
    const/4 v2, -0x1

    .line 139
    :goto_10a
    :try_start_10a
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_10d
    .catchall {:try_start_10a .. :try_end_10d} :catchall_132

    if-eqz v3, :cond_115

    .line 145
    :try_start_10f
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V

    goto :goto_115

    :catch_113
    move-exception p0

    goto :goto_11b

    :cond_115
    :goto_115
    if-eqz v1, :cond_11e

    .line 148
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_11a
    .catch Ljava/io/IOException; {:try_start_10f .. :try_end_11a} :catch_113

    goto :goto_11e

    .line 151
    :goto_11b
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_11e
    :goto_11e
    if-eqz p2, :cond_123

    .line 154
    :goto_120
    invoke-virtual {p2}, Ljava/lang/Process;->destroy()V

    :cond_123
    move-object p0, p1

    move v1, v2

    .line 157
    :cond_125
    :goto_125
    new-instance p1, Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;

    if-nez p0, :cond_12a

    goto :goto_12e

    :cond_12a
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_12e
    invoke-direct {p1, v1, v0}, Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;-><init>(ILjava/lang/String;)V

    return-object p1

    :catchall_132
    move-exception p0

    move-object p1, p2

    move-object p2, v1

    move-object v0, v3

    :goto_136
    if-eqz v0, :cond_13e

    .line 145
    :try_start_138
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    goto :goto_13e

    :catch_13c
    move-exception p2

    goto :goto_144

    :cond_13e
    :goto_13e
    if-eqz p2, :cond_147

    .line 148
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_143
    .catch Ljava/io/IOException; {:try_start_138 .. :try_end_143} :catch_13c

    goto :goto_147

    .line 151
    :goto_144
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_147
    :goto_147
    if-eqz p1, :cond_14c

    .line 154
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V

    .line 156
    :cond_14c
    throw p0

    .line 110
    :cond_14d
    :goto_14d
    new-instance p0, Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;

    invoke-direct {p0, v1, v0}, Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;-><init>(ILjava/lang/String;)V

    return-object p0
.end method

###### Class top.niunaijun.blackbox.utils.ShellUtils.CommandResult (top.niunaijun.blackbox.utils.ShellUtils$CommandResult)
.class public Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;
.super Ljava/lang/Object;
.source "ShellUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/utils/ShellUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CommandResult"
.end annotation


# instance fields
.field public result:I

.field public successMsg:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    iput p1, p0, Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;->result:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    iput p1, p0, Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;->result:I

    .line 192
    iput-object p2, p0, Ltop/niunaijun/blackbox/utils/ShellUtils$CommandResult;->successMsg:Ljava/lang/String;

    return-void
.end method
