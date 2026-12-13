.class Lcn/mhook/fragment/page/XpNoticePage$1;
.super Ljava/lang/Object;
.source "XpNoticePage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/XpNoticePage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/XpNoticePage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/XpNoticePage;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage$1;->this$0:Lcn/mhook/fragment/page/XpNoticePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 77
    invoke-static {}, Lcn/mhook/xp/XpGuard;->recheck()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 78
    iget-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage$1;->this$0:Lcn/mhook/fragment/page/XpNoticePage;

    invoke-static {p1}, Lcn/mhook/fragment/page/XpNoticePage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/XpNoticePage;)Landroid/app/Activity;

    move-result-object p1

    const-string/jumbo v0, "\u6a21\u5757\u5df2\u6fc0\u6d3b"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 79
    iget-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage$1;->this$0:Lcn/mhook/fragment/page/XpNoticePage;

    invoke-static {p1}, Lcn/mhook/fragment/page/XpNoticePage;->-$$Nest$fgetonBack(Lcn/mhook/fragment/page/XpNoticePage;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 80
    iget-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage$1;->this$0:Lcn/mhook/fragment/page/XpNoticePage;

    invoke-static {p1}, Lcn/mhook/fragment/page/XpNoticePage;->-$$Nest$fgetonBack(Lcn/mhook/fragment/page/XpNoticePage;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void

    .line 83
    :cond_1
    iget-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage$1;->this$0:Lcn/mhook/fragment/page/XpNoticePage;

    invoke-static {p1}, Lcn/mhook/fragment/page/XpNoticePage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/XpNoticePage;)Landroid/app/Activity;

    move-result-object p1

    const-string/jumbo v0, "\u4ecd\u672a\u68c0\u6d4b\u5230\u6a21\u5757\uff0c\u8bf7\u786e\u8ba4\u5df2\u5728\u7ba1\u7406\u5668\u4e2d\u542f\u7528\u5e76\u91cd\u542f\u672c\u5e94\u7528"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
