.class Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;
.super Ljava/lang/Object;
.source "RxShapeLoadingView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->freeFall()V

    return-void
.end method
