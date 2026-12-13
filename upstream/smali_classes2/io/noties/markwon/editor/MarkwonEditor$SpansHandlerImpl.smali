.class Lio/noties/markwon/editor/MarkwonEditor$SpansHandlerImpl;
.super Ljava/lang/Object;
.source "MarkwonEditor.java"

# interfaces
.implements Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/MarkwonEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SpansHandlerImpl"
.end annotation


# instance fields
.field private final spanHandlers:Ljava/util/Map;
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


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lio/noties/markwon/editor/EditHandler;",
            ">;)V"
        }
    .end annotation

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditor$SpansHandlerImpl;->spanHandlers:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public handle(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Ljava/lang/Object;II)V
    .locals 8

    .line 182
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditor$SpansHandlerImpl;->spanHandlers:Ljava/util/Map;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lio/noties/markwon/editor/EditHandler;

    if-eqz v1, :cond_0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    .line 185
    invoke-interface/range {v1 .. v7}, Lio/noties/markwon/editor/EditHandler;->handleMarkdownSpan(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Ljava/lang/Object;II)V

    :cond_0
    return-void
.end method
