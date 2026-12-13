.class public Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;
.super Ljava/lang/Object;
.source "CardAdapterHelper.java"


# instance fields
.field private mPagePadding:I

.field private mShowLeftCardWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xf

    .line 16
    iput v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mPagePadding:I

    .line 17
    iput v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mShowLeftCardWidth:I

    return-void
.end method

.method private setViewMargin(Landroid/view/View;IIII)V
    .locals 2

    .line 34
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 35
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v1, p2, :cond_1

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v1, p3, :cond_1

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-ne v1, p4, :cond_1

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eq v1, p5, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 36
    :cond_1
    :goto_0
    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 37
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/view/View;II)V
    .locals 9

    .line 26
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mPagePadding:I

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dip2px(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x0

    .line 27
    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/view/View;->setPadding(IIII)V

    if-nez p2, :cond_0

    .line 28
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mShowLeftCardWidth:I

    int-to-float v3, v3

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/RxImageTool;->dip2px(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v2, v0

    move v5, v2

    goto :goto_0

    :cond_0
    move v5, v1

    :goto_0
    add-int/lit8 p3, p3, -0x1

    if-ne p2, p3, :cond_1

    .line 29
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    iget p3, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mShowLeftCardWidth:I

    int-to-float p3, p3

    invoke-static {p2, p3}, Lcom/tamsiree/rxkit/RxImageTool;->dip2px(Landroid/content/Context;F)I

    move-result p2

    add-int v1, v0, p2

    :cond_1
    move v7, v1

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, p1

    .line 30
    invoke-direct/range {v3 .. v8}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->setViewMargin(Landroid/view/View;IIII)V

    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 4

    .line 20
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    .line 21
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result p1

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mPagePadding:I

    iget v3, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mShowLeftCardWidth:I

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/tamsiree/rxkit/RxImageTool;->dip2px(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr p1, v1

    iput p1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->width:I

    .line 22
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setPagePadding(I)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mPagePadding:I

    return-void
.end method

.method public setShowLeftCardWidth(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardAdapterHelper;->mShowLeftCardWidth:I

    return-void
.end method
