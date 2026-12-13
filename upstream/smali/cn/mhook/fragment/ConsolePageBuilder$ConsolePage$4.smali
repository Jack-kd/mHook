.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$4;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->bindSwipe()V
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

    .line 198
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$4;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 201
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$4;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mrefresh(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Z)V

    .line 202
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$4;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-static {v0, v1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mrefreshAccount(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Z)V

    return-void
.end method
