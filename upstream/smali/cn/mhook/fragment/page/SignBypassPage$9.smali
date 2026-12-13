.class Lcn/mhook/fragment/page/SignBypassPage$9;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SignBypassPage;->startPatch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SignBypassPage;

.field final synthetic val$dpatchMode:Z

.field final synthetic val$fuxMode:Z

.field final synthetic val$ioMode:Z

.field final synthetic val$srpatchMode:Z

.field final synthetic val$staticMode:Z


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SignBypassPage;ZZZZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 357
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    iput-boolean p2, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$staticMode:Z

    iput-boolean p3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$ioMode:Z

    iput-boolean p4, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$dpatchMode:Z

    iput-boolean p5, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$fuxMode:Z

    iput-boolean p6, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$srpatchMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$cn-mhook-fragment-page-SignBypassPage$9(Ljava/lang/String;)V
    .locals 1

    .line 387
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0, p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$run$1$cn-mhook-fragment-page-SignBypassPage$9(Ljava/lang/String;)V
    .locals 1

    .line 393
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0, p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$run$2$cn-mhook-fragment-page-SignBypassPage$9(Ljava/lang/String;)V
    .locals 1

    .line 399
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0, p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$run$3$cn-mhook-fragment-page-SignBypassPage$9(Ljava/lang/String;)V
    .locals 1

    .line 406
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0, p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 12

    .line 361
    const-string v0, " B"

    const-string v1, "UTF-8"

    const-string v2, ".apk"

    .line 0
    const-string/jumbo v3, "sigbypass_"

    .line 361
    :try_start_0
    new-instance v5, Ljava/io/File;

    iget-object v4, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v4}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 362
    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v4}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetapkUri(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 363
    :try_start_1
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/16 v6, 0x2000

    .line 364
    :try_start_2
    new-array v6, v6, [B

    .line 366
    :goto_0
    invoke-virtual {v3, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_0

    const/4 v8, 0x0

    invoke-virtual {v4, v6, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 367
    :cond_0
    :try_start_3
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v3, :cond_1

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 368
    :cond_1
    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u5df2\u590d\u5236 APK \u5230\u5de5\u4f5c\u76ee\u5f55\uff1a"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 370
    new-instance v7, Ljava/io/File;

    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string/jumbo v4, "sigbypass_out"

    invoke-direct {v7, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 372
    iget-boolean v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$staticMode:Z

    if-eqz v3, :cond_2

    .line 374
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string/jumbo v1, "\u6b63\u5728\u626b\u63cf\u5e76\u4e2d\u548c\u7b7e\u540d\u6821\u9a8c\u65b9\u6cd5\uff08\u542b\u53cd\u81ea\u6bc1\u8865\u4e01\uff09..."

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 375
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeParam(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v1

    invoke-static {v0, v5, v1, v7}, Lcn/mhook/npatch/StaticKiller;->patchEnhanced(Landroid/content/Context;Ljava/io/File;ILjava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 376
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u9759\u6001\u6821\u9a8c\u4e2d\u548c\u5b8c\u6210\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 377
    :cond_2
    iget-boolean v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$ioMode:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    .line 379
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string/jumbo v1, "\u6b63\u5728\u6ce8\u5165 IO \u91cd\u5b9a\u5411 + PM \u4ee3\u7406..."

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 380
    new-instance v8, Lcn/mhook/npatch/IoKiller$Options;

    invoke-direct {v8}, Lcn/mhook/npatch/IoKiller$Options;-><init>()V

    .line 381
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetioConfig(Lcn/mhook/fragment/page/SignBypassPage;)Lcn/mhook/activity/IoConfigActivity$IoConfig;

    move-result-object v0

    iget-boolean v0, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->ibinder:Z

    xor-int/2addr v0, v4

    iput-boolean v0, v8, Lcn/mhook/npatch/IoKiller$Options;->creator:Z

    .line 382
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetioConfig(Lcn/mhook/fragment/page/SignBypassPage;)Lcn/mhook/activity/IoConfigActivity$IoConfig;

    move-result-object v0

    iget-boolean v0, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->ibinder:Z

    iput-boolean v0, v8, Lcn/mhook/npatch/IoKiller$Options;->ibinder:Z

    .line 383
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetioConfig(Lcn/mhook/fragment/page/SignBypassPage;)Lcn/mhook/activity/IoConfigActivity$IoConfig;

    move-result-object v0

    iget-boolean v0, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    iput-boolean v0, v8, Lcn/mhook/npatch/IoKiller$Options;->io:Z

    .line 384
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetioConfig(Lcn/mhook/fragment/page/SignBypassPage;)Lcn/mhook/activity/IoConfigActivity$IoConfig;

    move-result-object v0

    iget-boolean v0, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->reuse:Z

    iput-boolean v0, v8, Lcn/mhook/npatch/IoKiller$Options;->reuse:Z

    .line 385
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v4

    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetioConfig(Lcn/mhook/fragment/page/SignBypassPage;)Lcn/mhook/activity/IoConfigActivity$IoConfig;

    move-result-object v0

    iget-boolean v9, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->debuggable:Z

    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetioConfig(Lcn/mhook/fragment/page/SignBypassPage;)Lcn/mhook/activity/IoConfigActivity$IoConfig;

    move-result-object v0

    iget-object v10, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->shareUserId:Ljava/lang/String;

    new-instance v11, Lcn/mhook/fragment/page/SignBypassPage$9$$ExternalSyntheticLambda0;

    invoke-direct {v11, p0}, Lcn/mhook/fragment/page/SignBypassPage$9$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/fragment/page/SignBypassPage$9;)V

    const/4 v6, 0x0

    invoke-static/range {v4 .. v11}, Lcn/mhook/npatch/IoKiller;->patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IoKiller$Options;ZLjava/lang/String;Lcn/mhook/npatch/IoKiller$Progress;)Ljava/io/File;

    move-result-object v0

    .line 388
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IO \u91cd\u5b9a\u5411\u6ce8\u5165\u5b8c\u6210\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 389
    :cond_3
    iget-boolean v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$dpatchMode:Z

    if-eqz v3, :cond_4

    .line 391
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string/jumbo v1, "\u6b63\u5728\u6267\u884c D\u65b9\u6848 \u6ce8\u5165\uff08componentFactory + \u539f\u751f\u7b7e\u540d Hook\uff09..."

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 392
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dpatch_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v7, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 393
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SignBypassPage$9$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/SignBypassPage$9$$ExternalSyntheticLambda1;-><init>(Lcn/mhook/fragment/page/SignBypassPage$9;)V

    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetdataReuse(Lcn/mhook/fragment/page/SignBypassPage;)Z

    move-result v3

    invoke-static {v1, v5, v0, v2, v3}, Lcn/mhook/npatch/DpatchInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/DpatchInjector$Progress;Z)Ljava/io/File;

    move-result-object v0

    .line 394
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "D\u65b9\u6848 \u6ce8\u5165\u5b8c\u6210\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 395
    :cond_4
    iget-boolean v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$fuxMode:Z

    if-eqz v3, :cond_5

    .line 396
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string/jumbo v1, "\u6b63\u5728\u6267\u884c Fux \u65b9\u6848\u6ce8\u5165\uff08\u5185\u5d4c\u539f\u5305 + Binder/Parcel \u4e09\u5c42\u7b7e\u540d\u4f2a\u9020\uff09..."

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 397
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fux_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v7, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 398
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SignBypassPage$9$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/SignBypassPage$9$$ExternalSyntheticLambda2;-><init>(Lcn/mhook/fragment/page/SignBypassPage$9;)V

    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetdataReuse(Lcn/mhook/fragment/page/SignBypassPage;)Z

    move-result v3

    invoke-static {v1, v5, v0, v2, v3}, Lcn/mhook/npatch/FuxInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/FuxInjector$Progress;Z)Ljava/io/File;

    move-result-object v0

    .line 400
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fux \u65b9\u6848\u6ce8\u5165\u5b8c\u6210\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 401
    :cond_5
    iget-boolean v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->val$srpatchMode:Z

    if-eqz v3, :cond_6

    .line 403
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u6b63\u5728\u6267\u884c SR\u65b9\u6848 \u6ce8\u5165\uff08"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$msrpatchLevelName(Lcn/mhook/fragment/page/SignBypassPage;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v3, "\uff09..."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 404
    new-instance v6, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "srpatch_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v7, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 405
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v4

    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeParam(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v7

    new-instance v8, Lcn/mhook/fragment/page/SignBypassPage$9$$ExternalSyntheticLambda3;

    invoke-direct {v8, p0}, Lcn/mhook/fragment/page/SignBypassPage$9$$ExternalSyntheticLambda3;-><init>(Lcn/mhook/fragment/page/SignBypassPage$9;)V

    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetioConfig(Lcn/mhook/fragment/page/SignBypassPage;)Lcn/mhook/activity/IoConfigActivity$IoConfig;

    move-result-object v0

    iget-boolean v9, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetioConfig(Lcn/mhook/fragment/page/SignBypassPage;)Lcn/mhook/activity/IoConfigActivity$IoConfig;

    move-result-object v0

    iget-boolean v10, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->ibinder:Z

    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetdataReuse(Lcn/mhook/fragment/page/SignBypassPage;)Z

    move-result v11

    invoke-static/range {v4 .. v11}, Lcn/mhook/npatch/SrpatchInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZZ)Ljava/io/File;

    move-result-object v0

    .line 407
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SR\u65b9\u6848 \u6ce8\u5165\u5b8c\u6210\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 409
    :cond_6
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 410
    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    .line 411
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;
    :try_end_4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 413
    :try_start_5
    new-instance v9, Ljava/io/PrintStream;

    invoke-direct {v9, v3, v4, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/lang/String;)V

    invoke-static {v9}, Ljava/lang/System;->setErr(Ljava/io/PrintStream;)V

    .line 414
    new-instance v9, Ljava/io/PrintStream;

    invoke-direct {v9, v3, v4, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;ZLjava/lang/String;)V

    invoke-static {v9}, Ljava/lang/System;->setOut(Ljava/io/PrintStream;)V

    .line 415
    iget-object v4, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v4}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v4

    iget-object v9, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v9}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeParam(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v9

    invoke-static {v4, v5, v9, v7}, Lcn/mhook/npatch/NpatchEngine;->patchSigBypass(Landroid/content/Context;Ljava/io/File;ILjava/io/File;)Ljava/io/File;

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 417
    :try_start_6
    invoke-static {v6}, Ljava/lang/System;->setErr(Ljava/io/PrintStream;)V

    .line 418
    invoke-static {v8}, Ljava/lang/System;->setOut(Ljava/io/PrintStream;)V

    .line 420
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    if-lez v5, :cond_7

    .line 421
    iget-object v5, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v6, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-direct {v6, v3, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v5, v6}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 423
    :cond_7
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u5b8c\u6210\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 426
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string/jumbo v3, "\u5f00\u59cb\u53bb\u9664 NPatch \u7279\u5f81\u5e76\u91cd\u7b7e\u540d..."

    invoke-static {v1, v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 427
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "sigbypass_clean_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 428
    iget-object v2, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2, v4, v1}, Lcn/mhook/npatch/NpatchDeFingerprint;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    .line 430
    iget-object v2, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u53bb\u7279\u5f81\u5b8c\u6210\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    move-object v0, v1

    .line 434
    :goto_1
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1, v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mexportToMhookDump(Lcn/mhook/fragment/page/SignBypassPage;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 435
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    if-eqz v0, :cond_8

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u5df2\u8f93\u51fa\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_8
    const-string/jumbo v2, "\u8f93\u51fa\u5931\u8d25"

    :goto_2
    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 436
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SignBypassPage$9$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SignBypassPage$9$1;-><init>(Lcn/mhook/fragment/page/SignBypassPage$9;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    .line 417
    invoke-static {v6}, Ljava/lang/System;->setErr(Ljava/io/PrintStream;)V

    .line 418
    invoke-static {v8}, Ljava/lang/System;->setOut(Ljava/io/PrintStream;)V

    .line 419
    throw v0
    :try_end_6
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :catchall_1
    move-exception v0

    move-object v1, v0

    .line 362
    :try_start_7
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v0

    move-object v1, v0

    if-eqz v3, :cond_9

    :try_start_9
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v0

    :try_start_a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_4
    throw v1
    :try_end_a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :catchall_5
    move-exception v0

    .line 462
    invoke-static {v0}, Lcn/mhook/npatch/Err;->log(Ljava/lang/Throwable;)V

    .line 463
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string/jumbo v2, "\u53d1\u751f\u9519\u8bef\uff0c\u4efb\u52a1\u5df2\u4e2d\u6b62"

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 464
    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SignBypassPage$9$3;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SignBypassPage$9$3;-><init>(Lcn/mhook/fragment/page/SignBypassPage$9;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_5

    .line 449
    :catch_0
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string/jumbo v1, "\u5185\u5b58\u4e0d\u8db3(OOM)\uff1a\u5927\u5305\u5728 IO \u91cd\u5b9a\u5411/\u91cd\u6253\u5305\u65f6\u9700\u8981\u5927\u91cf\u5185\u5b58\uff0c\u8bf7\u5c1d\u8bd5"

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 450
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string v1, "  \u00b7 \u4f7f\u7528\u300c\u9759\u6001\u6821\u9a8c\u4e2d\u548c\u300d\u6a21\u5f0f\uff08\u66f4\u7701\u5185\u5b58\uff09"

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 451
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const-string v1, "  \u00b7 \u6216\u66f4\u6362\u66f4\u9ad8\u5185\u5b58\u7684\u8bbe\u5907"

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 452
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SignBypassPage$9$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SignBypassPage$9$2;-><init>(Lcn/mhook/fragment/page/SignBypassPage$9;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_5
    return-void
.end method
