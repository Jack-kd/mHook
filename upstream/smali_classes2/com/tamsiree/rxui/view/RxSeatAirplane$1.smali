.class Lcom/tamsiree/rxui/view/RxSeatAirplane$1;
.super Landroid/os/Handler;
.source "RxSeatAirplane.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$1;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .line 133
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 135
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Canvas;

    .line 137
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    .line 141
    const-string v1, "left"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v1

    .line 142
    const-string v2, "top"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v2

    .line 143
    const-string v3, "bitmap"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v3, 0x0

    .line 144
    array-length v4, p1

    invoke-static {p1, v3, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 146
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$1;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$000(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method
