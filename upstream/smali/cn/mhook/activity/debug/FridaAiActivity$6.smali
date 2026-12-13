.class Lcn/mhook/activity/debug/FridaAiActivity$6;
.super Ljava/lang/Object;
.source "FridaAiActivity.java"

# interfaces
.implements Lcn/mhook/ai/AiSession$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaAiActivity;->send()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaAiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaAiActivity;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$6;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDelta(Ljava/lang/String;)V
    .locals 1

    .line 120
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity$6;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$mappend(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onDone(Ljava/lang/String;)V
    .locals 1

    .line 134
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$6;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$fputrunning(Lcn/mhook/activity/debug/FridaAiActivity;Z)V

    .line 135
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$6;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    const-string v0, "\n"

    invoke-static {p1, v0}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$mappend(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 140
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity$6;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$fputrunning(Lcn/mhook/activity/debug/FridaAiActivity;Z)V

    .line 141
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity$6;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n[\u9519\u8bef] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$mappend(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onReasoning(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onToolEvent(Ljava/lang/String;)V
    .locals 3

    .line 129
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity$6;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->-$$Nest$mappend(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V

    return-void
.end method
