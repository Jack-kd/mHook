.class Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;
.super Lio/noties/markwon/editor/MarkwonEditorTextWatcher;
.source "MarkwonEditorTextWatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/MarkwonEditorTextWatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "WithProcess"
.end annotation


# instance fields
.field private final editor:Lio/noties/markwon/editor/MarkwonEditor;

.field private selfChange:Z


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditor;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher;-><init>()V

    .line 61
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;->editor:Lio/noties/markwon/editor/MarkwonEditor;

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 67
    iget-boolean v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;->selfChange:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 71
    iput-boolean v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;->selfChange:Z

    const/4 v0, 0x0

    .line 73
    :try_start_0
    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;->editor:Lio/noties/markwon/editor/MarkwonEditor;

    invoke-virtual {v1, p1}, Lio/noties/markwon/editor/MarkwonEditor;->process(Landroid/text/Editable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    iput-boolean v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;->selfChange:Z

    return-void

    :catchall_0
    move-exception p1

    iput-boolean v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;->selfChange:Z

    .line 76
    throw p1
.end method
