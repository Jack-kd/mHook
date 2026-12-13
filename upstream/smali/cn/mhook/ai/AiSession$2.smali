.class Lcn/mhook/ai/AiSession$2;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession;->runRound(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONArray;ILandroid/os/Handler;Lcn/mhook/ai/AiSession$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$listener:Lcn/mhook/ai/AiSession$Listener;


# direct methods
.method constructor <init>(Lcn/mhook/ai/AiSession$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lcn/mhook/ai/AiSession$2;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 107
    iget-object v0, p0, Lcn/mhook/ai/AiSession$2;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    const-string v1, ""

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onDone(Ljava/lang/String;)V

    return-void
.end method
