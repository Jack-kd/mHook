.class Lcn/mhook/activity/appxw/AppWXAdapter$1;
.super Ljava/lang/Object;
.source "AppWXAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppWXAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/appxw/AppWXItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/appxw/AppWXAdapter;

.field final synthetic val$item:Lcn/mhook/activity/appxw/AppWXItem;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppWXAdapter;Lcn/mhook/activity/appxw/AppWXItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 29
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppWXAdapter$1;->this$0:Lcn/mhook/activity/appxw/AppWXAdapter;

    iput-object p2, p0, Lcn/mhook/activity/appxw/AppWXAdapter$1;->val$item:Lcn/mhook/activity/appxw/AppWXItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 32
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 33
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppWXAdapter$1;->val$item:Lcn/mhook/activity/appxw/AppWXItem;

    invoke-virtual {v0}, Lcn/mhook/activity/appxw/AppWXItem;->getPkg()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pkg"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppWXAdapter$1;->this$0:Lcn/mhook/activity/appxw/AppWXAdapter;

    invoke-static {v0}, Lcn/mhook/activity/appxw/AppWXAdapter;->access$000(Lcn/mhook/activity/appxw/AppWXAdapter;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {v0, v1, p1}, Lcom/tamsiree/rxkit/RxActivityTool;->skipActivity(Landroid/content/Context;Ljava/lang/Class;Landroid/os/Bundle;)V

    return-void
.end method
