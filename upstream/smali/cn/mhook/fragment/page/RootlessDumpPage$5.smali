.class Lcn/mhook/fragment/page/RootlessDumpPage$5;
.super Ljava/lang/Object;
.source "RootlessDumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/RootlessDumpPage;->startPatch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/RootlessDumpPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/RootlessDumpPage;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 155
    const-string v0, "npatch/DumpModule.apk"

    const-string v1, "UTF-8"

    .line 0
    const-string/jumbo v2, "target_"

    const/4 v3, 0x0

    .line 155
    :try_start_0
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ".apk"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 156
    iget-object v2, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v5, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetapkUri(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 157
    :try_start_1
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    const/16 v6, 0x2000

    .line 158
    :try_start_2
    new-array v6, v6, [B

    .line 160
    :goto_0
    invoke-virtual {v2, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_0

    invoke-virtual {v5, v6, v3, v7}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    goto :goto_0

    .line 161
    :cond_0
    :try_start_3
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    if-eqz v2, :cond_1

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 162
    :cond_1
    iget-object v2, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u5df2\u590d\u5236 APK \u5230\u5de5\u4f5c\u76ee\u5f55\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " B"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V

    .line 164
    new-instance v2, Ljava/io/File;

    iget-object v5, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-direct {v2, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 165
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_5

    .line 166
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 167
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 168
    :cond_2
    iget-object v5, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    .line 169
    invoke-virtual {v5, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    .line 170
    :try_start_5
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const/high16 v6, 0x10000

    .line 171
    :try_start_6
    new-array v6, v6, [B

    .line 173
    :goto_1
    invoke-virtual {v0, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-eq v7, v8, :cond_3

    invoke-virtual {v5, v6, v3, v7}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_1

    .line 174
    :cond_3
    :try_start_7
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v0, :cond_5

    :try_start_8
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    goto :goto_4

    :catchall_0
    move-exception v1

    .line 169
    :try_start_9
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    :try_start_a
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_4

    :try_start_b
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_c
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw v1

    .line 176
    :cond_5
    :goto_4
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    const-string/jumbo v5, "\u52a8\u6001\u5206\u6790\u6a21\u5757\u5c31\u7eea"

    invoke-static {v0, v5}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V

    .line 178
    new-instance v0, Ljava/io/File;

    iget-object v5, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v5

    const-string v6, "npatch_out"

    invoke-direct {v0, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 179
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 180
    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 181
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    .line 184
    :try_start_d
    new-instance v8, Ljava/io/PrintStream;

    const/4 v9, 0x1

    invoke-direct {v8, v5, v9, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/lang/String;)V

    invoke-static {v8}, Ljava/lang/System;->setErr(Ljava/io/PrintStream;)V

    .line 185
    new-instance v8, Ljava/io/PrintStream;

    invoke-direct {v8, v5, v9, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/lang/String;)V

    invoke-static {v8}, Ljava/lang/System;->setOut(Ljava/io/PrintStream;)V

    .line 186
    iget-object v8, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v8}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v8

    invoke-static {v8, v4, v2, v0}, Lcn/mhook/npatch/NpatchEngine;->patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 188
    :try_start_e
    invoke-static {v6}, Ljava/lang/System;->setErr(Ljava/io/PrintStream;)V

    .line 189
    invoke-static {v7}, Ljava/lang/System;->setOut(Ljava/io/PrintStream;)V

    .line 191
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-lez v2, :cond_6

    .line 192
    iget-object v2, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    invoke-direct {v4, v5, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v2, v4}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V

    .line 194
    :cond_6
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "patch \u5b8c\u6210\uff1a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V

    .line 196
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1, v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$mexportToDownload(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 197
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    if-eqz v0, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u5df2\u5bfc\u51fa\uff1a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_7
    const-string/jumbo v2, "\u5bfc\u51fa\u5931\u8d25"

    :goto_5
    invoke-static {v1, v2}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V

    .line 198
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/RootlessDumpPage$5$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/RootlessDumpPage$5$1;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage$5;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .line 217
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v0, v3}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fputbusy(Lcn/mhook/fragment/page/RootlessDumpPage;Z)V

    .line 218
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$5$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/RootlessDumpPage$5$3;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage$5;)V

    :goto_6
    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_4
    move-exception v0

    .line 188
    :try_start_f
    invoke-static {v6}, Ljava/lang/System;->setErr(Ljava/io/PrintStream;)V

    .line 189
    invoke-static {v7}, Ljava/lang/System;->setOut(Ljava/io/PrintStream;)V

    .line 190
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    :catchall_5
    move-exception v0

    .line 156
    :try_start_10
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v1

    :try_start_11
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :catchall_7
    move-exception v0

    if-eqz v2, :cond_8

    :try_start_12
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v1

    :try_start_13
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_8
    throw v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    :catchall_9
    move-exception v0

    .line 209
    :try_start_14
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u5931\u8d25\uff1a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V

    .line 210
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/RootlessDumpPage$5$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/RootlessDumpPage$5$2;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage$5;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    .line 217
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v0, v3}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fputbusy(Lcn/mhook/fragment/page/RootlessDumpPage;Z)V

    .line 218
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$5$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/RootlessDumpPage$5$3;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage$5;)V

    goto :goto_6

    :catchall_a
    move-exception v0

    .line 217
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1, v3}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fputbusy(Lcn/mhook/fragment/page/RootlessDumpPage;Z)V

    .line 218
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$5;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/RootlessDumpPage$5$3;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/RootlessDumpPage$5$3;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage$5;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 224
    throw v0
.end method
