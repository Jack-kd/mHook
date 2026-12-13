.class Lcn/mhook/fragment/page/StressPage$13;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->buildRow(Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 720
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$13;->this$0:Lcn/mhook/fragment/page/StressPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$13;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 723
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$13;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$13;->val$id:Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mconfirmCancel(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V

    return-void
.end method
