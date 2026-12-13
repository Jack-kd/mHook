.class public Lcn/mhook/activity/HexEditorActivity;
.super Landroid/app/Activity;
.source "HexEditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/activity/HexEditorActivity$HexAdapter;,
        Lcn/mhook/activity/HexEditorActivity$UndoOp;
    }
.end annotation


# static fields
.field private static final BPF:I = 0x8

.field public static final EXTRA_PATH:Ljava/lang/String; = "hex_path"

.field public static final EXTRA_TITLE:Ljava/lang/String; = "hex_title"

.field private static final HL_COLOR:I = 0x66ffc107

.field private static final MAX_LOAD:J = 0x8000000L

.field private static final MAX_MATCHES:I = 0x4e20


# instance fields
.field private btnMode:Landroid/widget/TextView;

.field private data:[B

.field private dirty:Z

.field private etQuery:Landroid/widget/EditText;

.field private file:Ljava/io/File;

.field private hexMode:Z

.field private hlEnd:I

.field private hlStart:I

.field private lastPattern:[B

.field private matchIdx:I

.field private final matches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private rv:Landroidx/recyclerview/widget/RecyclerView;

.field private tvInfo:Landroid/widget/TextView;

.field private tvStatus:Landroid/widget/TextView;

.field private final undoStack:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lcn/mhook/activity/HexEditorActivity$UndoOp;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetdata(Lcn/mhook/activity/HexEditorActivity;)[B
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethlEnd(Lcn/mhook/activity/HexEditorActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/activity/HexEditorActivity;->hlEnd:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethlStart(Lcn/mhook/activity/HexEditorActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/activity/HexEditorActivity;->hlStart:I

    return p0
.end method

.method static bridge synthetic -$$Nest$meditRow(Lcn/mhook/activity/HexEditorActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->editRow(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    .line 59
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    const/4 v1, -0x1

    .line 60
    iput v1, p0, Lcn/mhook/activity/HexEditorActivity;->matchIdx:I

    .line 62
    iput v1, p0, Lcn/mhook/activity/HexEditorActivity;->hlStart:I

    iput v1, p0, Lcn/mhook/activity/HexEditorActivity;->hlEnd:I

    .line 69
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->undoStack:Ljava/util/Deque;

    .line 70
    iput-boolean v0, p0, Lcn/mhook/activity/HexEditorActivity;->dirty:Z

    return-void
.end method

.method private adapterNotify()V
    .locals 1

    .line 348
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->rv:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method static ascOf([BII)Ljava/lang/String;
    .locals 4

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_1

    add-int v2, p1, v1

    .line 416
    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x20

    if-lt v2, v3, :cond_0

    const/16 v3, 0x7f

    if-ge v2, v3, :cond_0

    int-to-char v2, v2

    goto :goto_1

    :cond_0
    const/16 v2, 0x2e

    .line 417
    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 419
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private confirmExit()V
    .locals 3

    .line 159
    iget-boolean v0, p0, Lcn/mhook/activity/HexEditorActivity;->dirty:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->finish()V

    return-void

    .line 160
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u653e\u5f03\u4fee\u6539\uff1f"

    .line 161
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u6709\u672a\u4fdd\u5b58\u7684\u4fee\u6539\uff0c\u9000\u51fa\u5c06\u4e22\u5f03\u3002"

    .line 162
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda11;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    .line 163
    const-string/jumbo v2, "\u653e\u5f03\u9000\u51fa"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u7ee7\u7eed\u7f16\u8f91"

    const/4 v2, 0x0

    .line 164
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 165
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private doSave()V
    .locals 3

    .line 145
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->file:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 146
    :try_start_1
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 147
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 148
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v0, 0x0

    .line 152
    iput-boolean v0, p0, Lcn/mhook/activity/HexEditorActivity;->dirty:Z

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u4fdd\u5b58\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, -0x1

    .line 154
    invoke-virtual {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->setResult(I)V

    .line 155
    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->finish()V

    return-void

    :catchall_0
    move-exception v1

    .line 145
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u4fdd\u5b58\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private doSearch()V
    .locals 6

    .line 176
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->etQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 177
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const/4 v1, -0x1

    .line 178
    iput v1, p0, Lcn/mhook/activity/HexEditorActivity;->matchIdx:I

    .line 179
    iput v1, p0, Lcn/mhook/activity/HexEditorActivity;->hlEnd:I

    iput v1, p0, Lcn/mhook/activity/HexEditorActivity;->hlStart:I

    .line 180
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v0, "\u8bf7\u8f93\u5165\u67e5\u627e\u5185\u5bb9"

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 181
    :cond_0
    iget-boolean v1, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcn/mhook/activity/HexEditorActivity;->parseHex(Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_0

    :cond_1
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_7

    .line 182
    array-length v2, v1

    if-nez v2, :cond_2

    goto/16 :goto_3

    .line 183
    :cond_2
    iput-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->lastPattern:[B

    const/4 v2, 0x0

    move v3, v2

    .line 187
    :cond_3
    iget-object v4, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    invoke-static {v4, v1, v3}, Lcn/mhook/activity/HexEditorActivity;->indexOf([B[BI)I

    move-result v3

    if-gez v3, :cond_4

    goto :goto_1

    .line 189
    :cond_4
    iget-object v4, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    .line 191
    iget-object v4, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x4e20

    if-lt v4, v5, :cond_3

    .line 193
    :goto_1
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 194
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u672a\u627e\u5230\u5339\u914d\uff08"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    if-eqz v2, :cond_5

    const-string v2, "HEX"

    goto :goto_2

    :cond_5
    const-string/jumbo v2, "\u6587\u672c"

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    .line 195
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->adapterNotify()V

    return-void

    .line 198
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u627e\u5230 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5904\u5339\u914d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    .line 199
    invoke-direct {p0, v2}, Lcn/mhook/activity/HexEditorActivity;->showMatch(I)V

    return-void

    .line 182
    :cond_7
    :goto_3
    const-string/jumbo v0, "\u67e5\u627e\u5185\u5bb9\u65e0\u6548"

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method private doUndo()V
    .locals 6

    .line 296
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->undoStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "\u6ca1\u6709\u53ef\u64a4\u9500\u7684\u64cd\u4f5c"

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 298
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->undoStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/activity/HexEditorActivity$UndoOp;

    .line 299
    iget-object v1, v0, Lcn/mhook/activity/HexEditorActivity$UndoOp;->before:[B

    iget-object v2, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    iget v3, v0, Lcn/mhook/activity/HexEditorActivity$UndoOp;->off:I

    iget-object v4, v0, Lcn/mhook/activity/HexEditorActivity$UndoOp;->before:[B

    array-length v4, v4

    const/4 v5, 0x0

    invoke-static {v1, v5, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x1

    .line 300
    iput-boolean v1, p0, Lcn/mhook/activity/HexEditorActivity;->dirty:Z

    .line 301
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->adapterNotify()V

    .line 302
    iget v0, v0, Lcn/mhook/activity/HexEditorActivity$UndoOp;->off:I

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->scrollToOffset(I)V

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u64a4\u9500 1 \u5904\uff08\u5269\u4f59\u53ef\u64a4\u9500 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->undoStack:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 401
    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private editRow(I)V
    .locals 8

    const/16 v0, 0x8

    mul-int/2addr p1, v0

    .line 310
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length v1, v1

    sub-int/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 312
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    invoke-static {v1, p1, v0}, Lcn/mhook/activity/HexEditorActivity;->hexOf([BII)Ljava/lang/String;

    move-result-object v1

    .line 313
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const v3, -0xddddde

    .line 314
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 315
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    .line 316
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 317
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u5341\u516d\u8fdb\u5236\uff0c\u6700\u591a "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u5b57\u8282"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 318
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 319
    invoke-direct {p0, v4}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v4

    const/4 v7, 0x0

    invoke-virtual {v3, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 320
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u7f16\u8f91\u504f\u79fb 0x"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 324
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u5f53\u524d\uff1a"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 325
    invoke-virtual {v4, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 326
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v2, v0, p1}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda1;-><init>(Lcn/mhook/activity/HexEditorActivity;Landroid/widget/EditText;II)V

    .line 327
    const-string/jumbo p1, "\u5e94\u7528"

    invoke-virtual {v1, p1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 341
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 342
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static fmt(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    .line 458
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    if-gez v0, :cond_1

    .line 459
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 460
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    div-double/2addr p0, v1

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static hexOf([BII)Ljava/lang/String;
    .locals 5

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    mul-int/lit8 v1, p2, 0x3

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_1

    .line 407
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    add-int v3, p1, v1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02X"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, p2, -0x1

    if-eq v1, v2, :cond_0

    const/16 v2, 0x20

    .line 408
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 410
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static indexOf([B[BI)I
    .locals 6

    .line 445
    array-length v0, p1

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    array-length v0, p0

    array-length v2, p1

    if-ge v0, v2, :cond_0

    goto :goto_2

    .line 446
    :cond_0
    array-length v0, p0

    array-length v2, p1

    sub-int/2addr v0, v2

    const/4 v2, 0x0

    .line 448
    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    :goto_0
    if-gt p2, v0, :cond_3

    move v3, v2

    .line 449
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_2

    add-int v4, p2, v3

    .line 450
    aget-byte v4, p0, v4

    aget-byte v5, p1, v3

    if-eq v4, v5, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return p2

    :cond_3
    :goto_2
    return v1
.end method

.method private load()Z
    .locals 5

    const/4 v0, 0x0

    .line 125
    :try_start_0
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    const-string/jumbo v1, "\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->finish()V

    return v0

    .line 126
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x8000000

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    .line 127
    const-string/jumbo v1, "\u6587\u4ef6\u8fc7\u5927\uff08>128MB\uff09\uff0c\u6682\u4e0d\u652f\u6301\u7f16\u8f91"

    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    .line 128
    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->finish()V

    return v0

    .line 131
    :cond_1
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v1, v1

    new-array v1, v1, [B

    iput-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    .line 132
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcn/mhook/activity/HexEditorActivity;->file:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move v2, v0

    .line 134
    :goto_0
    :try_start_1
    iget-object v3, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length v4, v3

    if-ge v2, v4, :cond_2

    array-length v4, v3

    sub-int/2addr v4, v2

    invoke-virtual {v1, v3, v2, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v3, :cond_2

    add-int/2addr v2, v3

    goto :goto_0

    .line 135
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v2

    .line 132
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 138
    :catchall_2
    const-string/jumbo v1, "\u8bfb\u53d6\u5931\u8d25"

    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    .line 139
    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->finish()V

    return v0
.end method

.method private nextMatch()V
    .locals 2

    .line 203
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->doSearch()V

    return-void

    .line 204
    :cond_0
    iget v0, p0, Lcn/mhook/activity/HexEditorActivity;->matchIdx:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->showMatch(I)V

    return-void
.end method

.method static parseHex(Ljava/lang/String;)[B
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 424
    :cond_0
    const-string v1, "[^0-9a-fA-F]"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 425
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 426
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    .line 428
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1

    :cond_3
    :goto_1
    return-object v0
.end method

.method static parseOffset(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 435
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 437
    :try_start_0
    const-string v1, "0x"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x10

    invoke-static {p0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v1

    long-to-int p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 438
    :cond_1
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    long-to-int p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private scrollToOffset(I)V
    .locals 2

    .line 352
    div-int/lit8 p1, p1, 0x8

    .line 353
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v0, :cond_0

    .line 354
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    :cond_0
    return-void
.end method

.method private showGotoDialog()V
    .locals 6

    .line 269
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const v1, -0xddddde

    .line 270
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 271
    const-string/jumbo v1, "\u504f\u79fb\uff0c\u5982 0x1a2b \u6216 6699"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 272
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 273
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 274
    invoke-direct {p0, v2}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 275
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v3, "\u8df3\u8f6c\u5230\u504f\u79fb"

    .line 279
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 280
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda2;-><init>(Lcn/mhook/activity/HexEditorActivity;Landroid/widget/EditText;)V

    .line 281
    const-string/jumbo v0, "\u8df3\u8f6c"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 291
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 292
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showMatch(I)V
    .locals 4

    .line 208
    iput p1, p0, Lcn/mhook/activity/HexEditorActivity;->matchIdx:I

    .line 209
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 210
    iput v0, p0, Lcn/mhook/activity/HexEditorActivity;->hlStart:I

    .line 211
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length v1, v1

    iget-object v2, p0, Lcn/mhook/activity/HexEditorActivity;->lastPattern:[B

    const/4 v3, 0x1

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    array-length v2, v2

    :goto_0
    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcn/mhook/activity/HexEditorActivity;->hlEnd:I

    .line 212
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->adapterNotify()V

    .line 213
    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->scrollToOffset(I)V

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5339\u914d "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr p1, v3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "  @ 0x"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 215
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " (\u884c "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    div-int/lit8 v0, v0, 0x8

    add-int/2addr v0, v3

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 214
    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method private showReplaceDialog()V
    .locals 7

    .line 219
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->etQuery:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 220
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v0, "\u8bf7\u5148\u8f93\u5165\u8981\u66ff\u6362\u7684\u5185\u5bb9\u5e76\u67e5\u627e"

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 221
    :cond_0
    iget-boolean v1, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcn/mhook/activity/HexEditorActivity;->parseHex(Ljava/lang/String;)[B

    move-result-object v0

    goto :goto_0

    :cond_1
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_6

    .line 222
    array-length v1, v0

    if-nez v1, :cond_2

    goto/16 :goto_2

    .line 223
    :cond_2
    iput-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->lastPattern:[B

    .line 224
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->doSearch()V

    .line 225
    :cond_3
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string/jumbo v0, "\u672a\u627e\u5230\u53ef\u66ff\u6362\u7684\u5185\u5bb9"

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 227
    :cond_4
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const v2, -0xddddde

    .line 228
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 229
    iget-boolean v2, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    if-eqz v2, :cond_5

    const-string/jumbo v2, "\u5341\u516d\u8fdb\u5236\uff0c\u5982 68 74 74 70"

    goto :goto_1

    :cond_5
    const-string/jumbo v2, "\u66ff\u6362\u4e3a\uff08\u4e0d\u5f97\u957f\u4e8e\u539f\u5185\u5bb9\uff09"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    .line 230
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 231
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 232
    invoke-direct {p0, v3}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcn/mhook/activity/HexEditorActivity;->dp(F)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 233
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u66ff\u6362 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    .line 237
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u5904"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 238
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1, v0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/activity/HexEditorActivity;Landroid/widget/EditText;[B)V

    .line 239
    const-string/jumbo v0, "\u5168\u90e8\u66ff\u6362"

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 264
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 265
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 222
    :cond_6
    :goto_2
    const-string/jumbo v0, "\u67e5\u627e\u5185\u5bb9\u65e0\u6548"

    invoke-direct {p0, v0}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method private status(Ljava/lang/String;)V
    .locals 1

    .line 397
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$confirmExit$8$cn-mhook-activity-HexEditorActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 163
    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->finish()V

    return-void
.end method

.method synthetic lambda$editRow$11$cn-mhook-activity-HexEditorActivity(Landroid/widget/EditText;IILandroid/content/DialogInterface;I)V
    .locals 1

    .line 328
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/activity/HexEditorActivity;->parseHex(Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p1, :cond_2

    .line 329
    array-length p4, p1

    if-nez p4, :cond_0

    goto :goto_0

    .line 330
    :cond_0
    array-length p4, p1

    if-le p4, p2, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u8d85\u51fa\u672c\u884c\u957f\u5ea6\uff08\u6700\u591a "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5b57\u8282\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 331
    :cond_1
    array-length p2, p1

    new-array p2, p2, [B

    .line 332
    iget-object p4, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length p5, p1

    const/4 v0, 0x0

    invoke-static {p4, p3, p2, v0, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 333
    iget-object p4, p0, Lcn/mhook/activity/HexEditorActivity;->undoStack:Ljava/util/Deque;

    new-instance p5, Lcn/mhook/activity/HexEditorActivity$UndoOp;

    invoke-direct {p5, p3, p2}, Lcn/mhook/activity/HexEditorActivity$UndoOp;-><init>(I[B)V

    invoke-interface {p4, p5}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 334
    iget-object p2, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length p4, p1

    invoke-static {p1, v0, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p2, 0x1

    .line 335
    iput-boolean p2, p0, Lcn/mhook/activity/HexEditorActivity;->dirty:Z

    .line 336
    iput p3, p0, Lcn/mhook/activity/HexEditorActivity;->hlStart:I

    .line 337
    array-length p2, p1

    add-int/2addr p2, p3

    iput p2, p0, Lcn/mhook/activity/HexEditorActivity;->hlEnd:I

    .line 338
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->adapterNotify()V

    .line 339
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "\u5df2\u5199\u5165 "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5b57\u8282 @ 0x"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 329
    :cond_2
    :goto_0
    const-string/jumbo p1, "\u8f93\u5165\u65e0\u6548\uff08\u9700\u4e3a\u5341\u516d\u8fdb\u5236\u5076\u6570\u5b57\u8282\uff09"

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$cn-mhook-activity-HexEditorActivity(Landroid/view/View;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->confirmExit()V

    return-void
.end method

.method synthetic lambda$onCreate$1$cn-mhook-activity-HexEditorActivity(Landroid/view/View;)V
    .locals 1

    .line 102
    iget-boolean p1, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    .line 103
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->btnMode:Landroid/widget/TextView;

    if-nez p1, :cond_0

    const-string p1, "HEX"

    goto :goto_0

    :cond_0
    const-string/jumbo p1, "\u6587\u672c"

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->etQuery:Landroid/widget/EditText;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 107
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->etQuery:Landroid/widget/EditText;

    iget-boolean v0, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    if-eqz v0, :cond_1

    const-string/jumbo v0, "\u5982 68 74 74 70 \u6216 68747470"

    goto :goto_1

    :cond_1
    const-string/jumbo v0, "\u8981\u67e5\u627e\u7684\u6587\u672c"

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 108
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->tvStatus:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    if-eqz v0, :cond_2

    const-string/jumbo v0, "\u5f53\u524d\uff1a\u5341\u516d\u8fdb\u5236\u6a21\u5f0f\uff08\u7a7a\u683c\u53ef\u7701\u7565\uff09"

    goto :goto_2

    :cond_2
    const-string/jumbo v0, "\u5f53\u524d\uff1a\u6587\u672c\u6a21\u5f0f\uff08UTF-8\uff09"

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$onCreate$2$cn-mhook-activity-HexEditorActivity(Landroid/view/View;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->doSearch()V

    return-void
.end method

.method synthetic lambda$onCreate$3$cn-mhook-activity-HexEditorActivity(Landroid/view/View;)V
    .locals 0

    .line 111
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->nextMatch()V

    return-void
.end method

.method synthetic lambda$onCreate$4$cn-mhook-activity-HexEditorActivity(Landroid/view/View;)V
    .locals 0

    .line 112
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->showReplaceDialog()V

    return-void
.end method

.method synthetic lambda$onCreate$5$cn-mhook-activity-HexEditorActivity(Landroid/view/View;)V
    .locals 0

    .line 113
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->showGotoDialog()V

    return-void
.end method

.method synthetic lambda$onCreate$6$cn-mhook-activity-HexEditorActivity(Landroid/view/View;)V
    .locals 0

    .line 114
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->doUndo()V

    return-void
.end method

.method synthetic lambda$onCreate$7$cn-mhook-activity-HexEditorActivity(Landroid/view/View;)V
    .locals 0

    .line 115
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->doSave()V

    return-void
.end method

.method synthetic lambda$showGotoDialog$10$cn-mhook-activity-HexEditorActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 282
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 283
    invoke-static {p1}, Lcn/mhook/activity/HexEditorActivity;->parseOffset(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 284
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-ltz p2, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object p3, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length p3, p3

    if-lt p2, p3, :cond_0

    goto :goto_0

    .line 285
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p0, Lcn/mhook/activity/HexEditorActivity;->hlStart:I

    .line 286
    iget-object p2, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length p2, p2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p3

    add-int/lit8 p3, p3, 0x10

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lcn/mhook/activity/HexEditorActivity;->hlEnd:I

    .line 287
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->adapterNotify()V

    .line 288
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p2}, Lcn/mhook/activity/HexEditorActivity;->scrollToOffset(I)V

    .line 289
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u5df2\u8df3\u8f6c @ 0x"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 284
    :cond_1
    :goto_0
    const-string/jumbo p1, "\u504f\u79fb\u65e0\u6548"

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showReplaceDialog$9$cn-mhook-activity-HexEditorActivity(Landroid/widget/EditText;[BLandroid/content/DialogInterface;I)V
    .locals 5

    .line 240
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 241
    iget-boolean p3, p0, Lcn/mhook/activity/HexEditorActivity;->hexMode:Z

    if-eqz p3, :cond_0

    invoke-static {p1}, Lcn/mhook/activity/HexEditorActivity;->parseHex(Ljava/lang/String;)[B

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    :goto_0
    if-nez p1, :cond_1

    .line 242
    const-string/jumbo p1, "\u66ff\u6362\u5185\u5bb9\u683c\u5f0f\u65e0\u6548\uff08HEX \u9700\u4e3a\u5076\u6570\u5b57\u8282\uff09"

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 243
    :cond_1
    array-length p3, p1

    array-length p4, p2

    if-le p3, p4, :cond_2

    .line 244
    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "\u66ff\u6362\u5185\u5bb9\u8f83\u957f\uff08"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " > "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo p2, "\uff09\uff0c\u4f1a\u7834\u574f\u504f\u79fb\uff0c\u5df2\u53d6\u6d88"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    return-void

    .line 248
    :cond_2
    iget-object p3, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 p4, 0x0

    move v0, p4

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 249
    array-length v2, p2

    new-array v2, v2, [B

    .line 250
    iget-object v3, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length v4, p2

    invoke-static {v3, v1, v2, p4, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 251
    iget-object v3, p0, Lcn/mhook/activity/HexEditorActivity;->undoStack:Ljava/util/Deque;

    new-instance v4, Lcn/mhook/activity/HexEditorActivity$UndoOp;

    invoke-direct {v4, v1, v2}, Lcn/mhook/activity/HexEditorActivity$UndoOp;-><init>(I[B)V

    invoke-interface {v3, v4}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 252
    iget-object v2, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length v3, p1

    invoke-static {p1, p4, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 253
    array-length v2, p1

    :goto_2
    array-length v3, p2

    if-ge v2, v3, :cond_3

    iget-object v3, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    add-int v4, v1, v2

    aput-byte p4, v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    const/4 p1, 0x1

    .line 256
    iput-boolean p1, p0, Lcn/mhook/activity/HexEditorActivity;->dirty:Z

    .line 257
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcn/mhook/activity/HexEditorActivity;->hlStart:I

    .line 258
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    array-length p2, p2

    add-int/2addr p1, p2

    iput p1, p0, Lcn/mhook/activity/HexEditorActivity;->hlEnd:I

    .line 259
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->adapterNotify()V

    .line 260
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->matches:Ljava/util/List;

    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->scrollToOffset(I)V

    .line 261
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u5df2\u66ff\u6362 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " \u5904\uff08\u53ef\u64a4\u9500\uff09"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->status(Ljava/lang/String;)V

    .line 262
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5904"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 170
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->confirmExit()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 74
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 75
    sget p1, Lcn/mhook/mhook/R$layout;->activity_hex_editor:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->setContentView(I)V

    .line 76
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda3;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    sget p1, Lcn/mhook/mhook/R$id;->tv_info:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->tvInfo:Landroid/widget/TextView;

    .line 79
    sget p1, Lcn/mhook/mhook/R$id;->tv_status:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->tvStatus:Landroid/widget/TextView;

    .line 80
    sget p1, Lcn/mhook/mhook/R$id;->btn_mode:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->btnMode:Landroid/widget/TextView;

    .line 81
    sget p1, Lcn/mhook/mhook/R$id;->et_query:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->etQuery:Landroid/widget/EditText;

    .line 82
    sget p1, Lcn/mhook/mhook/R$id;->rv_hex:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->rv:Landroidx/recyclerview/widget/RecyclerView;

    .line 84
    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "hex_path"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 85
    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "hex_title"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 86
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 87
    sget v1, Lcn/mhook/mhook/R$id;->tv_title:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    if-nez p1, :cond_1

    .line 90
    const-string/jumbo p1, "\u672a\u6307\u5b9a\u6587\u4ef6"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    .line 91
    invoke-virtual {p0}, Lcn/mhook/activity/HexEditorActivity;->finish()V

    return-void

    .line 94
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcn/mhook/activity/HexEditorActivity;->file:Ljava/io/File;

    .line 95
    invoke-direct {p0}, Lcn/mhook/activity/HexEditorActivity;->load()Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    .line 97
    :cond_2
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->rv:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 98
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->rv:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcn/mhook/activity/HexEditorActivity$HexAdapter;-><init>(Lcn/mhook/activity/HexEditorActivity;Lcn/mhook/activity/HexEditorActivity-IA;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 99
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 101
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->btnMode:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda4;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    sget p1, Lcn/mhook/mhook/R$id;->btn_search:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda5;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    sget p1, Lcn/mhook/mhook/R$id;->btn_next:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda6;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    sget p1, Lcn/mhook/mhook/R$id;->btn_replace:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda7;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    sget p1, Lcn/mhook/mhook/R$id;->btn_goto:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda8;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    sget p1, Lcn/mhook/mhook/R$id;->btn_undo:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda9;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    sget p1, Lcn/mhook/mhook/R$id;->btn_save:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/HexEditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda10;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object p1, p0, Lcn/mhook/activity/HexEditorActivity;->tvInfo:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u6587\u4ef6\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   \u5927\u5c0f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length v1, v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lcn/mhook/activity/HexEditorActivity;->fmt(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v2, p0, Lcn/mhook/activity/HexEditorActivity;->data:[B

    array-length v2, v2

    .line 118
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%,d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5b57\u8282)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
