.class Lcn/mhook/fragment/page/StressPage$2;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$2;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 149
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$2;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetadvancedOpen(Lcn/mhook/fragment/page/StressPage;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fputadvancedOpen(Lcn/mhook/fragment/page/StressPage;Z)V

    .line 150
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$2;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetadvancedBox(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 151
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$2;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetadvancedBox(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$2;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetadvancedOpen(Lcn/mhook/fragment/page/StressPage;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 153
    :cond_1
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$2;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgettvAdvancedToggle(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$2;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetadvancedOpen(Lcn/mhook/fragment/page/StressPage;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 154
    const-string/jumbo v0, "\u9ad8\u7ea7\u9009\u9879\uff08\u70b9\u51fb\u6536\u8d77\uff09"

    goto :goto_1

    .line 155
    :cond_2
    const-string/jumbo v0, "\u9ad8\u7ea7\u9009\u9879\uff1a\u8bf7\u6c42\u4f53 / Cookie / \u6821\u9a8c\u4e32"

    .line 153
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
