.class final Lcom/tamsiree/rxui/view/dialog/RxDialogTool$6;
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

.field final synthetic val$modelList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Ljava/util/List;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$6;->val$mStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$6;->val$modelList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 252
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$6;->val$mStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$6;->val$modelList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_0

    .line 253
    const-string p1, "\u5f53\u524d\u4e3a\u6700\u540e\u4e00\u5f20"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->info(Ljava/lang/String;)V

    return-void

    .line 255
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$6;->val$mStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->next()V

    return-void
.end method
