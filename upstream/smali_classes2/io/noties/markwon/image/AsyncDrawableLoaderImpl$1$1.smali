.class Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;
.super Ljava/lang/Object;
.source "AsyncDrawableLoaderImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;

.field final synthetic val$out:Landroid/graphics/drawable/Drawable;


# direct methods
.method constructor <init>(Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;->this$1:Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;

    iput-object p2, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;->val$out:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 168
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;->this$1:Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;

    iget-object v0, v0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    invoke-static {v0}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->access$400(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;->this$1:Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;

    iget-object v1, v1, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->val$asyncDrawable:Lio/noties/markwon/image/AsyncDrawable;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;->val$out:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;->this$1:Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;

    iget-object v0, v0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->val$asyncDrawable:Lio/noties/markwon/image/AsyncDrawable;

    .line 171
    invoke-virtual {v0}, Lio/noties/markwon/image/AsyncDrawable;->isAttached()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;->this$1:Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;

    iget-object v0, v0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->val$asyncDrawable:Lio/noties/markwon/image/AsyncDrawable;

    iget-object v1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;->val$out:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lio/noties/markwon/image/AsyncDrawable;->setResult(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method
