.class Lcn/mhook/ai/AiSession$5$2$3;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession$5$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/ai/AiSession$5$2;


# direct methods
.method constructor <init>(Lcn/mhook/ai/AiSession$5$2;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lcn/mhook/ai/AiSession$5$2$3;->this$1:Lcn/mhook/ai/AiSession$5$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 282
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$3;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v1, v0, Lcn/mhook/ai/AiSession$5;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$3;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v2, v0, Lcn/mhook/ai/AiSession$5;->val$messages:Lcom/alibaba/fastjson/JSONArray;

    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$3;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v3, v0, Lcn/mhook/ai/AiSession$5;->val$tools:Lcom/alibaba/fastjson/JSONArray;

    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$3;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget v4, v0, Lcn/mhook/ai/AiSession$5$2;->val$next:I

    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$3;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v5, v0, Lcn/mhook/ai/AiSession$5;->val$main:Landroid/os/Handler;

    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$3;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v6, v0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-static/range {v1 .. v6}, Lcn/mhook/ai/AiSession;->-$$Nest$smrunRound(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;ILandroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V

    return-void
.end method
