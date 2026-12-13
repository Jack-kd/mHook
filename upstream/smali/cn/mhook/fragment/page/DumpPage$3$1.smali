.class Lcn/mhook/fragment/page/DumpPage$3$1;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage$3;->onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/DumpPage$3;

.field final synthetic val$on:Z

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage$3;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->this$1:Lcn/mhook/fragment/page/DumpPage$3;

    iput-object p2, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->val$pkg:Ljava/lang/String;

    iput-boolean p3, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 138
    iget-object p2, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->val$pkg:Ljava/lang/String;

    iget-boolean v0, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->val$on:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {p2, v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$smsetDump(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 139
    iget-object p2, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->this$1:Lcn/mhook/fragment/page/DumpPage$3;

    iget-object p2, p2, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    iget-boolean v0, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->val$on:Z

    if-eqz v0, :cond_0

    const-string/jumbo v0, "\u5df2\u5173\u95ed\u52a8\u6001\u5206\u6790"

    goto :goto_0

    .line 140
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u5f00\u542f\u52a8\u6001\u5206\u6790\uff0cdex \u4fdd\u5b58\u5230 /data/mHook/"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/dump/\uff0c\u91cd\u542f\u76ee\u6807\u5e94\u7528\u540e\u751f\u6548"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    :goto_0
    invoke-static {p2, v1, v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mtoast(Lcn/mhook/fragment/page/DumpPage;ZLjava/lang/String;)V

    goto :goto_1

    .line 142
    :cond_1
    iget-object p2, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->this$1:Lcn/mhook/fragment/page/DumpPage$3;

    iget-object p2, p2, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    const/4 v0, 0x0

    const-string/jumbo v1, "\u5f00\u542f\u5931\u8d25\uff1a\u5185\u5b58\u5206\u6790\u9700\u8981 root \u6743\u9650\u5199\u5165 /data/mHook\uff0c\u5f53\u524d\u8bbe\u5907\u4f3c\u4e4e\u672a\u6388\u4e88 root"

    invoke-static {p2, v0, v1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mtoast(Lcn/mhook/fragment/page/DumpPage;ZLjava/lang/String;)V

    .line 144
    :goto_1
    iget-object p2, p0, Lcn/mhook/fragment/page/DumpPage$3$1;->this$1:Lcn/mhook/fragment/page/DumpPage$3;

    iget-object p2, p2, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    const-string v0, ""

    invoke-static {p2, v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$minitList(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V

    .line 145
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
