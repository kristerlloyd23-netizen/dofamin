###### Class com.imuxuan.floatingview.utils.EnContext (com.imuxuan.floatingview.utils.EnContext)
.class public Lcom/imuxuan/floatingview/utils/EnContext;
.super Ljava/lang/Object;
.source "EnContext.java"


# static fields
.field private static final INSTANCE:Landroid/app/Application;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    const-string v2, "android.app.AppGlobals"

    .line 15
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getInitialApplication"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Application;
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_18} :catch_29
    .catchall {:try_start_2 .. :try_end_18} :catchall_25

    if-eqz v2, :cond_1b

    goto :goto_49

    .line 17
    :cond_1b
    :try_start_1b
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Static initialization of Applications must be on main thread."

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_23} :catch_23
    .catchall {:try_start_1b .. :try_end_23} :catchall_4c

    :catch_23
    move-exception v3

    goto :goto_2b

    :catchall_25
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    goto :goto_4d

    :catch_29
    move-exception v3

    move-object v2, v0

    .line 19
    :goto_2b
    :try_start_2b
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_4c

    :try_start_2e
    const-string v4, "android.app.ActivityThread"

    .line 21
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "currentApplication"

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_44} :catch_46
    .catchall {:try_start_2e .. :try_end_44} :catchall_4c

    move-object v2, v0

    goto :goto_49

    .line 23
    :catch_46
    :try_start_46
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_4c

    .line 26
    :goto_49
    sput-object v2, Lcom/imuxuan/floatingview/utils/EnContext;->INSTANCE:Landroid/app/Application;

    return-void

    :catchall_4c
    move-exception v0

    :goto_4d
    sput-object v2, Lcom/imuxuan/floatingview/utils/EnContext;->INSTANCE:Landroid/app/Application;

    throw v0
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Landroid/app/Application;
    .registers 1

    .line 31
    sget-object v0, Lcom/imuxuan/floatingview/utils/EnContext;->INSTANCE:Landroid/app/Application;

    return-object v0
.end method
