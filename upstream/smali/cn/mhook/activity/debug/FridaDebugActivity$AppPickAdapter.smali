.class Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;
.super Landroid/widget/BaseAdapter;
.source "FridaDebugActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AppPickAdapter"
.end annotation


# instance fields
.field private final data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final inflater:Landroid/view/LayoutInflater;

.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;",
            ">;)V"
        }
    .end annotation

    .line 505
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 506
    iput-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;->data:Ljava/util/List;

    .line 507
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 512
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 517
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 528
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;->inflater:Landroid/view/LayoutInflater;

    sget v0, Lcn/mhook/mhook/R$layout;->item_app_pick:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 530
    :cond_0
    iget-object p3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;->data:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;

    .line 531
    sget p3, Lcn/mhook/mhook/R$id;->iv_app_icon:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    .line 532
    sget v0, Lcn/mhook/mhook/R$id;->tv_app_name:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 533
    sget v1, Lcn/mhook/mhook/R$id;->tv_app_pkg:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 534
    iget-object v2, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_1

    .line 535
    iget-object v2, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 537
    :cond_1
    sget v2, Lcn/mhook/mhook/R$drawable;->ic_xp:I

    invoke-virtual {p3, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 539
    :goto_0
    iget-object p3, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 540
    iget-object p1, p1, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->pkg:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
