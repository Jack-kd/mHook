.class public Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;
.super Ljava/lang/Object;
.source "RxShineButton.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/likeview/RxShineButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "OnButtonClickListener"
.end annotation


# instance fields
.field listener:Landroid/view/View$OnClickListener;

.field final synthetic this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/tamsiree/rxui/view/likeview/RxShineButton;Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 308
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 309
    iput-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->listener:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 318
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$100(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 319
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$102(Lcom/tamsiree/rxui/view/likeview/RxShineButton;Z)Z

    .line 320
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->showAnim()V

    goto :goto_0

    .line 322
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$102(Lcom/tamsiree/rxui/view/likeview/RxShineButton;Z)Z

    .line 323
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setCancel()V

    .line 325
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$100(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->access$300(Lcom/tamsiree/rxui/view/likeview/RxShineButton;Z)V

    .line 326
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->listener:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_1

    .line 327
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public setListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 313
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->listener:Landroid/view/View$OnClickListener;

    return-void
.end method
