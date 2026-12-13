.class public abstract Lio/noties/markwon/editor/MarkwonEditor;
.super Ljava/lang/Object;
.source "MarkwonEditor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/editor/MarkwonEditor$SpansHandlerImpl;,
        Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;,
        Lio/noties/markwon/editor/MarkwonEditor$Builder;,
        Lio/noties/markwon/editor/MarkwonEditor$PreRenderResultListener;,
        Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder(Lio/noties/markwon/Markwon;)Lio/noties/markwon/editor/MarkwonEditor$Builder;
    .locals 1

    .line 65
    new-instance v0, Lio/noties/markwon/editor/MarkwonEditor$Builder;

    invoke-direct {v0, p0}, Lio/noties/markwon/editor/MarkwonEditor$Builder;-><init>(Lio/noties/markwon/Markwon;)V

    return-object v0
.end method

.method public static create(Lio/noties/markwon/Markwon;)Lio/noties/markwon/editor/MarkwonEditor;
    .locals 0

    .line 56
    invoke-static {p0}, Lio/noties/markwon/editor/MarkwonEditor;->builder(Lio/noties/markwon/Markwon;)Lio/noties/markwon/editor/MarkwonEditor$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lio/noties/markwon/editor/MarkwonEditor$Builder;->build()Lio/noties/markwon/editor/MarkwonEditor;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract preRender(Landroid/text/Editable;Lio/noties/markwon/editor/MarkwonEditor$PreRenderResultListener;)V
.end method

.method public abstract process(Landroid/text/Editable;)V
.end method
