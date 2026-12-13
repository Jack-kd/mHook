.class Lcn/mhook/activity/ai/AiActivity$10;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->handlePickedApk(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiActivity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/AiActivity$10;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "ai_target_"

    .line 150
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-virtual {v2}, Lcn/mhook/activity/ai/AiActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".apk"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-virtual {v0}, Lcn/mhook/activity/ai/AiActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity$10;->val$uri:Landroid/net/Uri;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 152
    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/high16 v3, 0x10000

    .line 153
    :try_start_2
    new-array v3, v3, [B

    .line 155
    :goto_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x0

    if-eq v4, v5, :cond_0

    invoke-virtual {v2, v3, v6, v4}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 156
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v0, :cond_1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 157
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    .line 158
    invoke-virtual {v0}, Lcn/mhook/activity/ai/AiActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v6}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 159
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    move-object v2, v1

    goto :goto_1

    .line 160
    :cond_2
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    :goto_1
    if-eqz v0, :cond_3

    .line 163
    :try_start_5
    iget-object v3, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v3, :cond_3

    .line 164
    iget-object v3, p0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-virtual {v3}, Lcn/mhook/activity/ai/AiActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v1, v0

    :catchall_0
    :cond_3
    if-eqz v1, :cond_4

    .line 168
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_4
    if-nez v2, :cond_5

    const-string v1, ""

    goto :goto_2

    :cond_5
    move-object v1, v2

    .line 169
    :cond_6
    :goto_2
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    new-instance v3, Lcn/mhook/activity/ai/AiActivity$10$1;

    invoke-direct {v3, p0, v2, v1}, Lcn/mhook/activity/ai/AiActivity$10$1;-><init>(Lcn/mhook/activity/ai/AiActivity$10;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcn/mhook/activity/ai/AiActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_5

    :catchall_1
    move-exception v1

    .line 151
    :try_start_7
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v2

    :try_start_8
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v1

    if-eqz v0, :cond_7

    :try_start_9
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v0

    :try_start_a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 184
    :catchall_5
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity$10;->this$0:Lcn/mhook/activity/ai/AiActivity;

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$10$2;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$10$2;-><init>(Lcn/mhook/activity/ai/AiActivity$10;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/ai/AiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_5
    return-void
.end method
