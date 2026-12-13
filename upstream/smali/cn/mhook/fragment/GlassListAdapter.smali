.class public Lcn/mhook/fragment/GlassListAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "GlassListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/fragment/GlassListAdapter$ToggleListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcn/mhook/fragment/GlassItem;",
        "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private toggleListener:Lcn/mhook/fragment/GlassListAdapter$ToggleListener;

.field private toggleOn:Z


# direct methods
.method static bridge synthetic -$$Nest$fgettoggleListener(Lcn/mhook/fragment/GlassListAdapter;)Lcn/mhook/fragment/GlassListAdapter$ToggleListener;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/GlassListAdapter;->toggleListener:Lcn/mhook/fragment/GlassListAdapter$ToggleListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettoggleOn(Lcn/mhook/fragment/GlassListAdapter;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/GlassListAdapter;->toggleOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputtoggleOn(Lcn/mhook/fragment/GlassListAdapter;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/fragment/GlassListAdapter;->toggleOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyToggle(Lcn/mhook/fragment/GlassListAdapter;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/GlassListAdapter;->applyToggle(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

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

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    const/4 p1, 0x0

    .line 20
    iput-boolean p1, p0, Lcn/mhook/fragment/GlassListAdapter;->toggleOn:Z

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

.method private applyToggle(Landroid/view/View;Landroid/view/View;)V
    .locals 5

    if-nez p1, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcn/mhook/fragment/GlassListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr v0, v1

    .line 109
    iget-boolean v1, p0, Lcn/mhook/fragment/GlassListAdapter;->toggleOn:Z

    const-wide/16 v2, 0xc8

    if-eqz v1, :cond_1

    .line 110
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0}, Lcn/mhook/fragment/GlassListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v4, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-static {v1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    if-eqz p2, :cond_2

    .line 112
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 115
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const v0, -0x7f4f483d

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    if-eqz p2, :cond_2

    .line 117
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method protected convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/fragment/GlassItem;)V
    .locals 6

    .line 43
    sget v0, Lcn/mhook/mhook/R$id;->title:I

    iget-object v1, p2, Lcn/mhook/fragment/GlassItem;->name:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->icon:I

    iget v2, p2, Lcn/mhook/fragment/GlassItem;->icon:I

    .line 44
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    .line 46
    sget v0, Lcn/mhook/mhook/R$id;->subtitle:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    .line 48
    iget-object v3, p2, Lcn/mhook/fragment/GlassItem;->subtitle:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, p2, Lcn/mhook/fragment/GlassItem;->subtitle:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 49
    iget-object v3, p2, Lcn/mhook/fragment/GlassItem;->subtitle:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 52
    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 56
    :cond_1
    :goto_0
    sget v0, Lcn/mhook/mhook/R$id;->icon_box_sm:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 57
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 58
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget v3, p2, Lcn/mhook/fragment/GlassItem;->accentColor:I

    const/16 v4, 0x33

    invoke-direct {p0, v3, v4}, Lcn/mhook/fragment/GlassListAdapter;->alpha(II)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 60
    :cond_2
    sget v0, Lcn/mhook/mhook/R$id;->icon:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 62
    iget v3, p2, Lcn/mhook/fragment/GlassItem;->accentColor:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 65
    :cond_3
    sget v0, Lcn/mhook/mhook/R$id;->toggle:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    .line 66
    sget v3, Lcn/mhook/mhook/R$id;->arrow:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 67
    iget v4, p2, Lcn/mhook/fragment/GlassItem;->type:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_5

    if-eqz v0, :cond_4

    .line 69
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 70
    sget v1, Lcn/mhook/mhook/R$id;->toggle_knob:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcn/mhook/fragment/GlassListAdapter;->applyToggle(Landroid/view/View;Landroid/view/View;)V

    :cond_4
    if-eqz v3, :cond_7

    .line 73
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    :cond_5
    if-eqz v0, :cond_6

    .line 77
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    if-eqz v3, :cond_7

    .line 80
    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 84
    :cond_7
    :goto_1
    sget v0, Lcn/mhook/mhook/R$id;->row:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 86
    new-instance v1, Lcn/mhook/fragment/GlassListAdapter$1;

    invoke-direct {v1, p0, p2, p1}, Lcn/mhook/fragment/GlassListAdapter$1;-><init>(Lcn/mhook/fragment/GlassListAdapter;Lcn/mhook/fragment/GlassItem;Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_8
    return-void
.end method

.method protected bridge synthetic convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lcn/mhook/fragment/GlassItem;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/fragment/GlassListAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/fragment/GlassItem;)V

    return-void
.end method

.method public setToggleListener(Lcn/mhook/fragment/GlassListAdapter$ToggleListener;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcn/mhook/fragment/GlassListAdapter;->toggleListener:Lcn/mhook/fragment/GlassListAdapter$ToggleListener;

    return-void
.end method

.method public setToggleState(Z)V
    .locals 0

    .line 33
    iput-boolean p1, p0, Lcn/mhook/fragment/GlassListAdapter;->toggleOn:Z

    .line 34
    invoke-virtual {p0}, Lcn/mhook/fragment/GlassListAdapter;->notifyDataSetChanged()V

    return-void
.end method
