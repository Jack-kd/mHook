.class public Lcom/tamsiree/rxui/view/tablayout/tool/TLayoutMsgTool;
.super Ljava/lang/Object;
.source "TLayoutMsgTool.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setSize(Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;I)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 54
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 55
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 56
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 57
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static show(Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;I)V
    .locals 7

    if-nez p0, :cond_0

    return-void

    .line 22
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 23
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v2, 0x0

    .line 24
    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setVisibility(I)V

    .line 25
    const-string v3, ""

    if-gtz p1, :cond_1

    .line 26
    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setStrokeWidth(I)V

    .line 27
    invoke-virtual {p0, v3}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setText(Ljava/lang/CharSequence;)V

    .line 29
    iget p1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr p1, v2

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 30
    iget p1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v2

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 31
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 33
    :cond_1
    iget v4, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    iput v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-lez p1, :cond_2

    const/16 v4, 0xa

    if-ge p1, v4, :cond_2

    .line 35
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v5

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_2
    const/16 v4, 0x9

    const/4 v5, -0x2

    const/high16 v6, 0x40c00000    # 6.0f

    if-le p1, v4, :cond_3

    const/16 v4, 0x64

    if-ge p1, v4, :cond_3

    .line 38
    iput v5, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 39
    iget v4, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v4, v6

    float-to-int v4, v4

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v6

    float-to-int v1, v1

    invoke-virtual {p0, v4, v2, v1, v2}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setPadding(IIII)V

    .line 40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 42
    :cond_3
    iput v5, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 43
    iget p1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v6

    float-to-int p1, p1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v6

    float-to-int v1, v1

    invoke-virtual {p0, p1, v2, v1, v2}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setPadding(IIII)V

    .line 44
    const-string p1, "99+"

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setText(Ljava/lang/CharSequence;)V

    .line 46
    :goto_0
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/tablayout/TLayoutMsg;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
