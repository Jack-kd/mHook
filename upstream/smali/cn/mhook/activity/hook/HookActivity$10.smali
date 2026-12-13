.class Lcn/mhook/activity/hook/HookActivity$10;
.super Ljava/lang/Object;
.source "HookActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivity;->initSelectBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/hook/HookActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivity;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivity$10;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 149
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivity$10;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$mexitSelectMode(Lcn/mhook/activity/hook/HookActivity;)V

    return-void
.end method
