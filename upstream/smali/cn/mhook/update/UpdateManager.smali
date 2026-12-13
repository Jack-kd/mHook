.class public Lcn/mhook/update/UpdateManager;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# static fields
.field private static final KEY_IGNORED:Ljava/lang/String; = "ignored_version"

.field private static final PREFS:Ljava/lang/String; = "update_prefs"


# direct methods
.method static bridge synthetic -$$Nest$smfireDone(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/update/UpdateManager;->fireDone(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smopenBrowser(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/update/UpdateManager;->openBrowser(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowError(Landroid/app/Activity;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/update/UpdateManager;->showError(Landroid/app/Activity;Ljava/lang/Throwable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowResult(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;ZLjava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcn/mhook/update/UpdateManager;->showResult(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;ZLjava/lang/Runnable;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkAndShow(Landroid/app/Activity;Z)V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-static {p0, p1, v0}, Lcn/mhook/update/UpdateManager;->checkAndShow(Landroid/app/Activity;ZLjava/lang/Runnable;)V

    return-void
.end method

.method public static checkAndShow(Landroid/app/Activity;ZLjava/lang/Runnable;)V
    .locals 2

    .line 64
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/update/UpdateManager$1;

    invoke-direct {v1, p0, p1, p2}, Lcn/mhook/update/UpdateManager$1;-><init>(Landroid/app/Activity;ZLjava/lang/Runnable;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 87
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static currentVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 39
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 41
    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method private static fireDone(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 93
    :cond_0
    new-instance v0, Lcn/mhook/update/UpdateManager$2;

    invoke-direct {v0, p1}, Lcn/mhook/update/UpdateManager$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static ignoredVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 24
    :try_start_0
    const-string/jumbo v1, "update_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "ignored_version"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static openBrowser(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 220
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    .line 221
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 222
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 224
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u65e0\u6cd5\u6253\u5f00\u6d4f\u89c8\u5668\uff1a"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tamsiree/rxkit/view/RxToast;->error(Ljava/lang/String;)V

    return-void
.end method

.method public static setIgnoredVersion(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 32
    :try_start_0
    const-string/jumbo v0, "update_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "ignored_version"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static showError(Landroid/app/Activity;Ljava/lang/Throwable;)V
    .locals 3

    .line 147
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u68c0\u67e5\u66f4\u65b0\u5931\u8d25"

    .line 148
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u65e0\u6cd5\u83b7\u53d6\u6700\u65b0\u7248\u672c\u4fe1\u606f\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5\u3002"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcn/mhook/update/UpdateManager$6;

    invoke-direct {v0, p0}, Lcn/mhook/update/UpdateManager$6;-><init>(Landroid/app/Activity;)V

    .line 150
    const-string/jumbo p0, "\u91cd\u8bd5"

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcn/mhook/update/UpdateManager$5;

    invoke-direct {p1}, Lcn/mhook/update/UpdateManager$5;-><init>()V

    .line 157
    const-string/jumbo v0, "\u53d6\u6d88"

    invoke-virtual {p0, v0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 163
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private static showResult(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;ZLjava/lang/Runnable;)V
    .locals 4

    .line 107
    invoke-static {p0}, Lcn/mhook/update/UpdateManager;->currentVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 108
    iget-object v1, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "v"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/update/UpdateChecker;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_1

    if-eqz p2, :cond_0

    .line 111
    invoke-static {p0, v0, p3}, Lcn/mhook/update/UpdateManager;->showUpToDate(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 113
    :cond_0
    invoke-static {p0, p3}, Lcn/mhook/update/UpdateManager;->fireDone(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void

    :cond_1
    if-nez p2, :cond_2

    .line 118
    iget-object v0, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    invoke-static {p0}, Lcn/mhook/update/UpdateManager;->ignoredVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 119
    invoke-static {p0, p3}, Lcn/mhook/update/UpdateManager;->fireDone(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void

    .line 122
    :cond_2
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/update/UpdateManager;->showUpdate(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;ZLjava/lang/Runnable;)V

    return-void
.end method

.method private static showUpToDate(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 126
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo p0, "\u5df2\u662f\u6700\u65b0\u7248\u672c"

    .line 127
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5f53\u524d\u5df2\u662f\u6700\u65b0\u7248\u672c v"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 128
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcn/mhook/update/UpdateManager$3;

    invoke-direct {p1}, Lcn/mhook/update/UpdateManager$3;-><init>()V

    .line 129
    const-string/jumbo v0, "\u77e5\u9053\u4e86"

    invoke-virtual {p0, v0, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 135
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 137
    new-instance p1, Lcn/mhook/update/UpdateManager$4;

    invoke-direct {p1, p2}, Lcn/mhook/update/UpdateManager$4;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 143
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private static showUpdate(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;ZLjava/lang/Runnable;)V
    .locals 5

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5f53\u524d\u7248\u672c\uff1av"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 169
    invoke-static {p0}, Lcn/mhook/update/UpdateManager;->currentVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u6700\u65b0\u7248\u672c\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    iget-object v1, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    iget-object v1, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->publishedAt:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->publishedAt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-lt v1, v2, :cond_0

    .line 172
    const-string v1, "\n\u53d1\u5e03\u65e5\u671f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->publishedAt:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    :cond_0
    iget-object v1, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->body:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->body:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 175
    const-string v1, "\n\n\u2500\u2500 \u66f4\u65b0\u65e5\u5fd7 \u2500\u2500\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->body:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u53d1\u73b0\u65b0\u7248\u672c "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 178
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 179
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/update/UpdateManager$7;

    invoke-direct {v1}, Lcn/mhook/update/UpdateManager$7;-><init>()V

    .line 180
    const-string/jumbo v2, "\u6682\u4e0d\u66f4\u65b0"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    if-nez p2, :cond_2

    .line 188
    new-instance p2, Lcn/mhook/update/UpdateManager$8;

    invoke-direct {p2, p0, p1}, Lcn/mhook/update/UpdateManager$8;-><init>(Landroid/app/Activity;Lcn/mhook/update/UpdateChecker$ReleaseInfo;)V

    const-string/jumbo v1, "\u4e0d\u518d\u63d0\u793a"

    invoke-virtual {v0, v1, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 197
    :cond_2
    new-instance p2, Lcn/mhook/update/UpdateManager$9;

    invoke-direct {p2, p1, p0}, Lcn/mhook/update/UpdateManager$9;-><init>(Lcn/mhook/update/UpdateChecker$ReleaseInfo;Landroid/app/Activity;)V

    const-string/jumbo p0, "\u4e0b\u8f7d\u66f4\u65b0"

    invoke-virtual {v0, p0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 208
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 209
    new-instance p1, Lcn/mhook/update/UpdateManager$10;

    invoke-direct {p1, p3}, Lcn/mhook/update/UpdateManager$10;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 215
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
