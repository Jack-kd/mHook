.class Lcom/lxj/xpopup/core/ImageViewerPopupView$4;
.super Landroidx/transition/TransitionListenerAdapter;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->doDismissAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Landroidx/transition/TransitionListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onTransitionEnd(Landroidx/transition/Transition;)V
    .locals 2

    .line 258
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->doAfterDismiss()V

    .line 259
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/lxj/xpopup/widget/HackyViewPager;->setVisibility(I)V

    .line 260
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setVisibility(I)V

    .line 261
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setScaleX(F)V

    .line 262
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setScaleY(F)V

    .line 263
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleX(F)V

    .line 264
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleY(F)V

    .line 265
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    invoke-virtual {p1, v0}, Lcom/lxj/xpopup/widget/BlankView;->setVisibility(I)V

    return-void
.end method
