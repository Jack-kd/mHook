.class public Lcn/mhook/fragment/DrawerBuilder;
.super Ljava/lang/Object;
.source "DrawerBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static render(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lcn/mhook/fragment/FunctionCatalog$Section;",
            ">;",
            "Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;",
            ")V"
        }
    .end annotation

    .line 25
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 26
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/fragment/FunctionCatalog$Section;

    .line 27
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$layout;->md_drawer_section:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 28
    sget v2, Lcn/mhook/mhook/R$id;->md_section:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v4, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->title:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 29
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 30
    iget-object v0, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/fragment/NavEntry;

    .line 31
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v4, Lcn/mhook/mhook/R$layout;->md_drawer_item:I

    invoke-virtual {v2, v4, p1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 32
    sget v4, Lcn/mhook/mhook/R$id;->md_row_icon:I

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 33
    sget v5, Lcn/mhook/mhook/R$id;->md_row_title:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 34
    sget v6, Lcn/mhook/mhook/R$id;->md_row_badge:I

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 35
    iget v7, v1, Lcn/mhook/fragment/NavEntry;->icon:I

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 36
    iget-object v4, v1, Lcn/mhook/fragment/NavEntry;->title:Ljava/lang/String;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    iget-object v4, v1, Lcn/mhook/fragment/NavEntry;->badge:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v4, v1, Lcn/mhook/fragment/NavEntry;->badge:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 38
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 39
    iget-object v4, v1, Lcn/mhook/fragment/NavEntry;->badge:Ljava/lang/String;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    :cond_1
    new-instance v4, Lcn/mhook/fragment/DrawerBuilder$1;

    invoke-direct {v4, p3, v1}, Lcn/mhook/fragment/DrawerBuilder$1;-><init>(Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;Lcn/mhook/fragment/NavEntry;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    return-void
.end method
