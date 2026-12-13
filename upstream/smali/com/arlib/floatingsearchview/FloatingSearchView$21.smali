.class Lcom/arlib/floatingsearchview/FloatingSearchView$21;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->closeMenuDrawable(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

.field final synthetic val$drawerArrowDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;)V
    .locals 0

    .line 1761
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$21;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$21;->val$drawerArrowDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 1765
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1766
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$21;->val$drawerArrowDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-virtual {v0, p1}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;->setProgress(F)V

    return-void
.end method
