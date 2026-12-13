.class Lio/noties/markwon/editor/handler/EmphasisEditHandler$1;
.super Ljava/lang/Object;
.source "EmphasisEditHandler.java"

# interfaces
.implements Lio/noties/markwon/editor/PersistedSpans$SpanFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/editor/handler/EmphasisEditHandler;->configurePersistedSpans(Lio/noties/markwon/editor/PersistedSpans$Builder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/noties/markwon/editor/PersistedSpans$SpanFactory<",
        "Lio/noties/markwon/core/spans/EmphasisSpan;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/noties/markwon/editor/handler/EmphasisEditHandler;


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/handler/EmphasisEditHandler;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lio/noties/markwon/editor/handler/EmphasisEditHandler$1;->this$0:Lio/noties/markwon/editor/handler/EmphasisEditHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lio/noties/markwon/core/spans/EmphasisSpan;
    .locals 1

    .line 24
    new-instance v0, Lio/noties/markwon/core/spans/EmphasisSpan;

    invoke-direct {v0}, Lio/noties/markwon/core/spans/EmphasisSpan;-><init>()V

    return-object v0
.end method

.method public bridge synthetic create()Ljava/lang/Object;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lio/noties/markwon/editor/handler/EmphasisEditHandler$1;->create()Lio/noties/markwon/core/spans/EmphasisSpan;

    move-result-object v0

    return-object v0
.end method
