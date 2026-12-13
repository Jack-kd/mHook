.class Lcn/mhook/activity/debug/BreakpointActivity$1;
.super Ljava/lang/Object;
.source "BreakpointActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/BreakpointActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/BreakpointActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/BreakpointActivity;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$1;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 65
    iget-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$1;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/debug/BreakpointActivity;->finish()V

    return-void
.end method
