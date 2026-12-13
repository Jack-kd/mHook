.class Lcn/mhook/activity/debug/FridaDebugActivity$13;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->showDownloadDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

.field final synthetic val$abi:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 266
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$13;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$13;->val$abi:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 269
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$13;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$13;->val$abi:Ljava/lang/String;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p2, v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eq p2, v3, :cond_1

    move v2, v3

    :cond_1
    invoke-static {p1, v0, v1, v2}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mdownloadFrida(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;ZZ)V

    return-void
.end method
