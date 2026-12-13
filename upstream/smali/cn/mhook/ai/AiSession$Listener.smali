.class public interface abstract Lcn/mhook/ai/AiSession$Listener;
.super Ljava/lang/Object;
.source "AiSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/ai/AiSession;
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

.method public abstract onToolEvent(Ljava/lang/String;)V
.end method
