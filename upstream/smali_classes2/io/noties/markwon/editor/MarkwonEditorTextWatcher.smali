.class public abstract Lio/noties/markwon/editor/MarkwonEditorTextWatcher;
.super Ljava/lang/Object;
.source "MarkwonEditorTextWatcher.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;,
        Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static withPreRender(Lio/noties/markwon/editor/MarkwonEditor;Ljava/util/concurrent/ExecutorService;Landroid/widget/EditText;)Lio/noties/markwon/editor/MarkwonEditorTextWatcher;
    .locals 1

    .line 37
    new-instance v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-direct {v0, p0, p1, p2}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;-><init>(Lio/noties/markwon/editor/MarkwonEditor;Ljava/util/concurrent/ExecutorService;Landroid/widget/EditText;)V

    return-object v0
.end method

.method public static withProcess(Lio/noties/markwon/editor/MarkwonEditor;)Lio/noties/markwon/editor/MarkwonEditorTextWatcher;
    .locals 1

    .line 29
    new-instance v0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;

    invoke-direct {v0, p0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithProcess;-><init>(Lio/noties/markwon/editor/MarkwonEditor;)V

    return-object v0
.end method


# virtual methods
.method public abstract afterTextChanged(Landroid/text/Editable;)V
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
