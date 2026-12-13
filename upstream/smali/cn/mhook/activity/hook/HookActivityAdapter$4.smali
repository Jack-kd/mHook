.class Lcn/mhook/activity/hook/HookActivityAdapter$4;
.super Ljava/lang/Object;
.source "HookActivityAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivityAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/hook/HookActivityItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

.field final synthetic val$appver:Ljava/lang/String;

.field final synthetic val$item:Lcn/mhook/activity/hook/HookActivityItem;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$4;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$4;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    iput-object p3, p0, Lcn/mhook/activity/hook/HookActivityAdapter$4;->val$appver:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 127
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$4;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$200(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v0, "\u7248\u672c\u5bf9\u6bd4"

    .line 128
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u914d\u7f6e\u68c0\u6d4b\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 129
    iget-object v1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$4;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {v1}, Lcn/mhook/activity/hook/HookActivityItem;->getVer()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$4;->val$appver:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "\u901a\u8fc7"

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "\u4e0d\u901a\u8fc7"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n\u914d\u7f6e\u7248\u672c\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$4;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    .line 130
    invoke-virtual {v1}, Lcn/mhook/activity/hook/HookActivityItem;->getVer()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u5e94\u7528\u7248\u672c\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 131
    iget-object v1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$4;->val$appver:Ljava/lang/String;

    if-nez v1, :cond_1

    const-string/jumbo v1, "\u672a\u5b89\u88c5"

    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo v0, "\u5173\u95ed"

    const/4 v1, 0x0

    .line 132
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 133
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
