.class public Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "QMUIBottomSheetListItemDecoration.java"

# interfaces
.implements Lcom/qmuiteam/qmui/skin/IQMUISkinHandlerDecoration;


# instance fields
.field private final mSeparatorAttr:I

.field private final mSeparatorPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemDecoration;->mSeparatorPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 43
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 44
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 45
    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_separator_color:I

    iput v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemDecoration;->mSeparatorAttr:I

    if-eqz v1, :cond_0

    .line 47
    invoke-static {p1, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public handle(Landroidx/recyclerview/widget/RecyclerView;Lcom/qmuiteam/qmui/skin/QMUISkinManager;ILandroid/content/res/Resources$Theme;)V
    .locals 0

    .line 82
    iget p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemDecoration;->mSeparatorAttr:I

    if-eqz p1, :cond_0

    .line 83
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemDecoration;->mSeparatorPaint:Landroid/graphics/Paint;

    invoke-static {p4, p1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrColor(Landroid/content/res/Resources$Theme;I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    return-void
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 53
    invoke-super/range {p0 .. p3}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V

    .line 54
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    .line 55
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v3

    if-eqz v2, :cond_3

    if-eqz v3, :cond_3

    .line 56
    iget v4, v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemDecoration;->mSeparatorAttr:I

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 59
    :goto_0
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 60
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 61
    invoke-virtual {v1, v5}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v6

    .line 62
    instance-of v7, v5, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemView;

    if-eqz v7, :cond_2

    const/4 v7, 0x3

    if-lez v6, :cond_1

    add-int/lit8 v8, v6, -0x1

    .line 64
    invoke-virtual {v2, v8}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v8

    if-eq v8, v7, :cond_1

    .line 65
    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v8

    int-to-float v11, v8

    .line 66
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I

    move-result v8

    int-to-float v12, v8

    iget-object v14, v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemDecoration;->mSeparatorPaint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    move v13, v11

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_1
    add-int/lit8 v6, v6, 0x1

    .line 68
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v8

    if-ge v6, v8, :cond_2

    .line 69
    invoke-virtual {v2, v6}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v6

    if-ne v6, v7, :cond_2

    .line 70
    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v5

    int-to-float v5, v5

    .line 71
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    iget-object v7, v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetListItemDecoration;->mSeparatorPaint:Landroid/graphics/Paint;

    const/16 v16, 0x0

    move/from16 v19, v5

    move-object/from16 v15, p1

    move/from16 v17, v5

    move/from16 v18, v6

    move-object/from16 v20, v7

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method
