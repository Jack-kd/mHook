.class Lcn/mhook/ai/AiSession$1$1;
.super Ljava/lang/Object;
.source "AiSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/ai/AiSession$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/ai/AiSession$1;

.field final synthetic val$errMsg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/ai/AiSession$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcn/mhook/ai/AiSession$1$1;->this$0:Lcn/mhook/ai/AiSession$1;

    iput-object p2, p0, Lcn/mhook/ai/AiSession$1$1;->val$errMsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 90
    iget-object v0, p0, Lcn/mhook/ai/AiSession$1$1;->this$0:Lcn/mhook/ai/AiSession$1;

    iget-object v0, v0, Lcn/mhook/ai/AiSession$1;->val$listener:Lcn/mhook/ai/AiSession$Listener;

    iget-object v1, p0, Lcn/mhook/ai/AiSession$1$1;->val$errMsg:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcn/mhook/ai/AiSession$Listener;->onToolEvent(Ljava/lang/String;)V

    return-void
.end method
