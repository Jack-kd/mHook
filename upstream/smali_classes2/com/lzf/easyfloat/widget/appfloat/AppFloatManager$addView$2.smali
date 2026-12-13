.class public final Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;
.super Ljava/lang/Object;
.source "AppFloatManager.kt"

# interfaces
.implements Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->addView()V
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
        "com/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2",
        "Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;",
        "onLayout",
        "",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# instance fields
.field final synthetic $floatingView:Landroid/view/View;

.field final synthetic this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;


# direct methods
.method constructor <init>(Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .line 89
    iput-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    iput-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;->$floatingView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayout()V
    .locals 5

    .line 91
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getFrameLayout()Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-static {v0, v1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->access$setGravity(Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;Landroid/view/View;)V

    .line 93
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getFilterSelf$easyfloat_release()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getShowPattern()Lcom/lzf/easyfloat/enums/ShowPattern;

    move-result-object v0

    sget-object v1, Lcom/lzf/easyfloat/enums/ShowPattern;->BACKGROUND:Lcom/lzf/easyfloat/enums/ShowPattern;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 94
    :cond_0
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    iget-object v1, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;->$floatingView:Landroid/view/View;

    const-string v2, "floatingView"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->access$enterAnim(Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;Landroid/view/View;)V

    return-void

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$2;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v1, v2}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->setVisible$default(Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;IZILjava/lang/Object;)V

    return-void
.end method
