.class Lio/noties/markwon/editor/MarkwonEditorImpl$Span;
.super Ljava/lang/Object;
.source "MarkwonEditorImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/MarkwonEditorImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Span"
.end annotation


# instance fields
.field final end:I

.field final flags:I

.field final start:I

.field final what:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;III)V
    .locals 0

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;->what:Ljava/lang/Object;

    .line 186
    iput p2, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;->start:I

    .line 187
    iput p3, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;->end:I

    .line 188
    iput p4, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;->flags:I

    return-void
.end method
