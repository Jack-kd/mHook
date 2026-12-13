.class public Lcn/mhook/ai/McpManager$McpTool;
.super Ljava/lang/Object;
.source "McpManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/ai/McpManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "McpTool"
.end annotation


# instance fields
.field public description:Ljava/lang/String;

.field public parameters:Lcom/alibaba/fastjson/JSONObject;

.field public serverName:Ljava/lang/String;

.field public toolName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fullName()Ljava/lang/String;
    .locals 2

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mcp__"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/ai/McpManager$McpTool;->serverName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "__"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/ai/McpManager$McpTool;->toolName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toFunction()Lcom/alibaba/fastjson/JSONObject;
    .locals 4

    .line 33
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 34
    const-string v2, "name"

    invoke-virtual {p0}, Lcn/mhook/ai/McpManager$McpTool;->fullName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    iget-object v2, p0, Lcn/mhook/ai/McpManager$McpTool;->description:Ljava/lang/String;

    if-nez v2, :cond_0

    const-string v2, ""

    :cond_0
    const-string v3, "description"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    iget-object v2, p0, Lcn/mhook/ai/McpManager$McpTool;->parameters:Lcom/alibaba/fastjson/JSONObject;

    if-nez v2, :cond_1

    new-instance v2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v2, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    :cond_1
    const-string v3, "parameters"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    new-instance v2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v2, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 38
    const-string/jumbo v1, "type"

    const-string v3, "function"

    invoke-virtual {v2, v1, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    invoke-virtual {v2, v3, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2
.end method
