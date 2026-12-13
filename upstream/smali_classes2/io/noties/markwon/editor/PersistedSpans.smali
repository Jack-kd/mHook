.class public abstract Lio/noties/markwon/editor/PersistedSpans;
.super Ljava/lang/Object;
.source "PersistedSpans.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/editor/PersistedSpans$Impl;,
        Lio/noties/markwon/editor/PersistedSpans$Provider;,
        Lio/noties/markwon/editor/PersistedSpans$Builder;,
        Lio/noties/markwon/editor/PersistedSpans$SpanFactory;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static provider()Lio/noties/markwon/editor/PersistedSpans$Provider;
    .locals 1

    .line 46
    new-instance v0, Lio/noties/markwon/editor/PersistedSpans$Provider;

    invoke-direct {v0}, Lio/noties/markwon/editor/PersistedSpans$Provider;-><init>()V

    return-object v0
.end method


# virtual methods
.method public abstract get(Ljava/lang/Class;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation
.end method

.method abstract removeUnused()V
.end method
