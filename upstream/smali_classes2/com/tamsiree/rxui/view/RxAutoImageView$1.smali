.class Lcom/tamsiree/rxui/view/RxAutoImageView$1;
.super Ljava/lang/Object;
.source "RxAutoImageView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxAutoImageView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxAutoImageView;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxAutoImageView;Landroid/content/Context;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxAutoImageView$1;->this$0:Lcom/tamsiree/rxui/view/RxAutoImageView;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/RxAutoImageView$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxAutoImageView$1;->val$context:Landroid/content/Context;

    sget v1, Lcom/tamsiree/rxui/R$anim;->translate_anim:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 60
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxAutoImageView$1;->this$0:Lcom/tamsiree/rxui/view/RxAutoImageView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxAutoImageView;->access$000(Lcom/tamsiree/rxui/view/RxAutoImageView;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
