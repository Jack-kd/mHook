.class Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ViewPropertyObjectAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->withEndAction(Ljava/lang/Runnable;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

.field final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;Ljava/lang/Runnable;)V
    .locals 0

    .line 624
    iput-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$2;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    iput-object p2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$2;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 627
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$2;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 628
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$2;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    invoke-virtual {p1, p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->removeListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    return-void
.end method
