###### Class com.dofamine.oxide.RecordingControlActivity (com.dofamine.oxide.RecordingControlActivity)
.class public final Lcom/dofamine/oxide/RecordingControlActivity;
.super Landroid/app/Activity;
.source "RecordingControlActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 6
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance p1, Lcom/dofamine/oxide/KeyAccess;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result p1

    if-nez p1, :cond_12

    invoke-virtual {p0}, Lcom/dofamine/oxide/RecordingControlActivity;->finish()V

    return-void

    .line 7
    :cond_12
    invoke-virtual {p0}, Lcom/dofamine/oxide/RecordingControlActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "action"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "stop"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_46

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "com.dofamine.oxide.RECORD_STOP"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/RecordingControlActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    invoke-virtual {p0}, Lcom/dofamine/oxide/RecordingControlActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "com.catsbit.oxidesurvivalisland"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_93

    :try_start_40
    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/RecordingControlActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_43} :catch_44

    goto :goto_93

    :catch_44
    move-exception p1

    goto :goto_93

    .line 8
    :cond_46
    invoke-virtual {p0}, Lcom/dofamine/oxide/RecordingControlActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "profiles"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69

    const-string v0, "layout"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69

    const-string v0, "history"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    goto :goto_69

    :cond_67
    const-string p1, "config"

    :cond_69
    :goto_69
    const-string v0, "navigation"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dofamine/oxide/RecordingControlActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pending_panel"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/dofamine/oxide/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "recorder_action"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/RecordingControlActivity;->startActivity(Landroid/content/Intent;)V

    .line 9
    :cond_93
    :goto_93
    invoke-virtual {p0}, Lcom/dofamine/oxide/RecordingControlActivity;->finish()V

    .line 10
    return-void
.end method
