.class Lio/noties/markwon/editor/MarkwonEditorImpl$1;
.super Ljava/lang/Object;
.source "MarkwonEditorImpl.java"

# interfaces
.implements Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/editor/MarkwonEditorImpl;->preRender(Landroid/text/Editable;Lio/noties/markwon/editor/MarkwonEditor$PreRenderResultListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/noties/markwon/editor/MarkwonEditorImpl;

.field final synthetic val$builder:Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditorImpl;Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$1;->this$0:Lio/noties/markwon/editor/MarkwonEditorImpl;

    iput-object p2, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$1;->val$builder:Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatchTo(Landroid/text/Editable;)V
    .locals 5

    .line 168
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$1;->val$builder:Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;

    iget-object v0, v0, Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;->applied:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;

    .line 169
    iget-object v2, v1, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;->what:Ljava/lang/Object;

    iget v3, v1, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;->start:I

    iget v4, v1, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;->end:I

    iget v1, v1, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;->flags:I

    invoke-interface {p1, v2, v3, v4, v1}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_0

    .line 171
    :cond_0
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$1;->val$builder:Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;

    iget-object v0, v0, Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;->removed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 172
    invoke-interface {p1, v1}, Landroid/text/Editable;->removeSpan(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public resultEditable()Landroid/text/Editable;
    .locals 1

    .line 163
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$1;->val$builder:Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;

    return-object v0
.end method
