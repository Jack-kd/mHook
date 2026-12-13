.class Lcn/mhook/activity/debug/BreakpointActivity$6;
.super Ljava/lang/Object;
.source "BreakpointActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/BreakpointActivity;->makeRow(Lcn/mhook/debug/HookTaskStore$Item;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/BreakpointActivity;

.field final synthetic val$index:I

.field final synthetic val$it:Lcn/mhook/debug/HookTaskStore$Item;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/BreakpointActivity;Lcn/mhook/debug/HookTaskStore$Item;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$6;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/BreakpointActivity$6;->val$it:Lcn/mhook/debug/HookTaskStore$Item;

    iput p3, p0, Lcn/mhook/activity/debug/BreakpointActivity$6;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 162
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$6;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v0, "\u5220\u9664\u65ad\u70b9"

    .line 163
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$6;->val$it:Lcn/mhook/debug/HookTaskStore$Item;

    .line 164
    invoke-virtual {v0}, Lcn/mhook/debug/HookTaskStore$Item;->title()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/BreakpointActivity$6$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/BreakpointActivity$6$1;-><init>(Lcn/mhook/activity/debug/BreakpointActivity$6;)V

    .line 165
    const-string/jumbo v1, "\u5220\u9664"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 172
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 173
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
