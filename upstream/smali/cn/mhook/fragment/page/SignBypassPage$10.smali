.class Lcn/mhook/fragment/page/SignBypassPage$10;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SignBypassPage;->log(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SignBypassPage;

.field final synthetic val$line:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 542
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->val$line:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 545
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetoutLog(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 546
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/SignBypassPage;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->val$line:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 547
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/SignBypassPage;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x1770

    if-le v0, v1, :cond_1

    .line 548
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/SignBypassPage;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/SignBypassPage;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit16 v1, v1, -0x1388

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 550
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetoutLog(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/SignBypassPage;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 551
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$10;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetroot(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/view/View;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->out_scroll:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_2

    .line 552
    new-instance v1, Lcn/mhook/fragment/page/SignBypassPage$10$1;

    invoke-direct {v1, p0, v0}, Lcn/mhook/fragment/page/SignBypassPage$10$1;-><init>(Lcn/mhook/fragment/page/SignBypassPage$10;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method
