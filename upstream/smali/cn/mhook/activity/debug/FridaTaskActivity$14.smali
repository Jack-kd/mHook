.class Lcn/mhook/activity/debug/FridaTaskActivity$14;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity;->bindScriptTools()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaTaskActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$14;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 274
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$14;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetetScript(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
