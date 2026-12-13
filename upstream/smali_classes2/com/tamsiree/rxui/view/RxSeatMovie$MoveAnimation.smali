.class Lcom/tamsiree/rxui/view/RxSeatMovie$MoveAnimation;
.super Ljava/lang/Object;
.source "RxSeatMovie.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatMovie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MoveAnimation"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V
    .locals 0

    .line 1026
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$MoveAnimation;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 1030
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Point;

    .line 1032
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$MoveAnimation;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$000(Lcom/tamsiree/rxui/view/RxSeatMovie;Landroid/graphics/Point;)V

    return-void
.end method
