.class Lcn/mhook/fragment/page/CloudUnpackPage$14;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->uiPost(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

.field final synthetic val$pct:I

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 586
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$14;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iput p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$14;->val$pct:I

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudUnpackPage$14;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 589
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$14;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iget v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$14;->val$pct:I

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$14;->val$text:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mshowProgress(Lcn/mhook/fragment/page/CloudUnpackPage;ILjava/lang/String;)V

    return-void
.end method
