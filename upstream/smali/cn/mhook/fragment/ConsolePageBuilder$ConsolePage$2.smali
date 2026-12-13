.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$2;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->bindHeader()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$2;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 126
    iget-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$2;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object p1, p1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    instance-of p1, p1, Lcn/mhook/activity/MainActivity;

    if-eqz p1, :cond_0

    .line 127
    iget-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$2;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object p1, p1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    check-cast p1, Lcn/mhook/activity/MainActivity;

    const/16 v0, 0x1b

    .line 128
    invoke-virtual {p1, v0}, Lcn/mhook/activity/MainActivity;->openInlinePage(I)V

    :cond_0
    return-void
.end method
