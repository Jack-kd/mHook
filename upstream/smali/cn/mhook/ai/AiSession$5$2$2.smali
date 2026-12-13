.class Lcn/mhook/ai/AiSession$5$2$2;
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

    .line 271
    iput-object p1, p0, Lcn/mhook/ai/AiSession$5$2$2;->this$1:Lcn/mhook/ai/AiSession$5$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 274
    iget-object v0, p0, Lcn/mhook/ai/AiSession$5$2$2;->this$1:Lcn/mhook/ai/AiSession$5$2;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5$2;->this$0:Lcn/mhook/ai/AiSession$5;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$5;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    const-string v1, ""

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onDone(Ljava/lang/String;)V

    return-void
.end method
