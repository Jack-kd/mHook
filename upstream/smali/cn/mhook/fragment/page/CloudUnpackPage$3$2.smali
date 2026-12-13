.class Lcn/mhook/fragment/page/CloudUnpackPage$3$2;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage$3;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$2;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 178
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$2;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgettvDevice(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;

    move-result-object v0

    const-string/jumbo v1, "\u4e91\u7aef\u72b6\u6001\u83b7\u53d6\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$2;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$3;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgettvMeta(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
