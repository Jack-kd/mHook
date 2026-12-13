.class Lcn/mhook/fragment/page/CloudRegisterPage$6$2;
.super Ljava/lang/Object;
.source "CloudRegisterPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudRegisterPage$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudRegisterPage$6;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudRegisterPage$6;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$2;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 224
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$6$2;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$6;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudRegisterPage$6;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    const-string/jumbo v1, "\u7f51\u7edc\u5f02\u5e38\uff0c\u63d0\u4ea4\u65f6\u4f1a\u518d\u6821\u9a8c"

    sget v2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$mhintCode(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;I)V

    return-void
.end method
