.class public interface abstract Lcn/mhook/sodump/SoDumpHook$Listener;
.super Ljava/lang/Object;
.source "SoDumpHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/SoDumpHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract isCancelled()Z
.end method

.method public abstract onLog(Ljava/lang/String;)V
.end method

.method public abstract onProgress(II)V
.end method
