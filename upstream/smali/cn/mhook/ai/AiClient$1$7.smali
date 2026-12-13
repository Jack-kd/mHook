.class Lcn/mhook/ai/AiClient$1$7;
.super Ljava/lang/Object;
.source "AiClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiClient$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/ai/AiClient$1;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/mhook/ai/AiClient$1;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lcn/mhook/ai/AiClient$1$7;->this$0:Lcn/mhook/ai/AiClient$1;

    iput-object p2, p0, Lcn/mhook/ai/AiClient$1$7;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 215
    iget-object v0, p0, Lcn/mhook/ai/AiClient$1$7;->this$0:Lcn/mhook/ai/AiClient$1;

    iget-object v0, v0, Lcn/mhook/ai/AiClient$1;->val$listener:Lcn/mhook/ai/AiClient$Listener;

    iget-object v1, p0, Lcn/mhook/ai/AiClient$1$7;->val$t:Ljava/lang/Throwable;

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiClient$Listener;->onError(Ljava/lang/Throwable;)V

    return-void
.end method
