.class Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$2;
.super Ljava/lang/Object;
.source "RxSeekBar.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->materialRestore()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)V
    .locals 0

    .line 618
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$2;->this$1:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 621
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$2;->this$1:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$2102(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    .line 622
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$2;->this$1:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxSeekBar;->invalidate()V

    return-void
.end method
