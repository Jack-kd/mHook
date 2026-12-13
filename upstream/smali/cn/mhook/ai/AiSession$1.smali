.class Lcn/mhook/ai/AiSession$1;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession;->startLoop(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$listener:Lcn/mhook/ai/AiSession$Listener;

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$system:Ljava/lang/String;

.field final synthetic val$user:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcn/mhook/ai/AiSession$1;->val$system:Ljava/lang/String;

    iput-object p2, p0, Lcn/mhook/ai/AiSession$1;->val$user:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/ai/AiSession$1;->val$ctx:Landroid/content/Context;

    iput-object p4, p0, Lcn/mhook/ai/AiSession$1;->val$main:Landroid/os/Handler;

    iput-object p5, p0, Lcn/mhook/ai/AiSession$1;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 68
    new-instance v1, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 69
    iget-object v0, p0, Lcn/mhook/ai/AiSession$1;->val$system:Ljava/lang/String;

    const-string/jumbo v2, "system"

    invoke-static {v2, v0}, Lcn/mhook/ai/AiSession;->-$$Nest$smmsg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 70
    const-string/jumbo v0, "user"

    iget-object v3, p0, Lcn/mhook/ai/AiSession$1;->val$user:Ljava/lang/String;

    invoke-static {v0, v3}, Lcn/mhook/ai/AiSession;->-$$Nest$smmsg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    move-object v3, v2

    .line 71
    new-instance v2, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v2}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 72
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 75
    :try_start_0
    iget-object v0, p0, Lcn/mhook/ai/AiSession$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0, v4}, Lcn/mhook/ai/McpManager;->collectTools(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 76
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/ai/McpManager$McpTool;

    .line 77
    invoke-virtual {v5}, Lcn/mhook/ai/McpManager$McpTool;->toFunction()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 78
    invoke-static {}, Lcn/mhook/ai/AiSession;->-$$Nest$sfgetavailableTools()Ljava/util/List;

    move-result-object v6

    invoke-virtual {v5}, Lcn/mhook/ai/McpManager$McpTool;->fullName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 81
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    :cond_0
    iget-object v0, p0, Lcn/mhook/ai/AiSession$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0, v2}, Lcn/mhook/ai/AiSession;->-$$Nest$smaddUseSkill(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V

    .line 84
    invoke-static {v2}, Lcn/mhook/ai/AiSession;->-$$Nest$smaddFridaTools(Lcom/alibaba/fastjson/JSONArray;)V

    .line 85
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u90e8\u5206 MCP \u540e\u7aef\u4e0d\u53ef\u7528\uff1a"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcn/mhook/ai/AiSession;->-$$Nest$smjoin(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 87
    iget-object v5, p0, Lcn/mhook/ai/AiSession$1;->val$main:Landroid/os/Handler;

    new-instance v6, Lcn/mhook/ai/AiSession$1$1;

    invoke-direct {v6, p0, v0}, Lcn/mhook/ai/AiSession$1$1;-><init>(Lcn/mhook/ai/AiSession$1;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "MCP \u63a2\u6d4b\u7ed3\u679c\uff1a\u4ee5\u4e0b\u670d\u52a1\u5668\u672c\u6b21\u4e0d\u53ef\u7528\uff0c\u7981\u6b62\u8c03\u7528\u5176\u5de5\u5177\uff1a"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 94
    invoke-static {v4}, Lcn/mhook/ai/AiSession;->-$$Nest$smjoin(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v4, "\u3002\u53ef\u7528\u5de5\u5177\u4ec5\u9650 tools \u5217\u8868\u4e2d\u7684 mcp__ \u524d\u7f00\u3002"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {v3, v0}, Lcn/mhook/ai/AiSession;->-$$Nest$smmsg(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 96
    :cond_1
    iget-object v0, p0, Lcn/mhook/ai/AiSession$1;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcn/mhook/ai/AiSession$1;->val$main:Landroid/os/Handler;

    iget-object v5, p0, Lcn/mhook/ai/AiSession$1;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcn/mhook/ai/AiSession;->-$$Nest$smrunRound(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;ILandroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V

    return-void
.end method
