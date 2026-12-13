.class public final Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$1;
.super Ljava/lang/Object;
.source "AppFloatManager.kt"

# interfaces
.implements Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;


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
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$1",
        "Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;",
        "onTouch",
        "",
        "event",
        "Landroid/view/MotionEvent;",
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
.field final synthetic this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;


# direct methods
.method constructor <init>(Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$1;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/MotionEvent;)V
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$1;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-static {v0}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->access$getTouchUtils$p(Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;)Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;

    move-result-object v0

    iget-object v1, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$1;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getFrameLayout()Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$1;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-virtual {v2}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    iget-object v3, p0, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager$addView$1;->this$0:Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-virtual {v3}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/lzf/easyfloat/widget/appfloat/TouchUtils;->updateFloat(Landroid/view/View;Landroid/view/MotionEvent;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method
