###### Class top.niunaijun.blackboxa.importer.TransactionCompat (top.niunaijun.blackboxa.importer.TransactionCompat)
.class public final Ltop/niunaijun/blackboxa/importer/TransactionCompat;
.super Ljava/lang/Object;
.source "TransactionCompat.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 18
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 19
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_8
    if-eqz v1, :cond_1f

    .line 20
    :try_start_a
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_16
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_16} :catch_19
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_16} :catch_17

    return-object p0

    .line 21
    :catch_17
    move-exception p0

    return-object v0

    :catch_19
    move-exception v2

    .line 19
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_8

    .line 22
    :cond_1f
    return-object v0
.end method

.method public static items(Ljava/lang/Object;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 25
    const-string v0, "mTransactionItems"

    invoke-static {p0, v0}, Ltop/niunaijun/blackboxa/importer/TransactionCompat;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 26
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_d

    check-cast v0, Ljava/util/List;

    return-object v0

    .line 27
    :cond_d
    const-string v0, "mActivityCallbacks"

    invoke-static {p0, v0}, Ltop/niunaijun/blackboxa/importer/TransactionCompat;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 28
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_1a

    check-cast p0, Ljava/util/List;

    goto :goto_1e

    :cond_1a
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    :goto_1e
    return-object p0
.end method

.method public static launch(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 31
    invoke-static {p0}, Ltop/niunaijun/blackboxa/importer/TransactionCompat;->items(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.app.servertransaction.LaunchActivityItem"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    return-object v0

    .line 32
    :cond_25
    const/4 p0, 0x0

    return-object p0
.end method

.method public static token(Ljava/lang/Object;Ljava/lang/Object;)Landroid/os/IBinder;
    .registers 4

    .line 35
    const-string v0, "mActivityToken"

    invoke-static {p0, v0}, Ltop/niunaijun/blackboxa/importer/TransactionCompat;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 36
    instance-of v1, p0, Landroid/os/IBinder;

    if-nez v1, :cond_e

    invoke-static {p1, v0}, Ltop/niunaijun/blackboxa/importer/TransactionCompat;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 37
    :cond_e
    instance-of p1, p0, Landroid/os/IBinder;

    if-eqz p1, :cond_15

    check-cast p0, Landroid/os/IBinder;

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return-object p0
.end method

.method public static updateLaunch(Ljava/lang/Object;Landroid/content/Intent;Landroid/content/pm/ActivityInfo;)V
    .registers 5

    .line 11
    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.app.servertransaction.LaunchActivityItem"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_3f

    .line 13
    :cond_13
    :try_start_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mIntent"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 14
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "mInfo"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_34} :catch_36

    .line 15
    nop

    .line 16
    return-void

    .line 15
    :catch_36
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot update launch transaction"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 11
    :cond_3f
    :goto_3f
    return-void
.end method
