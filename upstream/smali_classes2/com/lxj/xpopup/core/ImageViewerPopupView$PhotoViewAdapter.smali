.class public Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PhotoViewAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;


# direct methods
.method public constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .locals 0

    .line 455
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 486
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 458
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    if-eqz v0, :cond_0

    const v0, 0x3fffffff    # 1.9999999f

    return v0

    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 4

    .line 469
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;-><init>(Landroid/content/Context;)V

    .line 471
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    if-eqz v1, :cond_1

    .line 472
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-boolean v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int v3, p2, v3

    goto :goto_0

    :cond_0
    move v3, p2

    :goto_0
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, p2, v2, v0}, Lcom/lxj/xpopup/interfaces/XPopupImageLoader;->loadImage(ILjava/lang/Object;Landroid/widget/ImageView;)V

    .line 474
    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 475
    new-instance p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;)V

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
