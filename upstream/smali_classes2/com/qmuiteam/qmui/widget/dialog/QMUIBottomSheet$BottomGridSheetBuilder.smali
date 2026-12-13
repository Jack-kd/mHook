.class public Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;
.super Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
.source "QMUIBottomSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BottomGridSheetBuilder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$Style;,
        Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$OnSheetItemClickListener;,
        Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$DefaultItemViewFactory;,
        Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder<",
        "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;",
        ">;",
        "Landroid/view/View$OnClickListener;"
    }
.end annotation


# static fields
.field public static final DEFAULT_ITEM_VIEW_FACTORY:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;

.field public static final FIRST_LINE:I = 0x0

.field public static final SECOND_LINE:I = 0x1


# instance fields
.field private mFirstLineItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;",
            ">;"
        }
    .end annotation
.end field

.field private mItemViewFactory:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;

.field private mOnSheetItemClickListener:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$OnSheetItemClickListener;

.field private mSecondLineItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 475
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$DefaultItemViewFactory;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$DefaultItemViewFactory;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->DEFAULT_ITEM_VIEW_FACTORY:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 497
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;-><init>(Landroid/content/Context;)V

    .line 493
    sget-object p1, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->DEFAULT_ITEM_VIEW_FACTORY:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;

    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mItemViewFactory:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;

    .line 498
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mFirstLineItems:Ljava/util/ArrayList;

    .line 499
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mSecondLineItems:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addItem(ILjava/lang/CharSequence;I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;
    .locals 6

    const/4 v5, 0x0

    move-object v3, p2

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v4, p3

    .line 515
    invoke-virtual/range {v0 .. v5}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->addItem(ILjava/lang/CharSequence;Ljava/lang/Object;II)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addItem(ILjava/lang/CharSequence;Ljava/lang/Object;I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 519
    invoke-virtual/range {v0 .. v5}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->addItem(ILjava/lang/CharSequence;Ljava/lang/Object;II)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addItem(ILjava/lang/CharSequence;Ljava/lang/Object;II)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    .line 524
    invoke-virtual/range {v0 .. v6}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->addItem(ILjava/lang/CharSequence;Ljava/lang/Object;IILandroid/graphics/Typeface;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addItem(ILjava/lang/CharSequence;Ljava/lang/Object;IILandroid/graphics/Typeface;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;
    .locals 1

    .line 529
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;

    invoke-direct {v0, p2, p3}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;-><init>(Ljava/lang/CharSequence;Ljava/lang/Object;)V

    .line 530
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;->image(I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;

    move-result-object p1

    .line 531
    invoke-virtual {p1, p5}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;->subscript(I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;

    move-result-object p1

    .line 532
    invoke-virtual {p1, p6}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;->typeface(Landroid/graphics/Typeface;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;

    move-result-object p1

    .line 529
    invoke-virtual {p0, p1, p4}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->addItem(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addItem(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;
    .locals 1

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    return-object p0

    .line 508
    :cond_0
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mSecondLineItems:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 505
    :cond_1
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mFirstLineItems:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 547
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mOnSheetItemClickListener:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$OnSheetItemClickListener;

    if-eqz v0, :cond_0

    .line 548
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-interface {v0, v1, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$OnSheetItemClickListener;->onClick(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method protected onCreateContentView(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)Landroid/view/View;
    .locals 5

    .line 557
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mFirstLineItems:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mSecondLineItems:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    return-object p3

    .line 564
    :cond_0
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mFirstLineItems:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    const/4 v0, -0x2

    if-nez p2, :cond_1

    .line 565
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 566
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mFirstLineItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;

    .line 567
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mItemViewFactory:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;

    invoke-interface {v3, p1, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;->create(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemView;

    move-result-object v2

    .line 568
    invoke-virtual {v2, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 569
    new-instance v3, Landroid/util/Pair;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v3, v2, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    move-object p2, p3

    .line 574
    :cond_2
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mSecondLineItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 575
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 576
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mSecondLineItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;

    .line 577
    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mItemViewFactory:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;

    invoke-interface {v3, p1, v2}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;->create(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemModel;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemView;

    move-result-object v2

    .line 578
    invoke-virtual {v2, p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridItemView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 579
    new-instance v3, Landroid/util/Pair;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v3, v2, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p3, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 584
    :cond_3
    new-instance p1, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;

    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-direct {p1, v0, p2, p3}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetGridLineLayout;-><init>(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Ljava/util/List;Ljava/util/List;)V

    return-object p1
.end method

.method public setItemViewFactory(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;)V
    .locals 0

    .line 537
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mItemViewFactory:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$ItemViewFactory;

    return-void
.end method

.method public setOnSheetItemClickListener(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$OnSheetItemClickListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;
    .locals 0

    .line 541
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder;->mOnSheetItemClickListener:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet$BottomGridSheetBuilder$OnSheetItemClickListener;

    return-object p0
.end method
