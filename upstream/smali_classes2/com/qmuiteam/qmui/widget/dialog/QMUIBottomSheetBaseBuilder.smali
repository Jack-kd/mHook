.class public abstract Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
.super Ljava/lang/Object;
.source "QMUIBottomSheetBaseBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private mAddCancelBtn:Z

.field private mAllowDrag:Z

.field private mCancelText:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field protected mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

.field private mDownDragDecisionMaker:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior$DownDragDecisionMaker;

.field private mOnBottomDialogDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field private mRadius:I

.field private mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

.field private mTitle:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 44
    iput v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mRadius:I

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mAllowDrag:Z

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDownDragDecisionMaker:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior$DownDragDecisionMaker;

    .line 50
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public build()Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;
    .locals 1

    .line 106
    sget v0, Lcom/qmuiteam/qmui/R$style;->QMUI_BottomSheet:I

    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->build(I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    move-result-object v0

    return-object v0
.end method

.method public build(I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;
    .locals 5

    .line 110
    new-instance v0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    .line 111
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 112
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getRootView()Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;

    move-result-object v0

    .line 113
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;->removeAllViews()V

    .line 114
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {p0, v1, v0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->onCreateTitleView(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 116
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {v2, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->addContentView(Landroid/view/View;)V

    .line 118
    :cond_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {p0, v1, v0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->onAddCustomViewBetweenTitleAndContent(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)V

    .line 119
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {p0, v1, v0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->onCreateContentView(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 121
    iget-object v2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {v2, v1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->addContentView(Landroid/view/View;)V

    .line 123
    :cond_1
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {p0, v1, v0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->onAddCustomViewAfterContent(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)V

    .line 125
    iget-boolean v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mAddCancelBtn:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_2

    .line 126
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {p0, v1, v0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->onCreateCancelBtn(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    sget v4, Lcom/qmuiteam/qmui/R$attr;->qmui_bottom_sheet_cancel_btn_height:I

    .line 128
    invoke-static {p1, v4}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDimen(Landroid/content/Context;I)I

    move-result p1

    invoke-direct {v3, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 126
    invoke-virtual {v1, v0, v3}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->addContentView(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 132
    :cond_2
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mOnBottomDialogDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    if-eqz p1, :cond_3

    .line 133
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 135
    :cond_3
    iget p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mRadius:I

    if-eq p1, v2, :cond_4

    .line 136
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->setRadius(I)V

    .line 138
    :cond_4
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)V

    .line 139
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;->getBehavior()Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior;

    move-result-object p1

    .line 140
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mAllowDrag:Z

    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior;->setAllowDrag(Z)V

    .line 141
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDownDragDecisionMaker:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior$DownDragDecisionMaker;

    invoke-virtual {p1, v0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior;->setDownDragDecisionMaker(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior$DownDragDecisionMaker;)V

    .line 142
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDialog:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;

    return-object p1
.end method

.method protected hasTitle()Z
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mTitle:Ljava/lang/CharSequence;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onAddCustomViewAfterContent(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method protected onAddCustomViewBetweenTitleAndContent(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method protected onCreateCancelBtn(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)Landroid/view/View;
    .locals 2

    .line 187
    new-instance p2, Lcom/qmuiteam/qmui/layout/QMUIButton;

    invoke-direct {p2, p3}, Lcom/qmuiteam/qmui/layout/QMUIButton;-><init>(Landroid/content/Context;)V

    .line 188
    sget v0, Lcom/qmuiteam/qmui/R$id;->qmui_bottom_sheet_cancel:I

    invoke-virtual {p2, v0}, Lcom/qmuiteam/qmui/layout/QMUIButton;->setId(I)V

    .line 189
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mCancelText:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 190
    :cond_0
    sget v0, Lcom/qmuiteam/qmui/R$string;->qmui_cancel:I

    invoke-virtual {p3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mCancelText:Ljava/lang/String;

    :cond_1
    const/4 v0, 0x0

    .line 192
    invoke-virtual {p2, v0, v0, v0, v0}, Lcom/qmuiteam/qmui/layout/QMUIButton;->setPadding(IIII)V

    .line 193
    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_cancel_bg:I

    invoke-static {p3, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/qmuiteam/qmui/layout/QMUIButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 195
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mCancelText:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lcom/qmuiteam/qmui/layout/QMUIButton;->setText(Ljava/lang/CharSequence;)V

    .line 196
    sget v1, Lcom/qmuiteam/qmui/R$attr;->qmui_bottom_sheet_cancel_style:I

    invoke-static {p2, v1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->assignTextViewWithAttr(Landroid/widget/TextView;I)V

    .line 197
    new-instance v1, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder$1;

    invoke-direct {v1, p0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder$1;-><init>(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;)V

    invoke-virtual {p2, v1}, Lcom/qmuiteam/qmui/layout/QMUIButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    sget p1, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_separator_color:I

    .line 204
    invoke-static {p3, p1}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrColor(Landroid/content/Context;I)I

    move-result p1

    const/4 p3, 0x1

    .line 203
    invoke-virtual {p2, v0, v0, p3, p1}, Lcom/qmuiteam/qmui/layout/QMUIButton;->onlyShowTopDivider(IIII)V

    .line 207
    invoke-static {}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->acquire()Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    move-result-object p1

    .line 208
    sget p3, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_cancel_text_color:I

    invoke-virtual {p1, p3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->textColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    .line 209
    sget p3, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_separator_color:I

    invoke-virtual {p1, p3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->topSeparator(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    .line 210
    sget p3, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_cancel_bg:I

    invoke-virtual {p1, p3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->background(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    .line 211
    invoke-static {p2, p1}, Lcom/qmuiteam/qmui/skin/QMUISkinHelper;->setSkinValue(Landroid/view/View;Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V

    .line 212
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->release()V

    return-object p2
.end method

.method protected abstract onCreateContentView(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)Landroid/view/View;
.end method

.method protected onCreateTitleView(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheet;Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetRootLayout;Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 150
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->hasTitle()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 151
    new-instance p1, Lcom/qmuiteam/qmui/widget/textview/QMUISpanTouchFixTextView;

    invoke-direct {p1, p3}, Lcom/qmuiteam/qmui/widget/textview/QMUISpanTouchFixTextView;-><init>(Landroid/content/Context;)V

    .line 152
    sget p2, Lcom/qmuiteam/qmui/R$id;->qmui_bottom_sheet_title:I

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/widget/textview/QMUISpanTouchFixTextView;->setId(I)V

    .line 153
    iget-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/widget/textview/QMUISpanTouchFixTextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    sget p2, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_separator_color:I

    .line 155
    invoke-static {p3, p2}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrColor(Landroid/content/Context;I)I

    move-result p2

    const/4 p3, 0x0

    const/4 v0, 0x1

    .line 154
    invoke-virtual {p1, p3, p3, v0, p2}, Lcom/qmuiteam/qmui/widget/textview/QMUISpanTouchFixTextView;->onlyShowBottomDivider(IIII)V

    .line 156
    sget p2, Lcom/qmuiteam/qmui/R$attr;->qmui_bottom_sheet_title_style:I

    invoke-static {p1, p2}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->assignTextViewWithAttr(Landroid/widget/TextView;I)V

    .line 157
    invoke-static {}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->acquire()Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    move-result-object p2

    .line 159
    sget p3, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_title_text_color:I

    invoke-virtual {p2, p3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->textColor(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    .line 160
    sget p3, Lcom/qmuiteam/qmui/R$attr;->qmui_skin_support_bottom_sheet_separator_color:I

    invoke-virtual {p2, p3}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->bottomSeparator(I)Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;

    .line 161
    invoke-static {p1, p2}, Lcom/qmuiteam/qmui/skin/QMUISkinHelper;->setSkinValue(Landroid/view/View;Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;)V

    .line 162
    invoke-virtual {p2}, Lcom/qmuiteam/qmui/skin/QMUISkinValueBuilder;->release()V

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public setAddCancelBtn(Z)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TT;"
        }
    .end annotation

    .line 83
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mAddCancelBtn:Z

    return-object p0
.end method

.method public setAllowDrag(Z)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TT;"
        }
    .end annotation

    .line 65
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mAllowDrag:Z

    return-object p0
.end method

.method public setCancelText(Ljava/lang/String;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 89
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mCancelText:Ljava/lang/String;

    return-object p0
.end method

.method public setDownDragDecisionMaker(Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior$DownDragDecisionMaker;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior$DownDragDecisionMaker;",
            ")TT;"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mDownDragDecisionMaker:Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBehavior$DownDragDecisionMaker;

    return-object p0
.end method

.method public setOnBottomDialogDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface$OnDismissListener;",
            ")TT;"
        }
    .end annotation

    .line 101
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mOnBottomDialogDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    return-object p0
.end method

.method public setRadius(I)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 95
    iput p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mRadius:I

    return-object p0
.end method

.method public setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qmuiteam/qmui/skin/QMUISkinManager;",
            ")TT;"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")TT;"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBottomSheetBaseBuilder;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method
