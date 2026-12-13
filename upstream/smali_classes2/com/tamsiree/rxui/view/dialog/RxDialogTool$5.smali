.class final Lcom/tamsiree/rxui/view/dialog/RxDialogTool$5;
.super Ljava/lang/Object;
.source "RxDialogTool.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->initDialogShowPicture(Landroid/content/Context;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$mStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$5;->val$mStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 242
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$5;->val$mStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result p1

    if-nez p1, :cond_0

    .line 243
    const-string p1, "\u5f53\u524d\u4e3a\u7b2c\u4e00\u5f20"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->info(Ljava/lang/String;)V

    return-void

    .line 245
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$5;->val$mStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->pre()V

    return-void
.end method
