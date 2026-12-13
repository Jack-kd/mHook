.class Lcom/tamsiree/rxui/view/dialog/RxDialogDate$2;
.super Ljava/lang/Object;
.source "RxDialogDate.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogDate;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$2;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogDate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 193
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$2;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogDate;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->access$200(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setVisibility(I)V

    return-void

    .line 195
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$2;->this$0:Lcom/tamsiree/rxui/view/dialog/RxDialogDate;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->access$200(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setVisibility(I)V

    return-void
.end method
