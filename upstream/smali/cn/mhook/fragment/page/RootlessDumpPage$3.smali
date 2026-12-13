.class Lcn/mhook/fragment/page/RootlessDumpPage$3;
.super Ljava/lang/Object;
.source "RootlessDumpPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/RootlessDumpPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/RootlessDumpPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/RootlessDumpPage;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$3;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 101
    iget-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$3;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/RootlessDumpPage;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 102
    iget-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage$3;->this$0:Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/RootlessDumpPage;->-$$Nest$fgetoutLog(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
