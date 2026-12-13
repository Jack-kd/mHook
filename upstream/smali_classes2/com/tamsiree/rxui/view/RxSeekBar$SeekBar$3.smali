.class Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RxSeekBar.java"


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

    .line 625
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$3;->this$1:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 628
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$3;->this$1:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$2102(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    .line 629
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$3;->this$1:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxSeekBar;->invalidate()V

    return-void
.end method
