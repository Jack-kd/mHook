.class Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;
.super Ljava/lang/Object;
.source "MarkwonEditorTextWatcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->onPreRenderResult(Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

.field final synthetic val$result:Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    iput-object p2, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->val$result:Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 145
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    iget-object v0, v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iget v0, v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->val$key:I

    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    iget-object v1, v1, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iget-object v1, v1, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-static {v1}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$100(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 146
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    iget-object v0, v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iget-object v0, v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-static {v0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$000(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 148
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    iget-object v0, v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iget-object v0, v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$202(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;Z)Z

    const/4 v0, 0x0

    .line 150
    :try_start_0
    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->val$result:Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;

    iget-object v2, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    iget-object v2, v2, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iget-object v2, v2, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-static {v2}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$000(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;->dispatchTo(Landroid/text/Editable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    iget-object v1, v1, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iget-object v1, v1, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-static {v1, v0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$202(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;Z)Z

    return-void

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;->this$2:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    iget-object v2, v2, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iget-object v2, v2, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-static {v2, v0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$202(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;Z)Z

    .line 153
    throw v1

    :cond_0
    return-void
.end method
