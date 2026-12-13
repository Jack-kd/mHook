.class Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView$1;
.super Ljava/lang/Object;
.source "RxDialogScaleView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 121
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->cancel()V

    return-void
.end method
