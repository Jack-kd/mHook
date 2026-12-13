.class Lcom/arlib/floatingsearchview/util/view/MenuView$12;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MenuView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/util/view/MenuView;->hideIfRoomItems(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

.field final synthetic val$actionItemsCount:I


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/util/view/MenuView;I)V
    .locals 0

    .line 398
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$12;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    iput p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$12;->val$actionItemsCount:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 402
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$12;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->access$400(Lcom/arlib/floatingsearchview/util/view/MenuView;)Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 403
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$12;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->access$300(Lcom/arlib/floatingsearchview/util/view/MenuView;)F

    move-result v0

    float-to-int v0, v0

    iget v1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$12;->val$actionItemsCount:I

    mul-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->access$502(Lcom/arlib/floatingsearchview/util/view/MenuView;I)I

    .line 404
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$12;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->access$400(Lcom/arlib/floatingsearchview/util/view/MenuView;)Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;

    move-result-object p1

    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$12;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->access$500(Lcom/arlib/floatingsearchview/util/view/MenuView;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;->onItemsMenuVisibleWidthChanged(I)V

    :cond_0
    return-void
.end method
