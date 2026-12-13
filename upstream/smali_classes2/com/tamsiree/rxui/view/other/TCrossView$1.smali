.class Lcom/tamsiree/rxui/view/other/TCrossView$1;
.super Ljava/lang/Object;
.source "TCrossView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/other/TCrossView;->toggle(J)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/other/TCrossView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/other/TCrossView;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView$1;->this$0:Lcom/tamsiree/rxui/view/other/TCrossView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView$1;->this$0:Lcom/tamsiree/rxui/view/other/TCrossView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/other/TCrossView;->access$100(Lcom/tamsiree/rxui/view/other/TCrossView;F)V

    return-void
.end method
