.class Lcn/mhook/activity/hook/HookImport$10;
.super Ljava/lang/Object;
.source "HookImport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookImport;->showMultiDialog(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$index:I

.field final synthetic val$list:Lcom/alibaba/fastjson/JSONArray;

.field final synthetic val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookImport$ImportResult;Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 190
    iput-object p1, p0, Lcn/mhook/activity/hook/HookImport$10;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookImport$10;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcn/mhook/activity/hook/HookImport$10;->val$list:Lcom/alibaba/fastjson/JSONArray;

    iput p4, p0, Lcn/mhook/activity/hook/HookImport$10;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 193
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 194
    iget-object p1, p0, Lcn/mhook/activity/hook/HookImport$10;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    iget p2, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lcn/mhook/activity/hook/HookImport$ImportResult;->duplicate:I

    .line 195
    iget-object p1, p0, Lcn/mhook/activity/hook/HookImport$10;->val$activity:Landroid/app/Activity;

    iget-object p2, p0, Lcn/mhook/activity/hook/HookImport$10;->val$list:Lcom/alibaba/fastjson/JSONArray;

    iget v0, p0, Lcn/mhook/activity/hook/HookImport$10;->val$index:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcn/mhook/activity/hook/HookImport$10;->val$result:Lcn/mhook/activity/hook/HookImport$ImportResult;

    invoke-static {p1, p2, v0, v1}, Lcn/mhook/activity/hook/HookImport;->-$$Nest$smprocessNext(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONArray;ILcn/mhook/activity/hook/HookImport$ImportResult;)V

    return-void
.end method
