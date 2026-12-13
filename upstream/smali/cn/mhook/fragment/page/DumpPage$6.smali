.class Lcn/mhook/fragment/page/DumpPage$6;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage;->dumpNow(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/DumpPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$6;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 229
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$6;->this$0:Lcn/mhook/fragment/page/DumpPage;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$minitList(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V

    return-void
.end method
