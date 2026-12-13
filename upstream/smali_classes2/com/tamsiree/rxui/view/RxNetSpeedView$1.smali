.class Lcom/tamsiree/rxui/view/RxNetSpeedView$1;
.super Ljava/lang/Object;
.source "RxNetSpeedView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxNetSpeedView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxNetSpeedView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxNetSpeedView;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;->this$0:Lcom/tamsiree/rxui/view/RxNetSpeedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 199
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;->this$0:Lcom/tamsiree/rxui/view/RxNetSpeedView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->access$100(Lcom/tamsiree/rxui/view/RxNetSpeedView;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;->this$0:Lcom/tamsiree/rxui/view/RxNetSpeedView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->access$000(Lcom/tamsiree/rxui/view/RxNetSpeedView;)J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 200
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;->this$0:Lcom/tamsiree/rxui/view/RxNetSpeedView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->updateViewData()V

    return-void
.end method
