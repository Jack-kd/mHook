.class public interface abstract Lio/noties/markwon/editor/EditHandler;
.super Ljava/lang/Object;
.source "EditHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract configurePersistedSpans(Lio/noties/markwon/editor/PersistedSpans$Builder;)V
.end method

.method public abstract handleMarkdownSpan(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Ljava/lang/Object;II)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/noties/markwon/editor/PersistedSpans;",
            "Landroid/text/Editable;",
            "Ljava/lang/String;",
            "TT;II)V"
        }
    .end annotation
.end method

.method public abstract init(Lio/noties/markwon/Markwon;)V
.end method

.method public abstract markdownSpanType()Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end method
