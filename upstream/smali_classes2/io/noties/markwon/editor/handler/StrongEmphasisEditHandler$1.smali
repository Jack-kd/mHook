.class Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler$1;
.super Ljava/lang/Object;
.source "StrongEmphasisEditHandler.java"

# interfaces
.implements Lio/noties/markwon/editor/PersistedSpans$SpanFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;->configurePersistedSpans(Lio/noties/markwon/editor/PersistedSpans$Builder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/noties/markwon/editor/PersistedSpans$SpanFactory<",
        "Lio/noties/markwon/core/spans/StrongEmphasisSpan;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler$1;->this$0:Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lio/noties/markwon/core/spans/StrongEmphasisSpan;
    .locals 1

    .line 29
    new-instance v0, Lio/noties/markwon/core/spans/StrongEmphasisSpan;

    invoke-direct {v0}, Lio/noties/markwon/core/spans/StrongEmphasisSpan;-><init>()V

    return-object v0
.end method

.method public bridge synthetic create()Ljava/lang/Object;
    .locals 1

    .line 25
    invoke-virtual {p0}, Lio/noties/markwon/editor/handler/StrongEmphasisEditHandler$1;->create()Lio/noties/markwon/core/spans/StrongEmphasisSpan;

    move-result-object v0

    return-object v0
.end method
