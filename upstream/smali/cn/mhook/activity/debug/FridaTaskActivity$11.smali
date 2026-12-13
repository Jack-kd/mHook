.class Lcn/mhook/activity/debug/FridaTaskActivity$11;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity;->showListDialog(Ljava/lang/String;Ljava/util/List;Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$target:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity;Landroid/widget/EditText;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$11;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaTaskActivity$11;->val$target:Landroid/widget/EditText;

    iput-object p3, p0, Lcn/mhook/activity/debug/FridaTaskActivity$11;->val$items:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 249
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$11;->val$target:Landroid/widget/EditText;

    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$11;->val$items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
