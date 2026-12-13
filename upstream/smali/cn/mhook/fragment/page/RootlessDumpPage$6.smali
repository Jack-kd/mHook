.class Lcn/mhook/fragment/page/RootlessDumpPage$6;
.super Ljava/lang/Object;
.source "RootlessDumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/RootlessDumpPage;->log(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

.field final synthetic val$line:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 267
    iput-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->val$line:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 270
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 271
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/RootlessDumpPage;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/RootlessDumpPage;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    :cond_0
    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/RootlessDumpPage;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->val$line:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetoutLog(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/RootlessDumpPage;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage$6;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetroot(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/view/View;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->out_scroll:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 275
    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$6$1;

    invoke-direct {v1, p0, v0}, Lcn/mhook/fragment/page/RootlessDumpPage$6$1;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage$6;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
