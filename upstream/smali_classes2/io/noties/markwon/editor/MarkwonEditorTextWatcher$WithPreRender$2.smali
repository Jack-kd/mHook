.class Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;
.super Ljava/lang/Object;
.source "MarkwonEditorTextWatcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->afterTextChanged(Landroid/text/Editable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

.field final synthetic val$builder:Landroid/text/SpannableStringBuilder;

.field final synthetic val$key:I


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;Landroid/text/SpannableStringBuilder;I)V
    .locals 0

    .line 133
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    iput-object p2, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->val$builder:Landroid/text/SpannableStringBuilder;

    iput p3, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->val$key:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 137
    :try_start_0
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-static {v0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$300(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)Lio/noties/markwon/editor/MarkwonEditor;

    move-result-object v0

    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->val$builder:Landroid/text/SpannableStringBuilder;

    new-instance v2, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;

    invoke-direct {v2, p0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$1;-><init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;)V

    invoke-virtual {v0, v1, v2}, Lio/noties/markwon/editor/MarkwonEditor;->preRender(Landroid/text/Editable;Lio/noties/markwon/editor/MarkwonEditor$PreRenderResultListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 162
    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-static {v1}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$000(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)Landroid/widget/EditText;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 165
    new-instance v2, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$2;

    invoke-direct {v2, p0, v0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2$2;-><init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
