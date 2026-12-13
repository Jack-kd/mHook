.class Lio/noties/markwon/editor/MarkwonEditor$Builder$1;
.super Ljava/lang/Object;
.source "MarkwonEditor.java"

# interfaces
.implements Lio/noties/markwon/editor/PersistedSpans$SpanFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/editor/MarkwonEditor$Builder;->build()Lio/noties/markwon/editor/MarkwonEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/noties/markwon/editor/PersistedSpans$SpanFactory<",
        "Lio/noties/markwon/editor/PunctuationSpan;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/noties/markwon/editor/MarkwonEditor$Builder;


# direct methods
.method constructor <init>(Lio/noties/markwon/editor/MarkwonEditor$Builder;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditor$Builder$1;->this$0:Lio/noties/markwon/editor/MarkwonEditor$Builder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lio/noties/markwon/editor/PunctuationSpan;
    .locals 1

    .line 133
    new-instance v0, Lio/noties/markwon/editor/PunctuationSpan;

    invoke-direct {v0}, Lio/noties/markwon/editor/PunctuationSpan;-><init>()V

    return-object v0
.end method

.method public bridge synthetic create()Ljava/lang/Object;
    .locals 1

    .line 129
    invoke-virtual {p0}, Lio/noties/markwon/editor/MarkwonEditor$Builder$1;->create()Lio/noties/markwon/editor/PunctuationSpan;

    move-result-object v0

    return-object v0
.end method
