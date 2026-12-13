.class public Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;
.super Lio/noties/markwon/editor/AbstractEditHandler;
.source "StrongEmphasisEditHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/noties/markwon/editor/AbstractEditHandler<",
        "Lio/noties/markwon/core/spans/StrongEmphasisSpan;",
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

.method public static create()Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;
    .locals 1

    .line 20
    new-instance v0, Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;

    invoke-direct {v0}, Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;-><init>()V

    return-object v0
.end method


# virtual methods
.method public configurePersistedSpans(Lio/noties/markwon/editor/PersistedSpans$Builder;)V
    .locals 2

    .line 25
    const-class v0, Lio/noties/markwon/core/spans/StrongEmphasisSpan;

    new-instance v1, Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler$1;

    invoke-direct {v1, p0}, Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler$1;-><init>(Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;)V

    invoke-interface {p1, v0, v1}, Lio/noties/markwon/editor/PersistedSpans$Builder;->persistSpan(Ljava/lang/Class;Lio/noties/markwon/editor/PersistedSpans$SpanFactory;)Lio/noties/markwon/editor/PersistedSpans$Builder;

    return-void
.end method

.method public handleMarkdownSpan(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Lio/noties/markwon/core/spans/StrongEmphasisSpan;II)V
    .locals 0

    .line 45
    const-string p4, "**"

    const-string p6, "__"

    .line 46
    invoke-static {p3, p5, p4, p6}, Lio/noties/markwon/editor/MarkwonEditorUtils;->findDelimited(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lio/noties/markwon/editor/MarkwonEditorUtils$Match;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 48
    const-class p4, Lio/noties/markwon/core/spans/StrongEmphasisSpan;

    .line 49
    invoke-virtual {p1, p4}, Lio/noties/markwon/editor/PersistedSpans;->get(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 50
    invoke-interface {p3}, Lio/noties/markwon/editor/MarkwonEditorUtils$Match;->start()I

    move-result p4

    .line 51
    invoke-interface {p3}, Lio/noties/markwon/editor/MarkwonEditorUtils$Match;->end()I

    move-result p3

    const/16 p5, 0x21

    .line 48
    invoke-interface {p2, p1, p4, p3, p5}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    :cond_0
    return-void
.end method

.method public bridge synthetic handleMarkdownSpan(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Ljava/lang/Object;II)V
    .locals 0

    .line 16
    check-cast p4, Lio/noties/markwon/core/spans/StrongEmphasisSpan;

    invoke-virtual/range {p0 .. p6}, Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;->handleMarkdownSpan(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Lio/noties/markwon/core/spans/StrongEmphasisSpan;II)V

    return-void
.end method

.method public markdownSpanType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lio/noties/markwon/core/spans/StrongEmphasisSpan;",
            ">;"
        }
    .end annotation

    .line 60
    const-class v0, Lio/noties/markwon/core/spans/StrongEmphasisSpan;

    return-object v0
.end method
