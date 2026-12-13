.class Lcn/mhook/fragment/page/CloudUnpackPage$10;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->download(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$out:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 344
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->val$out:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "Download/mhook_dump/"

    const/4 v1, 0x0

    .line 352
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_0

    .line 353
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 354
    const-string v3, "_display_name"

    iget-object v4, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->val$out:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    const-string v3, "mime_type"

    const-string v4, "application/zip"

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    const-string v3, "relative_path"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/mhook_dump"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    iget-object v3, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 359
    invoke-virtual {v3, v4, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_1

    .line 362
    :try_start_1
    iget-object v3, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3

    move-object v4, v1

    goto :goto_1

    .line 364
    :cond_1
    new-instance v3, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    const-string v5, "mhook_dump"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 366
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    .line 367
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 369
    :cond_2
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->val$out:Ljava/lang/String;

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 370
    :try_start_2
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :goto_1
    if-eqz v3, :cond_3

    .line 376
    :try_start_3
    iget-object v5, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v5

    iget-object v6, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->val$id:Ljava/lang/String;

    new-instance v7, Lcn/mhook/fragment/page/CloudUnpackPage$10$1;

    invoke-direct {v7, p0}, Lcn/mhook/fragment/page/CloudUnpackPage$10$1;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$10;)V

    invoke-static {v5, v6, v3, v7}, Lcn/mhook/cloud/CloudApi;->downloadTo(Landroid/content/Context;Ljava/lang/String;Ljava/io/OutputStream;Lcn/mhook/cloud/CloudApi$ProgressListener;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 392
    :try_start_4
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 395
    :catchall_0
    :try_start_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->val$out:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 396
    iget-object v5, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lcn/mhook/fragment/page/CloudUnpackPage$10$2;

    invoke-direct {v6, p0, v0}, Lcn/mhook/fragment/page/CloudUnpackPage$10$2;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$10;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_3

    .line 373
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v5, "\u65e0\u6cd5\u521b\u5efa\u6587\u4ef6"

    invoke-direct {v0, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_1
    move-exception v0

    move-object v3, v1

    goto :goto_3

    :catch_2
    move-exception v0

    move-object v3, v1

    goto :goto_2

    :catch_3
    move-exception v0

    move-object v2, v1

    move-object v3, v2

    :goto_2
    move-object v4, v3

    :goto_3
    if-eqz v2, :cond_4

    .line 407
    :try_start_6
    iget-object v5, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, v2, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    :cond_4
    if-eqz v4, :cond_5

    .line 413
    :try_start_7
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    :cond_5
    if-eqz v3, :cond_6

    .line 419
    :try_start_8
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 423
    :catchall_3
    :cond_6
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudUnpackPage$10$3;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudUnpackPage$10$3;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$10;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_4
    return-void
.end method
