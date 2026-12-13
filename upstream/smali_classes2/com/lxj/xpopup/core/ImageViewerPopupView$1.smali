.class Lcom/lxj/xpopup/core/ImageViewerPopupView$1;
.super Landroidx/viewpager/widget/ViewPager$SimpleOnPageChangeListener;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->initPopupContent()V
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

    .line 109
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Landroidx/viewpager/widget/ViewPager$SimpleOnPageChangeListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageSelected(I)V
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iput p1, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    .line 113
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$000(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    .line 115
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcViewUpdateListener:Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcViewUpdateListener:Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-interface {v0, v1, p1}, Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;->onSrcViewUpdate(Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V

    :cond_0
    return-void
.end method
