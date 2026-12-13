.class Lio/noties/markwon/editor/PersistedSpans$Provider;
.super Ljava/lang/Object;
.source "PersistedSpans.java"

# interfaces
.implements Lio/noties/markwon/editor/PersistedSpans$Builder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/PersistedSpans;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Provider"
.end annotation


# instance fields
.field private final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lio/noties/markwon/editor/PersistedSpans$SpanFactory;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lio/noties/markwon/editor/PersistedSpans$Provider;->map:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public persistSpan(Ljava/lang/Class;Lio/noties/markwon/editor/PersistedSpans$SpanFactory;)Lio/noties/markwon/editor/PersistedSpans$Builder;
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
            "Lio/noties/markwon/editor/PersistedSpans$Builder;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lio/noties/markwon/editor/PersistedSpans$Provider;->map:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 57
    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 59
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 57
    const-string v0, "Re-declaration of persisted span for \'%s\'"

    invoke-static {p2, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "MD-EDITOR"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object p0
.end method

.method provide(Landroid/text/Spannable;)Lio/noties/markwon/editor/PersistedSpans;
    .locals 2

    .line 66
    new-instance v0, Lio/noties/markwon/editor/PersistedSpans$Impl;

    iget-object v1, p0, Lio/noties/markwon/editor/PersistedSpans$Provider;->map:Ljava/util/Map;

    invoke-direct {v0, p1, v1}, Lio/noties/markwon/editor/PersistedSpans$Impl;-><init>(Landroid/text/Spannable;Ljava/util/Map;)V

    return-object v0
.end method
