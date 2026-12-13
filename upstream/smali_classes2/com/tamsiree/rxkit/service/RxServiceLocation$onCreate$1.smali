.class final Lcom/tamsiree/rxkit/service/RxServiceLocation$onCreate$1;
.super Ljava/lang/Object;
.source "RxServiceLocation.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxkit/service/RxServiceLocation;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxkit/service/RxServiceLocation;)V
    .locals 0

    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$onCreate$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 61
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 62
    iget-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$onCreate$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "applicationContext"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$onCreate$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {v2}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getMOnLocationChangeListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    move-result-object v6

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/tamsiree/rxkit/RxLocationTool;->registerLocation(Landroid/content/Context;JJLcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$setSuccess$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Z)V

    .line 63
    iget-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$onCreate$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {v0}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$isSuccess$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "init success"

    invoke-static {v0}, Lcom/tamsiree/rxkit/view/RxToast;->success(Ljava/lang/String;)V

    .line 64
    :cond_0
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method
