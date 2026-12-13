.class Lcn/mhook/activity/SignBypassActivity$11;
.super Ljava/lang/Object;
.source "SignBypassActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SignBypassActivity;

.field final synthetic val$line:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SignBypassActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 530
    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    iput-object p2, p0, Lcn/mhook/activity/SignBypassActivity$11;->val$line:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 533
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetoutLog(Lcn/mhook/activity/SignBypassActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 534
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetlogBuf(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity$11;->val$line:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 535
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetlogBuf(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x1770

    if-le v0, v1, :cond_1

    .line 536
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetlogBuf(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetlogBuf(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit16 v1, v1, -0x1388

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 538
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetoutLog(Lcn/mhook/activity/SignBypassActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetlogBuf(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 539
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$11;->this$0:Lcn/mhook/activity/SignBypassActivity;

    sget v1, Lcn/mhook/mhook/R$id;->out_scroll:I

    invoke-virtual {v0, v1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_2

    .line 540
    new-instance v1, Lcn/mhook/activity/SignBypassActivity$11$1;

    invoke-direct {v1, p0, v0}, Lcn/mhook/activity/SignBypassActivity$11$1;-><init>(Lcn/mhook/activity/SignBypassActivity$11;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method
