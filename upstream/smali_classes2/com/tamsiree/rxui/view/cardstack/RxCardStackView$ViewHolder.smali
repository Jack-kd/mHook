.class public abstract Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;
.super Ljava/lang/Object;
.source "RxCardStackView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ViewHolder"
.end annotation


# instance fields
.field public itemView:Landroid/view/View;

.field mItemViewType:I

.field position:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 812
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 809
    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->mItemViewType:I

    .line 813
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->itemView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public getContext()Landroid/content/Context;
    .locals 1

    .line 817
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public onAnimationStateChange(IZ)V
    .locals 0

    return-void
.end method

.method public abstract onItemExpand(Z)V
.end method
