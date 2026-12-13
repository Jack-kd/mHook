.class Lcn/mhook/fragment/page/CloudUnpackPage$6;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->buildRow(Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 294
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$6;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$6;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 297
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$6;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$6;->val$id:Ljava/lang/String;

    const-string v1, "cancel"

    invoke-static {p1, v0, v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mact(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
