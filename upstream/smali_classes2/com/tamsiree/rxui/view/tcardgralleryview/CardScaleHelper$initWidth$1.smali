.class public final Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;
.super Ljava/lang/Object;
.source "CardScaleHelper.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->initWidth()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 67
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMRecyclerView$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I

    move-result v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$setMCardGalleryWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V

    .line 68
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMCardGalleryWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMContext$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x2

    int-to-float v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMPagePadding$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I

    move-result v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMShowLeftCardWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I

    move-result v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Lcom/tamsiree/rxkit/RxImageTool;->dip2px(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$setMCardWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V

    .line 69
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMCardWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$setMOnePageWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V

    .line 70
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMRecyclerView$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->getCurrentItemPos()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    .line 71
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$onScrolledChangedCallback(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)V

    return-void
.end method
