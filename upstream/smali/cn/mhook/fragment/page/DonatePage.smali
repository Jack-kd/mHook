.class public Lcn/mhook/fragment/page/DonatePage;
.super Ljava/lang/Object;
.source "DonatePage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# instance fields
.field private final root:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->page_donate:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/DonatePage;->root:Landroid/view/View;

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/DonatePage;
    .locals 1

    .line 19
    new-instance v0, Lcn/mhook/fragment/page/DonatePage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/DonatePage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    return-object v0
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 28
    iget-object v0, p0, Lcn/mhook/fragment/page/DonatePage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method
