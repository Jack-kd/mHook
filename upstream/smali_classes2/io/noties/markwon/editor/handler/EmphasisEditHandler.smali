.class public Lio/noties/markwon/editor/handler/EmphasisEditHandler;
.super Lio/noties/markwon/editor/AbstractEditHandler;
.source "EmphasisEditHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/noties/markwon/editor/AbstractEditHandler<",
        "Lio/noties/markwon/core/spans/EmphasisSpan;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lio/noties/markwon/editor/AbstractEditHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public configurePersistedSpans(Lio/noties/markwon/editor/PersistedSpans$Builder;)V
    .locals 2

    .line 20
    const-class v0, Lio/noties/markwon/core/spans/EmphasisSpan;

    new-instance v1, Lio/noties/markwon/editor/handler/EmphasisEditHandler$1;

    invoke-direct {v1, p0}, Lio/noties/markwon/editor/handler/EmphasisEditHandler$1;-><init>(Lio/noties/markwon/editor/handler/EmphasisEditHandler;)V

    invoke-interface {p1, v0, v1}, Lio/noties/markwon/editor/PersistedSpans$Builder;->persistSpan(Ljava/lang/Class;Lio/noties/markwon/editor/PersistedSpans$SpanFactory;)Lio/noties/markwon/editor/PersistedSpans$Builder;

    return-void
.end method

.method public handleMarkdownSpan(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Lio/noties/markwon/core/spans/EmphasisSpan;II)V
    .locals 0

    .line 37
    const-string p4, "*"

    const-string p6, "_"

    .line 38
    invoke-static {p3, p5, p4, p6}, Lio/noties/markwon/editor/MarkwonEditorUtils;->findDelimited(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lio/noties/markwon/editor/MarkwonEditorUtils$Match;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 40
    const-class p4, Lio/noties/markwon/core/spans/EmphasisSpan;

    .line 41
    invoke-virtual {p1, p4}, Lio/noties/markwon/editor/PersistedSpans;->get(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 42
    invoke-interface {p3}, Lio/noties/markwon/editor/MarkwonEditorUtils$Match;->start()I

    move-result p4

    .line 43
    invoke-interface {p3}, Lio/noties/markwon/editor/MarkwonEditorUtils$Match;->end()I

    move-result p3

    const/16 p5, 0x21

    .line 40
    invoke-interface {p2, p1, p4, p3, p5}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    :cond_0
    return-void
.end method

.method public bridge synthetic handleMarkdownSpan(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Ljava/lang/Object;II)V
    .locals 0

    .line 16
    check-cast p4, Lio/noties/markwon/core/spans/EmphasisSpan;

    invoke-virtual/range {p0 .. p6}, Lio/noties/markwon/editor/handler/EmphasisEditHandler;->handleMarkdownSpan(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Lio/noties/markwon/core/spans/EmphasisSpan;II)V

    return-void
.end method

.method public markdownSpanType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lio/noties/markwon/core/spans/EmphasisSpan;",
            ">;"
        }
    .end annotation

    .line 52
    const-class v0, Lio/noties/markwon/core/spans/EmphasisSpan;

    return-object v0
.end method
