.class Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;
.super Ljava/lang/Object;
.source "RxScaleImageView.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)V
    .locals 0

    .line 290
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 293
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/view/View$OnLongClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 294
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$102(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;I)I

    .line 295
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/view/View$OnLongClickListener;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$201(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/view/View$OnLongClickListener;)V

    .line 296
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->performLongClick()Z

    .line 297
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$301(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/view/View$OnLongClickListener;)V

    :cond_0
    return v0
.end method
