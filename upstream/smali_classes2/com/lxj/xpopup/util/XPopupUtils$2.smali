.class Lcom/lxj/xpopup/util/XPopupUtils$2;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils;->saveBmpToAlbum(Landroid/content/Context;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

.field final synthetic val$mainHandler:Landroid/os/Handler;

.field final synthetic val$uri:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Ljava/lang/Object;Landroid/os/Handler;)V
    .locals 0

    .line 355
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    iput-object p2, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$uri:Ljava/lang/Object;

    iput-object p3, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$mainHandler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "image/"

    .line 358
    iget-object v1, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->access$000()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$uri:Ljava/lang/Object;

    invoke-interface {v1, v2, v3}, Lcom/lxj/xpopup/interfaces/XPopupImageLoader;->getImageFile(Landroid/content/Context;Ljava/lang/Object;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    .line 360
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/lxj/xpopup/util/XPopupUtils$2$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/util/XPopupUtils$2$1;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 370
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 371
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 372
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 374
    :cond_1
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3}, Lcom/lxj/xpopup/util/ImageHeaderParser;->getImageType(Ljava/io/InputStream;)Lcom/lxj/xpopup/enums/ImageType;

    move-result-object v3

    .line 375
    invoke-static {v3}, Lcom/lxj/xpopup/util/XPopupUtils;->access$100(Lcom/lxj/xpopup/enums/ImageType;)Ljava/lang/String;

    move-result-object v3

    .line 376
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 378
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->createNewFile()Z

    .line 380
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v4, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->access$200(Ljava/io/File;Ljava/io/InputStream;)Z

    .line 382
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->access$000()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    new-array v5, v2, [Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v5, v6

    new-array v2, v2, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v6

    new-instance v0, Lcom/lxj/xpopup/util/XPopupUtils$2$2;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/util/XPopupUtils$2$2;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$2;)V

    invoke-static {v1, v5, v2, v0}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 396
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 397
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/lxj/xpopup/util/XPopupUtils$2$3;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/util/XPopupUtils$2$3;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
