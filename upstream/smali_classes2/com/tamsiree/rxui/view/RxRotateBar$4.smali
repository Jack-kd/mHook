.class Lcom/tamsiree/rxui/view/RxRotateBar$4;
.super Ljava/lang/Object;
.source "RxRotateBar.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxRotateBar;->initRatingAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxRotateBar;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxRotateBar;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$4;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar$4;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/RxRotateBar;->access$602(Lcom/tamsiree/rxui/view/RxRotateBar;I)I

    .line 148
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar$4;->this$0:Lcom/tamsiree/rxui/view/RxRotateBar;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxRotateBar;->invalidate()V

    return-void
.end method
