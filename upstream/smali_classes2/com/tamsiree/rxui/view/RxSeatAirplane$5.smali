.class Lcom/tamsiree/rxui/view/RxSeatAirplane$5;
.super Ljava/lang/Object;
.source "RxSeatAirplane.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;->setBitmap(Landroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

.field final synthetic val$canvas:Landroid/graphics/Canvas;

.field final synthetic val$left:F

.field final synthetic val$seatWH:F

.field final synthetic val$top:F

.field final synthetic val$type:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;FFLandroid/graphics/Canvas;)V
    .locals 0

    .line 1346
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$seatWH:F

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$type:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    iput p4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$left:F

    iput p5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$top:F

    iput-object p6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$canvas:Landroid/graphics/Canvas;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1358
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$seatWH:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$type:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    invoke-static {v0, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$1000(Lcom/tamsiree/rxui/view/RxSeatAirplane;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1363
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$1100(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 1364
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 1365
    const-string v3, "left"

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$left:F

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 1366
    const-string v3, "top"

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$top:F

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 1367
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1368
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v0, v4, v5, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1369
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 1370
    const-string v3, "bitmap"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 1371
    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 1372
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->val$canvas:Landroid/graphics/Canvas;

    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1373
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$1100(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method
