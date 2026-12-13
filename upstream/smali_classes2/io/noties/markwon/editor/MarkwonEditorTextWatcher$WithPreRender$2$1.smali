.class Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;
.super Ljava/lang/Object;
.source "MarkwonEditorTextWatcher.java"

# interfaces
.implements Lio/noties/markwon/editor/MarkwonEditor$PreRenderResultListener;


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


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreRenderResult(Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;)V
    .locals 2

    .line 140
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;->this$1:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    iget-object v0, v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-static {v0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$000(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 142
    new-instance v1, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;

    invoke-direct {v1, p0, p1}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1$1;-><init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
