.class public Lcn/mhook/fragment/page/TextPage;
.super Ljava/lang/Object;
.source "TextPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# instance fields
.field private final root:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->page_text:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/TextPage;->root:Landroid/view/View;

    .line 25
    sget p2, Lcn/mhook/mhook/R$id;->text_content:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 27
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Lcn/mhook/fragment/page/TextPage;
    .locals 1

    .line 20
    new-instance v0, Lcn/mhook/fragment/page/TextPage;

    invoke-direct {v0, p0, p1, p2}, Lcn/mhook/fragment/page/TextPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V

    return-object v0
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 33
    iget-object v0, p0, Lcn/mhook/fragment/page/TextPage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method
