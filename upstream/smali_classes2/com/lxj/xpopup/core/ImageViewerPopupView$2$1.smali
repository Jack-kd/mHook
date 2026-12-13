.class Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;
.super Landroidx/transition/TransitionListenerAdapter;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$2;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    invoke-direct {p0}, Landroidx/transition/TransitionListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onTransitionEnd(Landroidx/transition/Transition;)V
    .locals 2

    .line 199
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/lxj/xpopup/widget/HackyViewPager;->setVisibility(I)V

    .line 200
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setVisibility(I)V

    .line 201
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$000(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    .line 202
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    iput-boolean v0, p1, Lcom/lxj/xpopup/widget/PhotoViewContainer;->isReleasing:Z

    .line 203
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$201(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    return-void
.end method
