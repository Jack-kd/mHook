.class Lcom/tamsiree/rxui/view/RxSeatMovie$2;
.super Ljava/lang/Object;
.source "RxSeatMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatMovie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V
    .locals 0

    .line 522
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 525
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverview:Z

    .line 526
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    return-void
.end method
