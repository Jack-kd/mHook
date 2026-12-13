.class Lio/noties/markwon/editor/MarkwonEditorImpl;
.super Lio/noties/markwon/editor/MarkwonEditor;
.source "MarkwonEditorImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;,
        Lio/noties/markwon/editor/MarkwonEditorImpl$Span;
    }
.end annotation


# instance fields
.field private final markwon:Lio/noties/markwon/Markwon;

.field private final persistedSpansProvider:Lio/noties/markwon/editor/PersistedSpans$Provider;

.field private final punctuationSpanType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final spansHandler:Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;


# direct methods
.method constructor <init>(Lio/noties/markwon/Markwon;Lio/noties/markwon/editor/PersistedSpans$Provider;Ljava/lang/Class;Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/noties/markwon/Markwon;",
            "Lio/noties/markwon/editor/PersistedSpans$Provider;",
            "Ljava/lang/Class<",
            "*>;",
            "Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Lio/noties/markwon/editor/MarkwonEditor;-><init>()V

    .line 31
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorImpl;->markwon:Lio/noties/markwon/Markwon;

    .line 32
    iput-object p2, p0, Lio/noties/markwon/editor/MarkwonEditorImpl;->persistedSpansProvider:Lio/noties/markwon/editor/PersistedSpans$Provider;

    .line 33
    iput-object p3, p0, Lio/noties/markwon/editor/MarkwonEditorImpl;->punctuationSpanType:Ljava/lang/Class;

    .line 34
    iput-object p4, p0, Lio/noties/markwon/editor/MarkwonEditorImpl;->spansHandler:Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;

    return-void
.end method


# virtual methods
.method public preRender(Landroid/text/Editable;Lio/noties/markwon/editor/MarkwonEditor$PreRenderResultListener;)V
    .locals 1

    .line 156
    new-instance v0, Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;

    invoke-direct {v0, p1}, Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 157
    invoke-virtual {p0, v0}, Lio/noties/markwon/editor/MarkwonEditorImpl;->process(Landroid/text/Editable;)V

    .line 158
    new-instance p1, Lio/noties/markwon/editor/MarkwonEditorImpl$1;

    invoke-direct {p1, p0, v0}, Lio/noties/markwon/editor/MarkwonEditorImpl$1;-><init>(Lio/noties/markwon/editor/MarkwonEditorImpl;Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;)V

    invoke-interface {p2, p1}, Lio/noties/markwon/editor/MarkwonEditor$PreRenderResultListener;->onPreRenderResult(Lio/noties/markwon/editor/MarkwonEditor$PreRenderResult;)V

    return-void
.end method

.method public process(Landroid/text/Editable;)V
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    .line 40
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 45
    iget-object v0, v1, Lio/noties/markwon/editor/MarkwonEditorImpl;->markwon:Lio/noties/markwon/Markwon;

    invoke-virtual {v0, v5}, Lio/noties/markwon/Markwon;->toMarkdown(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    check-cast v0, Landroid/text/Spannable;

    .line 47
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 49
    iget-object v3, v1, Lio/noties/markwon/editor/MarkwonEditorImpl;->spansHandler:Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;

    const/4 v9, 0x1

    if-eqz v3, :cond_0

    move v11, v9

    goto :goto_0

    :cond_0
    const/4 v11, 0x0

    .line 52
    :goto_0
    iget-object v6, v1, Lio/noties/markwon/editor/MarkwonEditorImpl;->persistedSpansProvider:Lio/noties/markwon/editor/PersistedSpans$Provider;

    invoke-virtual {v6, v4}, Lio/noties/markwon/editor/PersistedSpans$Provider;->provide(Landroid/text/Spannable;)Lio/noties/markwon/editor/PersistedSpans;

    move-result-object v6

    .line 55
    :try_start_0
    invoke-static {v5, v2}, Lio/noties/markwon/editor/diff_match_patch;->diff_main(Ljava/lang/String;Ljava/lang/String;)Ljava/util/LinkedList;

    move-result-object v2

    .line 60
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 62
    sget-object v7, Lio/noties/markwon/editor/MarkwonEditorImpl$2;->$SwitchMap$io$noties$markwon$editor$diff_match_patch$Operation:[I

    iget-object v8, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-virtual {v8}, Lio/noties/markwon/editor/diff_match_patch$Operation;->ordinal()I

    move-result v8

    aget v7, v7, v8

    if-eq v7, v9, :cond_6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_5

    const/4 v8, 0x3

    if-ne v7, v8, :cond_4

    .line 110
    iget-object v2, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int v15, v13, v2

    add-int/2addr v2, v14

    if-eqz v11, :cond_3

    .line 120
    const-class v7, Ljava/lang/Object;

    invoke-interface {v0, v14, v2, v7}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v7

    .line 121
    array-length v8, v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v8, :cond_3

    move-object/from16 v16, v3

    move-object v3, v6

    :try_start_1
    aget-object v6, v7, v9

    .line 122
    invoke-interface {v0, v6}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-lt v10, v14, :cond_2

    move-object/from16 v17, v3

    .line 124
    :try_start_2
    invoke-interface {v0, v6}, Landroid/text/Spannable;->getSpanEnd(Ljava/lang/Object;)I

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-gt v3, v2, :cond_1

    sub-int v18, v10, v14

    add-int v18, v13, v18

    sub-int/2addr v3, v10

    move v10, v8

    move v8, v3

    move-object/from16 v3, v17

    move/from16 v17, v10

    move v10, v2

    move-object/from16 v2, v16

    move-object/from16 v16, v7

    move/from16 v7, v18

    .line 127
    :try_start_3
    invoke-interface/range {v2 .. v8}, Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;->handle(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Ljava/lang/Object;II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v19, v3

    move-object v3, v2

    move-object v2, v6

    move-object/from16 v6, v19

    .line 137
    :try_start_4
    invoke-interface {v0, v2}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    move v10, v2

    move-object/from16 v3, v16

    move-object/from16 v6, v17

    move-object/from16 v16, v7

    move/from16 v17, v8

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object/from16 v6, v17

    goto/16 :goto_7

    :cond_2
    move v10, v2

    move-object v6, v3

    move/from16 v17, v8

    move-object/from16 v3, v16

    move-object/from16 v16, v7

    :goto_3
    add-int/lit8 v9, v9, 0x1

    move v2, v10

    move-object/from16 v7, v16

    move/from16 v8, v17

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v6, v3

    goto/16 :goto_8

    :cond_3
    move v10, v2

    move-object v2, v3

    move-object v3, v6

    move v14, v10

    move v13, v15

    goto/16 :goto_6

    .line 145
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 106
    :cond_5
    iget-object v2, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v14, v2

    move-object v2, v3

    move-object v3, v6

    goto/16 :goto_6

    .line 67
    :cond_6
    iget-object v2, v2, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int v9, v13, v2

    .line 69
    iget-object v2, v1, Lio/noties/markwon/editor/MarkwonEditorImpl;->punctuationSpanType:Ljava/lang/Class;

    .line 70
    invoke-virtual {v6, v2}, Lio/noties/markwon/editor/PersistedSpans;->get(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    const/16 v7, 0x21

    .line 69
    invoke-interface {v4, v2, v13, v9, v7}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    if-eqz v11, :cond_8

    add-int/lit8 v2, v14, 0x1

    .line 81
    const-class v7, Ljava/lang/Object;

    invoke-interface {v0, v14, v2, v7}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v10

    .line 82
    array-length v15, v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v15, :cond_8

    move-object/from16 v17, v6

    :try_start_5
    aget-object v6, v10, v2

    .line 83
    invoke-interface {v0, v6}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result v7

    if-ne v14, v7, :cond_7

    .line 91
    invoke-interface {v0, v6}, Landroid/text/Spannable;->getSpanEnd(Ljava/lang/Object;)I

    move-result v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    sub-int v8, v7, v14

    move v7, v13

    move v13, v2

    move-object v2, v3

    move-object/from16 v3, v17

    .line 85
    :try_start_6
    invoke-interface/range {v2 .. v8}, Lio/noties/markwon/editor/MarkwonEditor$SpansHandler;->handle(Lio/noties/markwon/editor/PersistedSpans;Landroid/text/Editable;Ljava/lang/String;Ljava/lang/Object;II)V

    .line 98
    invoke-interface {v0, v6}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    goto :goto_8

    :cond_7
    move v7, v13

    move v13, v2

    move-object v2, v3

    move-object/from16 v3, v17

    :goto_5
    add-int/lit8 v4, v13, 0x1

    move-object v6, v3

    move v13, v7

    move-object v3, v2

    move v2, v4

    move-object/from16 v4, p1

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object/from16 v3, v17

    goto :goto_8

    :cond_8
    move-object v2, v3

    move-object v3, v6

    move v13, v9

    :goto_6
    move-object/from16 v4, p1

    move-object v6, v3

    const/4 v9, 0x1

    move-object v3, v2

    goto/16 :goto_1

    :cond_9
    move-object v3, v6

    .line 150
    invoke-virtual {v3}, Lio/noties/markwon/editor/PersistedSpans;->removeUnused()V

    return-void

    :catchall_4
    move-exception v0

    :goto_7
    move-object v3, v6

    :goto_8
    invoke-virtual {v3}, Lio/noties/markwon/editor/PersistedSpans;->removeUnused()V

    .line 151
    throw v0
.end method
