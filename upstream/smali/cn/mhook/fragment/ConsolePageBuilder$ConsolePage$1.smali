.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$1;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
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

    .line 99
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$1;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 102
    iget-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$1;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-static {p1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mstartAuto(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 107
    iget-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$1;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-static {p1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mstopAuto(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    return-void
.end method
