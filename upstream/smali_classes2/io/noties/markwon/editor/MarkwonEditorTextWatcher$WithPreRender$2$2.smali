.class Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$2;
.super Ljava/lang/Object;
.source "MarkwonEditorTextWatcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;Ljava/lang/Throwable;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$2;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iput-object p2, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 168
    new-instance v0, Ljava/lang/RuntimeException;

    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
