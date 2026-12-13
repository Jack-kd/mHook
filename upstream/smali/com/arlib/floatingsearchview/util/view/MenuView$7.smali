.class Lcom/arlib/floatingsearchview/util/view/MenuView$7;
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

.field final synthetic val$currentChild:Landroid/view/View;

.field final synthetic val$destTransX:F


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;F)V
    .locals 0

    .line 329
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$7;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    iput-object p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$7;->val$currentChild:Landroid/view/View;

    iput p3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$7;->val$destTransX:F

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 333
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$7;->val$currentChild:Landroid/view/View;

    iget v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$7;->val$destTransX:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method
