.class public Lcn/mhook/fragment/FeaturePageBuilder;
.super Ljava/lang/Object;
.source "FeaturePageBuilder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Landroid/app/Activity;Landroid/view/ViewGroup;Lcn/mhook/fragment/NavEntry;)Landroid/view/View;
    .locals 6

    .line 18
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget v0, Lcn/mhook/mhook/R$layout;->fragment_feature:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 20
    sget p1, Lcn/mhook/mhook/R$id;->feature_icon:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 21
    sget v0, Lcn/mhook/mhook/R$id;->feature_title:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 22
    sget v2, Lcn/mhook/mhook/R$id;->feature_sub:I

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 23
    sget v3, Lcn/mhook/mhook/R$id;->feature_badge:I

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 24
    sget v4, Lcn/mhook/mhook/R$id;->feature_start:I

    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 26
    iget v5, p2, Lcn/mhook/fragment/NavEntry;->icon:I

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 27
    iget-object p1, p2, Lcn/mhook/fragment/NavEntry;->title:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 28
    iget-object p1, p2, Lcn/mhook/fragment/NavEntry;->subtitle:Ljava/lang/String;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 29
    iget-object p1, p2, Lcn/mhook/fragment/NavEntry;->badge:Ljava/lang/String;

    if-eqz p1, :cond_0

    iget-object p1, p2, Lcn/mhook/fragment/NavEntry;->badge:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 30
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 31
    iget-object p1, p2, Lcn/mhook/fragment/NavEntry;->badge:Ljava/lang/String;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 33
    :cond_0
    new-instance p1, Lcn/mhook/fragment/FeaturePageBuilder$1;

    invoke-direct {p1, p2}, Lcn/mhook/fragment/FeaturePageBuilder$1;-><init>(Lcn/mhook/fragment/NavEntry;)V

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p0
.end method
