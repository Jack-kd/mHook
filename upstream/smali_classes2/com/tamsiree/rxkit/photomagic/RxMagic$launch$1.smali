.class final Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;
.super Ljava/lang/Object;
.source "RxMagic.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxkit/photomagic/RxMagic;->launch(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $path:Ljava/lang/String;

.field final synthetic this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxkit/photomagic/RxMagic;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    iput-object p2, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 90
    :try_start_0
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    invoke-static {v0}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$getMHandler$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    invoke-static {v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$getMHandler$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 91
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    invoke-static {v0}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$getMLeastCompressSize$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->$path:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/photomagic/Checker;->isNeedCompress(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/tamsiree/rxkit/photomagic/Engine;

    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->$path:Ljava/lang/String;

    iget-object v2, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    iget-object v3, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->$context:Landroid/content/Context;

    invoke-static {v1}, Lcom/tamsiree/rxkit/photomagic/Checker;->checkSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$getImageCacheFile(Lcom/tamsiree/rxkit/photomagic/RxMagic;Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxkit/photomagic/Engine;-><init>(Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/photomagic/Engine;->compress()Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->$path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 92
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    invoke-static {v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$getMHandler$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    invoke-static {v2}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$getMHandler$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 94
    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    invoke-static {v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$getMHandler$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;->this$0:Lcom/tamsiree/rxkit/photomagic/RxMagic;

    invoke-static {v2}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$getMHandler$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
