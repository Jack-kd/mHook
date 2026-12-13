.class Lcn/mhook/fragment/page/DumpPage$8$1;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/DumpPage$8;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage$8;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$8$1;->this$1:Lcn/mhook/fragment/page/DumpPage$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 292
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$8$1;->this$1:Lcn/mhook/fragment/page/DumpPage$8;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$8;->this$0:Lcn/mhook/fragment/page/DumpPage;

    const/4 v1, 0x0

    const-string/jumbo v2, "\u5bfc\u51fa\u5931\u8d25\uff1a\u5206\u6790\u76ee\u5f55\u4e3a\u7a7a\u6216\u975e root"

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mtoast(Lcn/mhook/fragment/page/DumpPage;ZLjava/lang/String;)V

    return-void
.end method
