.class Lcn/mhook/fragment/page/SoDumpPage$3;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SoDumpPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SoDumpPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SoDumpPage;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$3;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 108
    iget-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$3;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetrunning(Lcn/mhook/fragment/page/SoDumpPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 109
    iget-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$3;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fputcancel(Lcn/mhook/fragment/page/SoDumpPage;Z)V

    .line 110
    iget-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$3;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgettvStatus(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/widget/TextView;

    move-result-object p1

    const-string/jumbo v0, "\u6b63\u5728\u505c\u6b62\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
