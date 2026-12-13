.class public interface abstract Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;
.super Ljava/lang/Object;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnImageEventListener"
.end annotation


# virtual methods
.method public abstract onImageLoadError(Ljava/lang/Exception;)V
.end method

.method public abstract onImageLoaded()V
.end method

.method public abstract onPreviewLoadError(Ljava/lang/Exception;)V
.end method

.method public abstract onPreviewReleased()V
.end method

.method public abstract onReady()V
.end method

.method public abstract onTileLoadError(Ljava/lang/Exception;)V
.end method
