.class Lcn/mhook/fragment/page/SoDumpPage$4$1;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SoDumpPage$4;->onLog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/SoDumpPage$4;

.field final synthetic val$line:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SoDumpPage$4;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$4$1;->this$1:Lcn/mhook/fragment/page/SoDumpPage$4;

    iput-object p2, p0, Lcn/mhook/fragment/page/SoDumpPage$4$1;->val$line:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 156
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$4$1;->this$1:Lcn/mhook/fragment/page/SoDumpPage$4;

    iget-object v0, v0, Lcn/mhook/fragment/page/SoDumpPage$4;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage$4$1;->val$line:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$mappend(Lcn/mhook/fragment/page/SoDumpPage;Ljava/lang/String;)V

    return-void
.end method
