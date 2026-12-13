.class public Lcn/mhook/fragment/GlassCardAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "GlassCardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcn/mhook/fragment/GlassItem;",
        "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcn/mhook/fragment/GlassItem;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method

.method private alpha(II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method protected convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/fragment/GlassItem;)V
    .locals 4

    .line 26
    sget v0, Lcn/mhook/mhook/R$id;->title:I

    iget-object v1, p2, Lcn/mhook/fragment/GlassItem;->name:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->subtitle:I

    iget-object v2, p2, Lcn/mhook/fragment/GlassItem;->subtitle:Ljava/lang/String;

    .line 27
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->icon:I

    iget v2, p2, Lcn/mhook/fragment/GlassItem;->icon:I

    .line 28
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    .line 30
    sget v0, Lcn/mhook/mhook/R$id;->card:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const/high16 v1, 0x41c00000    # 24.0f

    const/high16 v2, 0x40800000    # 4.0f

    .line 32
    invoke-static {v0, v1, v2}, Lcn/mhook/widget/GlassShadows;->apply(Landroid/view/View;FF)V

    .line 35
    :cond_0
    sget v0, Lcn/mhook/mhook/R$id;->icon_box:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 36
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 37
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget v1, p2, Lcn/mhook/fragment/GlassItem;->accentColor:I

    const/16 v2, 0x33

    invoke-direct {p0, v1, v2}, Lcn/mhook/fragment/GlassCardAdapter;->alpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 39
    :cond_1
    sget v0, Lcn/mhook/mhook/R$id;->icon:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 41
    iget v1, p2, Lcn/mhook/fragment/GlassItem;->accentColor:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 44
    :cond_2
    sget v0, Lcn/mhook/mhook/R$id;->badge:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 46
    iget-object v1, p2, Lcn/mhook/fragment/GlassItem;->badge:Ljava/lang/String;

    if-eqz v1, :cond_5

    iget-object v1, p2, Lcn/mhook/fragment/GlassItem;->badge:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 47
    iget v1, p2, Lcn/mhook/fragment/GlassItem;->badgeColor:I

    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcn/mhook/fragment/GlassCardAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    goto :goto_0

    :cond_3
    iget v1, p2, Lcn/mhook/fragment/GlassItem;->badgeColor:I

    .line 48
    :goto_0
    iget-object v2, p2, Lcn/mhook/fragment/GlassItem;->badge:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 50
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 51
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/16 v3, 0x1a

    invoke-direct {p0, v1, v3}, Lcn/mhook/fragment/GlassCardAdapter;->alpha(II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_4
    const/4 v1, 0x0

    .line 53
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_5
    const/16 v1, 0x8

    .line 55
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 59
    :cond_6
    :goto_1
    iget-object v0, p2, Lcn/mhook/fragment/GlassItem;->onClick:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_7

    .line 60
    sget v0, Lcn/mhook/mhook/R$id;->card:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    iget-object p2, p2, Lcn/mhook/fragment/GlassItem;->onClick:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    return-void
.end method

.method protected bridge synthetic convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lcn/mhook/fragment/GlassItem;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/fragment/GlassCardAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/fragment/GlassItem;)V

    return-void
.end method
