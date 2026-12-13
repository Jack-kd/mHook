.class public Lio/noties/markwon/editor/MarkwonEditor$Builder;
.super Ljava/lang/Object;
.source "MarkwonEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/MarkwonEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final editHandlers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lio/noties/markwon/editor/EditHandler;",
            ">;"
        }
    .end annotation
.end field

.field private final markwon:Lio/noties/markwon/Markwon;

.field private final persistedSpansProvider:Lio/noties/markwon/editor/PersistedSpans$Provider;

.field private punctuationSpanType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/noties/markwon/Markwon;)V
    .locals 2

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    invoke-static {}, Lio/noties/markwon/editor/PersistedSpans;->provider()Lio/noties/markwon/editor/PersistedSpans$Provider;

    move-result-object v0

    iput-object v0, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->persistedSpansProvider:Lio/noties/markwon/editor/PersistedSpans$Provider;

    .line 96
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->editHandlers:Ljava/util/Map;

    .line 101
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->markwon:Lio/noties/markwon/Markwon;

    return-void
.end method


# virtual methods
.method public build()Lio/noties/markwon/editor/MarkwonEditor;
    .locals 5

    .line 127
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->punctuationSpanType:Ljava/lang/Class;

    if-nez v0, :cond_0

    .line 129
    const-class v0, Lio/noties/markwon/editor/PunctuationSpan;

    new-instance v1, Lio/noties/markwon/editor/MarkwonEditor$Builder$1;

    invoke-direct {v1, p0}, Lio/noties/markwon/editor/MarkwonEditor$Builder$1;-><init>(Lio/noties/markwon/editor/MarkwonEditor$Builder;)V

    invoke-virtual {p0, v0, v1}, Lio/noties/markwon/editor/MarkwonEditor$Builder;->punctuationSpan(Ljava/lang/Class;Lio/noties/markwon/editor/PersistedSpans$SpanFactory;)Lio/noties/markwon/editor/MarkwonEditor$Builder;

    .line 136
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->punctuationSpanType:Ljava/lang/Class;

    .line 139
    :cond_0
    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->editHandlers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/EditHandler;

    .line 140
    iget-object v3, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->markwon:Lio/noties/markwon/Markwon;

    invoke-interface {v2, v3}, Lio/noties/markwon/editor/EditHandler;->init(Lio/noties/markwon/Markwon;)V

    .line 141
    iget-object v3, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->persistedSpansProvider:Lio/noties/markwon/editor/PersistedSpans$Provider;

    invoke-interface {v2, v3}, Lio/noties/markwon/editor/EditHandler;->configurePersistedSpans(Lio/noties/markwon/editor/PersistedSpans$Builder;)V

    goto :goto_0

    .line 144
    :cond_1
    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->editHandlers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    .line 146
    :cond_2
    new-instance v1, Lio/noties/markwon/editor/MarkwonEditor$SpansHandlerImpl;

    iget-object v2, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->editHandlers:Ljava/util/Map;

    invoke-direct {v1, v2}, Lio/noties/markwon/editor/MarkwonEditor$SpansHandlerImpl;-><init>(Ljava/util/Map;)V

    .line 148
    :goto_1
    new-instance v2, Lio/noties/markwon/editor/MarkwonEditorImpl;

    iget-object v3, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->markwon:Lio/noties/markwon/Markwon;

    iget-object v4, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->persistedSpansProvider:Lio/noties/markwon/editor/PersistedSpans$Provider;

    invoke-direct {v2, v3, v4, v0, v1}, Lio/noties/markwon/editor/MarkwonEditorImpl;-><init>(Lio/noties/markwon/Markwon;Lio/noties/markwon/editor/PersistedSpans$Provider;Ljava/lang/Class;Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;)V

    return-object v2
.end method

.method public punctuationSpan(Ljava/lang/Class;Lio/noties/markwon/editor/PersistedSpans$SpanFactory;)Lio/noties/markwon/editor/MarkwonEditor$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lio/noties/markwon/editor/PersistedSpans$SpanFactory<",
            "TT;>;)",
            "Lio/noties/markwon/editor/MarkwonEditor$Builder;"
        }
    .end annotation

    .line 119
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->punctuationSpanType:Ljava/lang/Class;

    .line 120
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->persistedSpansProvider:Lio/noties/markwon/editor/PersistedSpans$Provider;

    invoke-virtual {v0, p1, p2}, Lio/noties/markwon/editor/PersistedSpans$Provider;->persistSpan(Ljava/lang/Class;Lio/noties/markwon/editor/PersistedSpans$SpanFactory;)Lio/noties/markwon/editor/PersistedSpans$Builder;

    return-object p0
.end method

.method public useEditHandler(Lio/noties/markwon/editor/EditHandler;)Lio/noties/markwon/editor/MarkwonEditor$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/noties/markwon/editor/EditHandler<",
            "TT;>;)",
            "Lio/noties/markwon/editor/MarkwonEditor$Builder;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder;->editHandlers:Ljava/util/Map;

    invoke-interface {p1}, Lio/noties/markwon/editor/EditHandler;->markdownSpanType()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method
