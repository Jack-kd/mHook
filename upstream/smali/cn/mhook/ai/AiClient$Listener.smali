.class public interface abstract Lcn/mhook/ai/AiClient$Listener;
.super Ljava/lang/Object;
.source "AiClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/ai/AiClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onDelta(Ljava/lang/String;)V
.end method

.method public abstract onDone(Ljava/lang/String;)V
.end method

.method public abstract onError(Ljava/lang/Throwable;)V
.end method

.method public abstract onReasoning(Ljava/lang/String;)V
.end method

.method public abstract onToolCalls(Lcom/alibaba/fastjson/JSONArray;)V
.end method
