.class Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;
.super Lio/noties/markwon/editor/MarkwonEditorTextWatcher;
.source "MarkwonEditorTextWatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/MarkwonEditorTextWatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "WithPreRender"
.end annotation


# instance fields
.field private editText:Landroid/widget/EditText;

.field private final editor:Lio/noties/markwon/editor/MarkwonEditor;

.field private final executorService:Ljava/util/concurrent/ExecutorService;

.field private future:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private generator:I

.field private selfChange:Z


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditor;Ljava/util/concurrent/ExecutorService;Landroid/widget/EditText;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher;-><init>()V

    .line 100
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->editor:Lio/noties/markwon/editor/MarkwonEditor;

    .line 101
    iput-object p2, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 102
    iput-object p3, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->editText:Landroid/widget/EditText;

    .line 103
    new-instance p1, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$1;

    invoke-direct {p1, p0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$1;-><init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)V

    invoke-virtual {p3, p1}, Landroid/widget/EditText;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method static synthetic access$000(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)Landroid/widget/EditText;
    .locals 0

    .line 80
    iget-object p0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->editText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$002(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;Landroid/widget/EditText;)Landroid/widget/EditText;
    .locals 0

    .line 80
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->editText:Landroid/widget/EditText;

    return-object p1
.end method

.method static synthetic access$100(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)I
    .locals 0

    .line 80
    iget p0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->generator:I

    return p0
.end method

.method static synthetic access$202(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;Z)Z
    .locals 0

    .line 80
    iput-boolean p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->selfChange:Z

    return p1
.end method

.method static synthetic access$300(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;)Lio/noties/markwon/editor/MarkwonEditor;
    .locals 0

    .line 80
    iget-object p0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->editor:Lio/noties/markwon/editor/MarkwonEditor;

    return-object p0
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    .line 119
    iget-boolean v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->selfChange:Z

    if-eqz v0, :cond_0

    return-void

    .line 124
    :cond_0
    iget v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->generator:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->generator:I

    .line 126
    iget-object v2, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->future:Ljava/util/concurrent/Future;

    if-eqz v2, :cond_1

    .line 127
    invoke-interface {v2, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 131
    :cond_1
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 133
    iget-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;

    invoke-direct {v2, p0, v1, v0}, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender$2;-><init>(Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;Landroid/text/SpannableStringBuilder;I)V

    invoke-interface {p1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorTextWatcher$WithPreRender;->future:Ljava/util/concurrent/Future;

    return-void
.end method
