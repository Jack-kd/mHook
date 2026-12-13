.class Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ViewPropertyObjectAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;


# direct methods
.method constructor <init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;)V
    .locals 0

    .line 645
    iput-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$3;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 655
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$3;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    invoke-static {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->access$000(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 656
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$3;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    invoke-static {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->access$100(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    .line 648
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$3;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    invoke-static {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->access$000(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 649
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$3;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    invoke-static {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->access$100(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method
