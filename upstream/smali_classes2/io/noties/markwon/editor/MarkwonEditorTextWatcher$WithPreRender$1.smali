.class Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$1;
.super Ljava/lang/Object;
.source "MarkwonEditorTextWatcher.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;-><init>(Lio/noties/markwon/editor/MarkwonEditor;Ljava/util/concurrent/ExecutorService;Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$1;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 111
    iget-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$1;->this$0:Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->access$002(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;Landroid/widget/EditText;)Landroid/widget/EditText;

    return-void
.end method
