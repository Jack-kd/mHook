.class final Lcom/tamsiree/rxui/view/dialog/RxDialogTool$4;
.super Ljava/lang/Object;
.source "RxDialogTool.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->initDialogShowPicture(Landroid/content/Context;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$mButtonContainer:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$4;->val$mButtonContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemExpend(Z)V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$4;->val$mButtonContainer:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
