.class Lcom/lxj/xpopup/core/ImageViewerPopupView$6;
.super Ljava/lang/Object;
.source "ImageViewerPopupView.java"

# interfaces
.implements Lcom/lxj/xpermission/XPermission$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->save()V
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

    .line 441
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied()V
    .locals 3

    .line 450
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u6ca1\u6709\u4fdd\u5b58\u6743\u9650\uff0c\u4fdd\u5b58\u529f\u80fd\u65e0\u6cd5\u4f7f\u7528\uff01"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onGranted()V
    .locals 5

    .line 445
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-boolean v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    iget-object v4, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v4, v4, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    rem-int/2addr v3, v4

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$6;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    :goto_0
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->saveBmpToAlbum(Landroid/content/Context;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Ljava/lang/Object;)V

    return-void
.end method
