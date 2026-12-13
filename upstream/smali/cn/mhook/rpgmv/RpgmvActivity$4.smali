.class Lcn/mhook/rpgmv/RpgmvActivity$4;
.super Ljava/lang/Object;
.source "RpgmvActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/rpgmv/RpgmvActivity;->detect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/rpgmv/RpgmvActivity;


# direct methods
.method constructor <init>(Lcn/mhook/rpgmv/RpgmvActivity;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    const-string v0, "rpgmv_src_"

    .line 158
    :try_start_0
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-virtual {v3}, Lcn/mhook/rpgmv/RpgmvActivity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ".apk"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fputlocalApk(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/io/File;)V

    .line 159
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    const-string/jumbo v1, "\u6b63\u5728\u590d\u5236 APK \u5230\u672c\u5730\u7f13\u5b58\uff08\u5927\u6587\u4ef6\u9700\u8981\u4e00\u4e9b\u65f6\u95f4\uff09..."

    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-virtual {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetapkUri(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 161
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v2}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetlocalApk(Lcn/mhook/rpgmv/RpgmvActivity;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v2, 0x10000

    .line 162
    :try_start_2
    new-array v2, v2, [B

    const-wide/32 v3, 0x4000000

    const-wide/16 v5, 0x0

    move-wide v7, v3

    .line 166
    :cond_0
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    const-wide/16 v11, 0x400

    if-eq v9, v10, :cond_1

    const/4 v10, 0x0

    .line 167
    invoke-virtual {v1, v2, v10, v9}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v9, v9

    add-long/2addr v5, v9

    cmp-long v9, v5, v7

    if-ltz v9, :cond_0

    add-long/2addr v7, v3

    .line 171
    iget-object v9, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "  \u5df2\u590d\u5236 "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    div-long v13, v5, v11

    div-long/2addr v13, v11

    invoke-virtual {v10, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " MB"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 174
    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 175
    :cond_2
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u590d\u5236\u5b8c\u6210\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v2}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetlocalApk(Lcn/mhook/rpgmv/RpgmvActivity;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    div-long/2addr v2, v11

    div-long/2addr v2, v11

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MB\uff09\uff0c\u5f00\u59cb\u8bc6\u522b... \u5927\u5305\u626b\u63cf\u901a\u5e38\u9700\u8981 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v2}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetlocalApk(Lcn/mhook/rpgmv/RpgmvActivity;)Ljava/io/File;

    move-result-object v2

    .line 176
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    div-long/2addr v2, v11

    div-long/2addr v2, v11

    const-wide/16 v4, 0x28

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "s \u5de6\u53f3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 175
    invoke-static {v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetlocalApk(Lcn/mhook/rpgmv/RpgmvActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvDetector;->detect(Ljava/io/File;)Lcn/mhook/rpgmv/RpgmvDetector$Result;

    move-result-object v0

    .line 178
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v1, v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fputdetectResult(Lcn/mhook/rpgmv/RpgmvActivity;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 181
    invoke-virtual {v0}, Lcn/mhook/rpgmv/RpgmvDetector$Result;->summary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    iget-object v2, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 183
    const-string v2, "\n\n\u2014\u2014 \u8bc1\u636e \u2014\u2014"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    iget-object v2, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "\n\u00b7 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 186
    :cond_3
    const-string v2, "\n\n\u6ce8\u5165\u76ee\u6807\uff1a\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvDetector;->injectionTarget(Lcn/mhook/rpgmv/RpgmvDetector$Result;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v3, Lcn/mhook/rpgmv/RpgmvActivity$4$1;

    invoke-direct {v3, p0, v1, v0}, Lcn/mhook/rpgmv/RpgmvActivity$4$1;-><init>(Lcn/mhook/rpgmv/RpgmvActivity$4;Ljava/lang/StringBuilder;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V

    invoke-virtual {v2, v3}, Lcn/mhook/rpgmv/RpgmvActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    return-void

    :catchall_0
    move-exception v2

    .line 160
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_4

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    .line 206
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvActivity$4;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v2, Lcn/mhook/rpgmv/RpgmvActivity$4$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/rpgmv/RpgmvActivity$4$2;-><init>(Lcn/mhook/rpgmv/RpgmvActivity$4;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcn/mhook/rpgmv/RpgmvActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
