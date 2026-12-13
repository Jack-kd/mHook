.class Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RxPopupViewManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->animateDismiss(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;

.field final synthetic val$byUser:Z

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;Landroid/view/View;Z)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;->this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;->val$view:Landroid/view/View;

    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;->val$byUser:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    .line 202
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 203
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;->this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->access$000(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 204
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;->this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->access$000(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;->val$byUser:Z

    invoke-interface {p1, v0, v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;->onTipDismissed(Landroid/view/View;IZ)V

    :cond_0
    return-void
.end method
