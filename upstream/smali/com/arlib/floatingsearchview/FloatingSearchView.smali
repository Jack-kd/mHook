.class public Lcom/arlib/floatingsearchview/FloatingSearchView;
.super Landroid/widget/FrameLayout;
.source "FloatingSearchView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arlib/floatingsearchview/FloatingSearchView$NavDrawerLeftMenuClickListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$DrawerListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnFocusChangeListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnMenuItemClickListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;,
        Lcom/arlib/floatingsearchview/FloatingSearchView$LeftActionMode;
    }
.end annotation


# static fields
.field private static final ATTRS_DISMISS_FOCUS_ON_ITEM_SELECTION_DEFAULT:Z = false

.field private static final ATTRS_DISMISS_ON_KEYBOARD_DISMISS_DEFAULT:Z = false

.field private static final ATTRS_DISMISS_ON_OUTSIDE_TOUCH_DEFAULT:Z = true

.field private static final ATTRS_QUERY_TEXT_SIZE_SP_DEFAULT:I = 0x12

.field private static final ATTRS_SEARCH_BAR_LEFT_ACTION_MODE_DEFAULT:I = 0x4

.field private static final ATTRS_SEARCH_BAR_MARGIN_DEFAULT:I = 0x0

.field private static final ATTRS_SEARCH_BAR_SHOW_SEARCH_KEY_DEFAULT:Z = true

.field private static final ATTRS_SHOW_DIM_BACKGROUND_DEFAULT:Z = true

.field private static final ATTRS_SHOW_MOVE_UP_SUGGESTION_DEFAULT:Z = false

.field private static final ATTRS_SUGGESTION_ANIM_DURATION_DEFAULT:I = 0xfa

.field private static final ATTRS_SUGGESTION_TEXT_SIZE_SP_DEFAULT:I = 0x12

.field private static final BACKGROUND_DRAWABLE_ALPHA_SEARCH_FOCUSED:I = 0x96

.field private static final BACKGROUND_DRAWABLE_ALPHA_SEARCH_NOT_FOCUSED:I = 0x0

.field private static final BACKGROUND_FADE_ANIM_DURATION:I = 0xfa

.field private static final CARD_VIEW_CORNERS_AND_TOP_BOTTOM_SHADOW_HEIGHT:I = 0x5

.field private static final CARD_VIEW_CORNERS_HEIGHT:I = 0x2

.field private static final CARD_VIEW_TOP_BOTTOM_SHADOW_HEIGHT:I = 0x3

.field private static final CLEAR_BTN_FADE_ANIM_DURATION:J = 0x1f4L

.field private static final CLEAR_BTN_WIDTH_DP:I = 0x30

.field private static final LEFT_ACTION_MODE_NOT_SET:I = -0x1

.field public static final LEFT_ACTION_MODE_NO_LEFT_ACTION:I = 0x4

.field public static final LEFT_ACTION_MODE_SHOW_HAMBURGER:I = 0x1

.field public static final LEFT_ACTION_MODE_SHOW_HOME:I = 0x3

.field public static final LEFT_ACTION_MODE_SHOW_SEARCH:I = 0x2

.field private static final LEFT_MENU_WIDTH_AND_MARGIN_START_DP:I = 0x34

.field private static final MENU_BUTTON_PROGRESS_ARROW:F = 1.0f

.field private static final MENU_BUTTON_PROGRESS_HAMBURGER:F = 0.0f

.field private static final MENU_ICON_ANIM_DURATION:I = 0xfa

.field private static final SUGGEST_ITEM_ADD_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final TAG:Ljava/lang/String; = "FloatingSearchView"


# instance fields
.field private mActionMenuItemColor:I

.field private mActionMenuItemListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnMenuItemClickListener;

.field private mBackgroundColor:I

.field private mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field private mClearBtnColor:I

.field private mClearButton:Landroid/widget/ImageView;

.field private mCloseSearchOnSofteKeyboardDismiss:Z

.field private mDimBackground:Z

.field private mDismissFocusOnItemSelection:Z

.field private mDismissOnOutsideTouch:Z

.field private mDivider:Landroid/view/View;

.field private mDividerColor:I

.field private mDrawerListener:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

.field private mFocusChangeListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnFocusChangeListener;

.field private mHostActivity:Landroid/app/Activity;

.field private mIconBackArrow:Landroid/graphics/drawable/Drawable;

.field private mIconClear:Landroid/graphics/drawable/Drawable;

.field private mIconSearch:Landroid/graphics/drawable/Drawable;

.field private mIsFocused:Z

.field private mIsInitialLayout:Z

.field private mIsSuggestionsSectionHeightSet:Z

.field private mIsTitleSet:Z

.field private mLeftAction:Landroid/widget/ImageView;

.field private mLeftActionIconColor:I

.field mLeftActionMode:I

.field private mLeftMenuClickListener:Landroid/view/View$OnClickListener;

.field private mMainLayout:Landroid/view/View;

.field private mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

.field private mMenuId:I

.field private mMenuOpen:Z

.field private mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

.field private mOldQuery:Ljava/lang/String;

.field private mOnBindSuggestionCallback:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;

.field private mOnClearSearchActionListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;

.field private mOnHomeActionClickListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;

.field private mOnMenuClickListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;

.field private mOnSuggestionsListHeightChanged:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;

.field private mOverflowIconColor:I

.field private mQueryListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;

.field private mQuerySection:Landroidx/cardview/widget/CardView;

.field private mQueryTextSize:I

.field private mSearchHint:Ljava/lang/String;

.field private mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

.field private mSearchInputHintColor:I

.field private mSearchInputParent:Landroid/view/View;

.field private mSearchInputTextColor:I

.field private mSearchListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;

.field private mSearchProgress:Landroid/widget/ProgressBar;

.field private mShowMoveUpSuggestion:Z

.field private mShowSearchKey:Z

.field private mSkipQueryFocusChangeEvent:Z

.field private mSkipTextChangeEvent:Z

.field private mSuggestionListContainer:Landroid/view/View;

.field private mSuggestionRightIconColor:I

.field private mSuggestionSecHeightListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

.field private mSuggestionSectionAnimDuration:J

.field private mSuggestionTextColor:I

.field private mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

.field private mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

.field private mSuggestionsSection:Landroid/widget/RelativeLayout;

.field private mSuggestionsTextSizePx:I

.field private mTitleText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 111
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Lcom/arlib/floatingsearchview/FloatingSearchView;->SUGGEST_ITEM_ADD_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 355
    invoke-direct {p0, p1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 359
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 143
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissOnOutsideTouch:Z

    const/4 v0, 0x0

    .line 146
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissFocusOnItemSelection:Z

    const/4 v1, -0x1

    .line 155
    iput v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputTextColor:I

    .line 156
    iput v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputHintColor:I

    .line 158
    const-string v2, ""

    iput-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOldQuery:Ljava/lang/String;

    .line 167
    iput v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionMode:I

    .line 172
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuOpen:Z

    .line 174
    iput v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuId:I

    .line 192
    iput v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionTextColor:I

    .line 197
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsInitialLayout:Z

    .line 199
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mShowMoveUpSuggestion:Z

    .line 2007
    new-instance p1, Lcom/arlib/floatingsearchview/FloatingSearchView$DrawerListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$DrawerListener;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Lcom/arlib/floatingsearchview/FloatingSearchView$1;)V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDrawerListener:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    .line 360
    invoke-direct {p0, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/view/View;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnClearSearchActionListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSkipTextChangeEvent:Z

    return p0
.end method

.method static synthetic access$1102(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z
    .locals 0

    .line 87
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSkipTextChangeEvent:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    return p0
.end method

.method static synthetic access$1202(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z
    .locals 0

    .line 87
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/ImageView;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQueryListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/arlib/floatingsearchview/FloatingSearchView;)Ljava/lang/String;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOldQuery:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1502(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOldQuery:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSkipQueryFocusChangeEvent:Z

    return p0
.end method

.method static synthetic access$1602(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z
    .locals 0

    .line 87
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSkipQueryFocusChangeEvent:Z

    return p1
.end method

.method static synthetic access$1700(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V
    .locals 0

    .line 87
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchFocusedInternal(Z)V

    return-void
.end method

.method static synthetic access$1800(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mCloseSearchOnSofteKeyboardDismiss:Z

    return p0
.end method

.method static synthetic access$1900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsTitleSet:Z

    return p0
.end method

.method static synthetic access$202(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z
    .locals 0

    .line 87
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsSuggestionsSectionHeightSet:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftMenuClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/ImageView;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/arlib/floatingsearchview/FloatingSearchView;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->toggleLeftMenu()V

    return-void
.end method

.method static synthetic access$2400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnHomeActionClickListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissOnOutsideTouch:Z

    return p0
.end method

.method static synthetic access$2600(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/app/Activity;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mHostActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z
    .locals 0

    .line 87
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissFocusOnItemSelection:Z

    return p0
.end method

.method static synthetic access$2800(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/lang/CharSequence;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setQueryText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arlib/floatingsearchview/FloatingSearchView;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->moveSuggestListToInitialPos()V

    return-void
.end method

.method static synthetic access$3000(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/util/List;Z)Z
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->updateSuggestionsSectionHeight(Ljava/util/List;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnSuggestionsListHeightChanged:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic access$400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSecHeightListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    return-object p0
.end method

.method static synthetic access$402(Lcom/arlib/floatingsearchview/FloatingSearchView;Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSecHeightListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    return-object p1
.end method

.method static synthetic access$500(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroidx/cardview/widget/CardView;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/arlib/floatingsearchview/FloatingSearchView;)I
    .locals 0

    .line 87
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuId:I

    return p0
.end method

.method static synthetic access$6000(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/util/List;Z)V
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->swapSuggestions(Ljava/util/List;Z)V

    return-void
.end method

.method static synthetic access$6100(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V
    .locals 0

    .line 87
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->transitionInLeftSection(Z)V

    return-void
.end method

.method static synthetic access$700(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnMenuItemClickListener;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mActionMenuItemListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnMenuItemClickListener;

    return-object p0
.end method

.method static synthetic access$800(Lcom/arlib/floatingsearchview/FloatingSearchView;I)V
    .locals 0

    .line 87
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->handleOnVisibleMenuItemsWidthChanged(I)V

    return-void
.end method

.method static synthetic access$900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/util/view/SearchInputView;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    return-object p0
.end method

.method private actionMenuAvailWidth()I
    .locals 1

    .line 1071
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1072
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0}, Landroidx/cardview/widget/CardView;->getMeasuredWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    return v0

    .line 1074
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0}, Landroidx/cardview/widget/CardView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method private applyXmlAttributes(Landroid/util/AttributeSet;)V
    .locals 10

    .line 463
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 467
    :try_start_0
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_searchBarWidth:I

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    .line 470
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    invoke-virtual {v2}, Landroidx/cardview/widget/CardView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 471
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDivider:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 472
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 473
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_searchBarMarginLeft:I

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    .line 476
    sget v3, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_searchBarMarginTop:I

    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    .line 479
    sget v4, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_searchBarMarginRight:I

    invoke-virtual {p1, v4, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v4

    .line 482
    iget-object v5, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    invoke-virtual {v5}, Landroidx/cardview/widget/CardView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 483
    iget-object v6, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDivider:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 484
    iget-object v7, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    .line 485
    invoke-virtual {v7}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x3

    .line 486
    invoke-static {v8}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v8

    .line 487
    invoke-virtual {v5, v0, v3, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    add-int v3, v0, v8

    add-int/2addr v8, v4

    .line 489
    iget-object v9, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDivider:Landroid/view/View;

    .line 491
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v9, v9, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 489
    invoke-virtual {v6, v3, v2, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 492
    invoke-virtual {v7, v0, v2, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 493
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0, v5}, Landroidx/cardview/widget/CardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDivider:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v7}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_searchInputTextSize:I

    const/16 v3, 0x12

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setQueryTextSize(I)V

    .line 499
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_searchHint:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchHint(Ljava/lang/String;)V

    .line 500
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_showSearchKey:I

    const/4 v4, 0x1

    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setShowSearchKey(Z)V

    .line 502
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_close_search_on_keyboard_dismiss:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setCloseSearchOnKeyboardDismiss(Z)V

    .line 504
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_dismissOnOutsideTouch:I

    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setDismissOnOutsideClick(Z)V

    .line 506
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_dismissFocusOnItemSelection:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setDismissFocusOnItemSelection(Z)V

    .line 508
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_searchSuggestionTextSize:I

    .line 510
    invoke-static {v3}, Lcom/arlib/floatingsearchview/util/Util;->spToPx(I)I

    move-result v3

    .line 508
    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSuggestionItemTextSize(I)V

    .line 512
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_leftActionMode:I

    const/4 v3, 0x4

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionMode:I

    .line 514
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_menu:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 515
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_menu:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuId:I

    .line 517
    :cond_0
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_dimBackground:I

    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setDimBackground(Z)V

    .line 519
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_showMoveSuggestionUp:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setShowMoveUpSuggestion(Z)V

    .line 521
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_suggestionsListAnimDuration:I

    const/16 v1, 0xfa

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSectionAnimDuration:J

    .line 523
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_backgroundColor:I

    .line 524
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->background:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 523
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setBackgroundColor(I)V

    .line 525
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_leftActionColor:I

    .line 526
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->left_action_icon:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 525
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setLeftActionIconColor(I)V

    .line 527
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_actionMenuOverflowColor:I

    .line 528
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->overflow_icon_color:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 527
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setActionMenuOverflowColor(I)V

    .line 529
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_menuItemIconColor:I

    .line 530
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->menu_icon_color:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 529
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setMenuItemIconColor(I)V

    .line 531
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_dividerColor:I

    .line 532
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->divider:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 531
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setDividerColor(I)V

    .line 533
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_clearBtnColor:I

    .line 534
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->clear_btn_color:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 533
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setClearBtnColor(I)V

    .line 535
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_viewTextColor:I

    .line 536
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->dark_gray:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 535
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    .line 537
    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setViewTextColor(I)V

    .line 538
    sget v1, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_viewSearchInputTextColor:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setQueryTextColor(I)V

    .line 540
    sget v1, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_viewSuggestionItemTextColor:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSuggestionsTextColor(I)V

    .line 542
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_hintTextColor:I

    .line 543
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->hint_color:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 542
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setHintTextColor(I)V

    .line 544
    sget v0, Lcom/arlib/floatingsearchview/R$styleable;->FloatingSearchView_floatingSearch_suggestionRightIconColor:I

    .line 545
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/arlib/floatingsearchview/R$color;->gray_active_icon:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 544
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSuggestionRightIconColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 547
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw v0
.end method

.method private calculateSuggestionItemsHeight(Ljava/util/List;I)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;",
            ">;I)I"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 1432
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 1433
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    if-le v1, p2, :cond_0

    return p2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private changeIcon(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V
    .locals 0

    .line 1530
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p3, :cond_0

    const/4 p2, 0x2

    .line 1532
    new-array p2, p2, [F

    fill-array-data p2, :array_0

    const-string p3, "alpha"

    invoke-static {p1, p3, p2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 1533
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :cond_0
    const/high16 p2, 0x3f800000    # 1.0f

    .line 1535
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setAlpha(F)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private closeMenuDrawable(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;Z)V
    .locals 2

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    .line 1760
    new-array p2, p2, [F

    fill-array-data p2, :array_0

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 1761
    new-instance v0, Lcom/arlib/floatingsearchview/FloatingSearchView$21;

    invoke-direct {v0, p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$21;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const-wide/16 v0, 0xfa

    .line 1769
    invoke-virtual {p2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1770
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :cond_0
    const/4 p2, 0x0

    .line 1772
    invoke-virtual {p1, p2}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;->setProgress(F)V

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private fadeInBackground()V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0x96

    .line 1791
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1792
    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$23;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$23;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const-wide/16 v1, 0xfa

    .line 1800
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1801
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private fadeOutBackground()V
    .locals 3

    const/16 v0, 0x96

    const/4 v1, 0x0

    .line 1777
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1778
    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$22;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$22;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const-wide/16 v1, 0xfa

    .line 1786
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1787
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private handleOnVisibleMenuItemsWidthChanged(I)V
    .locals 4

    const/16 v0, 0x30

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 713
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setTranslationX(F)V

    .line 714
    invoke-static {v2}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result p1

    .line 715
    iget-boolean v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    if-eqz v2, :cond_0

    .line 716
    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0xe

    .line 718
    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v0

    :goto_0
    add-int/2addr p1, v0

    .line 720
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v0, v1, v1, p1, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setPadding(IIII)V

    return-void

    .line 722
    :cond_1
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    neg-int v3, p1

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTranslationX(F)V

    .line 724
    iget-boolean v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    if-eqz v2, :cond_2

    .line 725
    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v0

    add-int/2addr p1, v0

    .line 727
    :cond_2
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v0, v1, v1, p1, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setPadding(IIII)V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 2

    .line 365
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/Util;->getHostActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mHostActivity:Landroid/app/Activity;

    .line 367
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 368
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/arlib/floatingsearchview/R$layout;->floating_search_layout:I

    invoke-static {v0, v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMainLayout:Landroid/view/View;

    .line 369
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v1, -0x1000000

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    .line 371
    sget v0, Lcom/arlib/floatingsearchview/R$id;->search_query_section:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/cardview/widget/CardView;

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    .line 372
    sget v0, Lcom/arlib/floatingsearchview/R$id;->clear_btn:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    .line 373
    sget v0, Lcom/arlib/floatingsearchview/R$id;->search_bar_text:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    .line 374
    sget v0, Lcom/arlib/floatingsearchview/R$id;->search_input_parent:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputParent:Landroid/view/View;

    .line 375
    sget v0, Lcom/arlib/floatingsearchview/R$id;->left_action:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    .line 376
    sget v0, Lcom/arlib/floatingsearchview/R$id;->search_bar_search_progress:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchProgress:Landroid/widget/ProgressBar;

    .line 377
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->initDrawables()V

    .line 378
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconClear:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 379
    sget v0, Lcom/arlib/floatingsearchview/R$id;->menu_view:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arlib/floatingsearchview/util/view/MenuView;

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    .line 381
    sget v0, Lcom/arlib/floatingsearchview/R$id;->divider:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDivider:Landroid/view/View;

    .line 383
    sget v0, Lcom/arlib/floatingsearchview/R$id;->search_suggestions_section:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    .line 384
    sget v0, Lcom/arlib/floatingsearchview/R$id;->suggestions_list_container:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    .line 385
    sget v0, Lcom/arlib/floatingsearchview/R$id;->suggestions_list:I

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    .line 387
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setupViews(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initDrawables()V
    .locals 2

    .line 391
    new-instance v0, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    .line 392
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/arlib/floatingsearchview/R$drawable;->ic_clear_black_24dp:I

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/util/Util;->getWrappedDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconClear:Landroid/graphics/drawable/Drawable;

    .line 393
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/arlib/floatingsearchview/R$drawable;->ic_arrow_back_black_24dp:I

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/util/Util;->getWrappedDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconBackArrow:Landroid/graphics/drawable/Drawable;

    .line 394
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/arlib/floatingsearchview/R$drawable;->ic_search_black_24dp:I

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/util/Util;->getWrappedDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconSearch:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private isRTL()Z
    .locals 2

    .line 1806
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 1807
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private moveSuggestListToInitialPos()V
    .locals 2

    .line 1333
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private openMenuDrawable(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;Z)V
    .locals 2

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    .line 1742
    new-array p2, p2, [F

    fill-array-data p2, :array_0

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 1743
    new-instance v0, Lcom/arlib/floatingsearchview/FloatingSearchView$20;

    invoke-direct {v0, p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$20;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const-wide/16 v0, 0xfa

    .line 1751
    invoke-virtual {p2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1752
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :cond_0
    const/high16 p2, 0x3f800000    # 1.0f

    .line 1754
    invoke-virtual {p1, p2}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;->setProgress(F)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private refreshDimBackground()V
    .locals 2

    .line 1151
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDimBackground:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    if-eqz v0, :cond_0

    .line 1152
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    const/16 v1, 0x96

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void

    .line 1154
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void
.end method

.method private refreshLeftIcon()V
    .locals 4

    const/16 v0, 0x34

    .line 940
    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v0

    .line 943
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 944
    iget v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionMode:I

    const/4 v3, 0x1

    if-eq v1, v3, :cond_3

    const/4 v3, 0x2

    if-eq v1, v3, :cond_2

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1

    const/4 v3, 0x4

    if-eq v1, v3, :cond_0

    goto :goto_0

    .line 957
    :cond_0
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    neg-int v2, v0

    goto :goto_0

    .line 953
    :cond_1
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 954
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;->setProgress(F)V

    goto :goto_0

    .line 950
    :cond_2
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconSearch:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 946
    :cond_3
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 947
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;->setProgress(F)V

    .line 961
    :goto_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputParent:Landroid/view/View;

    int-to-float v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method private refreshShowMoveUpSuggestion()V
    .locals 2

    .line 1170
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    if-eqz v0, :cond_0

    .line 1171
    iget-boolean v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mShowMoveUpSuggestion:Z

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->setShowMoveUpIcon(Z)V

    :cond_0
    return-void
.end method

.method private setQueryText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 1325
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setText(Ljava/lang/CharSequence;)V

    .line 1327
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setSelection(I)V

    return-void
.end method

.method private setSearchFocusedInternal(Z)V
    .locals 4

    .line 1473
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_4

    .line 1476
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v2}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->requestFocus()Z

    .line 1477
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->moveSuggestListToInitialPos()V

    .line 1478
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1479
    iget-boolean v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDimBackground:Z

    if-eqz v2, :cond_0

    .line 1480
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->fadeInBackground()V

    .line 1482
    :cond_0
    invoke-direct {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->handleOnVisibleMenuItemsWidthChanged(I)V

    .line 1483
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-virtual {v2, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->hideIfRoomItems(Z)V

    .line 1484
    invoke-direct {p0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->transitionInLeftSection(Z)V

    .line 1485
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-static {v2, v3}, Lcom/arlib/floatingsearchview/util/Util;->showSoftKeyboard(Landroid/content/Context;Landroid/widget/EditText;)V

    .line 1486
    iget-boolean v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuOpen:Z

    if-eqz v2, :cond_1

    .line 1487
    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->closeMenu(Z)V

    .line 1489
    :cond_1
    iget-boolean v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsTitleSet:Z

    if-eqz v2, :cond_2

    .line 1490
    iput-boolean v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSkipTextChangeEvent:Z

    .line 1491
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    const-string v3, ""

    invoke-virtual {v2, v3}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1493
    :cond_2
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v2}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setSelection(I)V

    .line 1495
    :goto_0
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v2, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setLongClickable(Z)V

    .line 1496
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v2}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    const/4 v0, 0x4

    :cond_3
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1498
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mFocusChangeListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnFocusChangeListener;

    if-eqz v0, :cond_8

    .line 1499
    invoke-interface {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnFocusChangeListener;->onFocus()V

    goto :goto_1

    .line 1502
    :cond_4
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMainLayout:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    .line 1503
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->clearSuggestions()V

    .line 1504
    iget-boolean v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDimBackground:Z

    if-eqz v2, :cond_5

    .line 1505
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->fadeOutBackground()V

    .line 1507
    :cond_5
    invoke-direct {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->handleOnVisibleMenuItemsWidthChanged(I)V

    .line 1508
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-virtual {v2, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->showIfRoomItems(Z)V

    .line 1509
    invoke-direct {p0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->transitionOutLeftSection(Z)V

    .line 1510
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1511
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mHostActivity:Landroid/app/Activity;

    if-eqz v2, :cond_6

    .line 1512
    invoke-static {v2}, Lcom/arlib/floatingsearchview/util/Util;->closeSoftKeyboard(Landroid/app/Activity;)V

    .line 1514
    :cond_6
    iget-boolean v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsTitleSet:Z

    if-eqz v2, :cond_7

    .line 1515
    iput-boolean v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSkipTextChangeEvent:Z

    .line 1516
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mTitleText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setText(Ljava/lang/CharSequence;)V

    .line 1518
    :cond_7
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v1, v0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setLongClickable(Z)V

    .line 1519
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mFocusChangeListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnFocusChangeListener;

    if-eqz v0, :cond_8

    .line 1520
    invoke-interface {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnFocusChangeListener;->onFocusCleared()V

    .line 1526
    :cond_8
    :goto_1
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    return-void
.end method

.method private setSuggestionItemTextSize(I)V
    .locals 0

    .line 926
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsTextSizePx:I

    return-void
.end method

.method private setupQueryBar()V
    .locals 2

    .line 553
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    iget v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputTextColor:I

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setTextColor(I)V

    .line 554
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    iget v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputHintColor:I

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setHintTextColor(I)V

    .line 556
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mHostActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 557
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 560
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0}, Landroidx/cardview/widget/CardView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 561
    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$2;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$2;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 570
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$3;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$3;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->setMenuCallback(Landroidx/appcompat/view/menu/MenuBuilder$Callback;)V

    .line 588
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$4;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$4;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->setOnVisibleWidthChanged(Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;)V

    .line 595
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    iget v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mActionMenuItemColor:I

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->setActionIconColor(I)V

    .line 596
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    iget v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOverflowIconColor:I

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->setOverflowColor(I)V

    .line 598
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 599
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$5;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$5;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 609
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$6;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$6;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 637
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$7;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$7;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 649
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$8;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$8;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setOnKeyboardDismissedListener(Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardDismissedListener;)V

    .line 658
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$9;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$9;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setOnSearchKeyListener(Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardSearchKeyClickListener;)V

    .line 675
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$10;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$10;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 707
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->refreshLeftIcon()V

    return-void
.end method

.method private setupSuggestionSection()V
    .locals 4

    .line 1259
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    .line 1261
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1262
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 1264
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/arlib/floatingsearchview/FloatingSearchView$13;

    invoke-direct {v2, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$13;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 1275
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/arlib/floatingsearchview/FloatingSearchView$14;

    invoke-direct {v2, p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$14;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Landroid/view/GestureDetector;)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V

    .line 1283
    new-instance v0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsTextSizePx:I

    new-instance v3, Lcom/arlib/floatingsearchview/FloatingSearchView$15;

    invoke-direct {v3, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$15;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-direct {v0, v1, v2, v3}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;-><init>(Landroid/content/Context;ILcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    .line 1312
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->refreshShowMoveUpSuggestion()V

    .line 1313
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    iget v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionTextColor:I

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->setTextColor(I)V

    .line 1314
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    iget v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionRightIconColor:I

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->setRightIconColor(I)V

    .line 1316
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 v0, 0x5

    .line 1318
    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v0

    .line 1321
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setTranslationY(F)V

    return-void
.end method

.method private setupViews(Landroid/util/AttributeSet;)V
    .locals 2

    .line 442
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    if-eqz p1, :cond_0

    .line 445
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->applyXmlAttributes(Landroid/util/AttributeSet;)V

    .line 449
    :cond_0
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 454
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setupQueryBar()V

    .line 456
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->isInEditMode()Z

    move-result p1

    if-nez p1, :cond_1

    .line 457
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setupSuggestionSection()V

    :cond_1
    return-void
.end method

.method private swapSuggestions(Ljava/util/List;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;",
            ">;Z)V"
        }
    .end annotation

    .line 1349
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$16;

    invoke-direct {v1, p0, p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView$16;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/util/List;Z)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 1366
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1367
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAlpha(F)V

    .line 1368
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-virtual {p2, p1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->swapData(Ljava/util/List;)V

    .line 1370
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDivider:Landroid/view/View;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private toggleLeftMenu()V
    .locals 2

    .line 965
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuOpen:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 966
    invoke-virtual {p0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->closeMenu(Z)V

    return-void

    .line 968
    :cond_0
    invoke-virtual {p0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->openMenu(Z)V

    return-void
.end method

.method private transitionInLeftSection(Z)V
    .locals 12

    .line 1541
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-eqz v0, :cond_0

    .line 1542
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 1544
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1547
    :goto_0
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionMode:I

    const/4 v3, 0x1

    if-eq v0, v3, :cond_5

    const-wide/16 v4, 0x1f4

    const/4 v6, 0x2

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    if-eq v0, v6, :cond_3

    if-eq v0, v2, :cond_1

    goto/16 :goto_1

    .line 1571
    :cond_1
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    iget-object v9, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconBackArrow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_2

    .line 1574
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputParent:Landroid/view/View;

    .line 1575
    invoke-static {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->translationX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 1577
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 1578
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 1579
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1580
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    const/16 v8, 0x8

    invoke-static {v8}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setTranslationX(F)V

    .line 1581
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->translationX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1582
    iget-object v8, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v8

    .line 1583
    iget-object v9, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {v9}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v9

    invoke-virtual {v9, v7}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleY(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v9

    .line 1584
    iget-object v10, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {v10}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    invoke-virtual {v10, v7}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->alpha(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v7

    const-wide/16 v10, 0x96

    .line 1585
    invoke-virtual {v0, v10, v11}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 1586
    invoke-virtual {v8, v10, v11}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 1587
    invoke-virtual {v9, v10, v11}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 1588
    invoke-virtual {v7, v10, v11}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 1590
    new-instance v10, Landroid/animation/AnimatorSet;

    invoke-direct {v10}, Landroid/animation/AnimatorSet;-><init>()V

    .line 1591
    invoke-virtual {v10, v4, v5}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    const/4 v4, 0x5

    .line 1592
    new-array v4, v4, [Landroid/animation/Animator;

    aput-object p1, v4, v1

    aput-object v0, v4, v3

    aput-object v8, v4, v6

    const/4 p1, 0x3

    aput-object v9, v4, p1

    aput-object v7, v4, v2

    invoke-virtual {v10, v4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 1593
    invoke-virtual {v10}, Landroid/animation/AnimatorSet;->start()V

    return-void

    .line 1595
    :cond_2
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputParent:Landroid/view/View;

    invoke-virtual {p1, v8}, Landroid/view/View;->setTranslationX(F)V

    return-void

    .line 1555
    :cond_3
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconBackArrow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_4

    .line 1557
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    const/high16 v0, 0x42340000    # 45.0f

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setRotation(F)V

    .line 1558
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-virtual {p1, v8}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1559
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->rotation(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 1560
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->alpha(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1561
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    .line 1562
    invoke-virtual {v2, v4, v5}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 1563
    new-array v4, v6, [Landroid/animation/Animator;

    aput-object p1, v4, v1

    aput-object v0, v4, v3

    invoke-virtual {v2, v4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 1564
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    :cond_4
    :goto_1
    return-void

    .line 1549
    :cond_5
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-direct {p0, v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->openMenuDrawable(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;Z)V

    return-void
.end method

.method private transitionOutLeftSection(Z)V
    .locals 9

    .line 1603
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionMode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v3, 0x4

    if-eq v0, v3, :cond_0

    return-void

    .line 1614
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconBackArrow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_1

    .line 1617
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputParent:Landroid/view/View;

    invoke-static {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object p1

    const/16 v0, 0x34

    .line 1618
    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->translationX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 1620
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v0

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v0, v4}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 1621
    iget-object v5, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleY(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v5

    .line 1622
    iget-object v6, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-static {v6}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v6

    invoke-virtual {v6, v4}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->alpha(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v4

    const-wide/16 v6, 0x12c

    .line 1623
    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1624
    invoke-virtual {v5, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1625
    invoke-virtual {v4, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1626
    new-instance v6, Lcom/arlib/floatingsearchview/FloatingSearchView$19;

    invoke-direct {v6, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$19;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {v0, v6}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1638
    new-instance v6, Landroid/animation/AnimatorSet;

    invoke-direct {v6}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v7, 0x15e

    .line 1639
    invoke-virtual {v6, v7, v8}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 1640
    new-array v3, v3, [Landroid/animation/Animator;

    const/4 v7, 0x0

    aput-object v0, v3, v7

    aput-object v5, v3, v1

    aput-object v4, v3, v2

    const/4 v0, 0x3

    aput-object p1, v3, v0

    invoke-virtual {v6, v3}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 1641
    invoke-virtual {v6}, Landroid/animation/AnimatorSet;->start()V

    return-void

    .line 1643
    :cond_1
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 1608
    :cond_2
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconSearch:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v0, v1, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->changeIcon(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Z)V

    return-void

    .line 1605
    :cond_3
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-direct {p0, v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->closeMenuDrawable(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;Z)V

    return-void
.end method

.method private updateSuggestionsSectionHeight(Ljava/util/List;Z)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;",
            ">;Z)Z"
        }
    .end annotation

    const/4 v0, 0x5

    .line 1377
    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v0

    const/4 v1, 0x3

    .line 1378
    invoke-static {v1}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v1

    .line 1380
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    .line 1381
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 1380
    invoke-direct {p0, p1, v2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->calculateSuggestionItemsHeight(Ljava/util/List;I)I

    move-result p1

    .line 1382
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    sub-int/2addr v2, p1

    const/4 v3, 0x0

    if-gt v2, v0, :cond_0

    sub-int/2addr v0, v2

    neg-int v0, v0

    goto :goto_0

    .line 1383
    :cond_0
    iget-object v4, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    .line 1385
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    sub-int/2addr v4, v0

    if-ge v2, v4, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v3

    .line 1386
    :goto_0
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    neg-int v2, v2

    add-int/2addr v2, p1

    add-int/2addr v2, v0

    int-to-float v0, v2

    .line 1390
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    neg-int v2, v2

    add-int/2addr v2, v1

    int-to-float v1, v2

    .line 1392
    iget-object v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-static {v2}, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/core/view/ViewPropertyAnimatorCompat;->cancel()V

    if-eqz p2, :cond_2

    .line 1394
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-static {p2}, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p2

    sget-object v2, Lcom/arlib/floatingsearchview/FloatingSearchView;->SUGGEST_ITEM_ADD_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 1395
    invoke-virtual {p2, v2}, Landroidx/core/view/ViewPropertyAnimatorCompat;->setInterpolator(Landroid/view/animation/Interpolator;)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p2

    iget-wide v4, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSectionAnimDuration:J

    .line 1396
    invoke-virtual {p2, v4, v5}, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p2

    .line 1397
    invoke-virtual {p2, v0}, Landroidx/core/view/ViewPropertyAnimatorCompat;->translationY(F)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p2

    new-instance v2, Lcom/arlib/floatingsearchview/FloatingSearchView$18;

    invoke-direct {v2, p0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView$18;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;F)V

    .line 1398
    invoke-virtual {p2, v2}, Landroidx/core/view/ViewPropertyAnimatorCompat;->setUpdateListener(Landroidx/core/view/ViewPropertyAnimatorUpdateListener;)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p2

    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$17;

    invoke-direct {v1, p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$17;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;F)V

    .line 1408
    invoke-virtual {p2, v1}, Landroidx/core/view/ViewPropertyAnimatorCompat;->setListener(Landroidx/core/view/ViewPropertyAnimatorListener;)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p2

    .line 1413
    invoke-virtual {p2}, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V

    goto :goto_1

    .line 1415
    :cond_2
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {p2, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 1416
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnSuggestionsListHeightChanged:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;

    if-eqz p2, :cond_3

    .line 1417
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTranslationY()F

    move-result p2

    sub-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    .line 1418
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnSuggestionsListHeightChanged:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;

    invoke-interface {v0, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;->onSuggestionsListHeightChanged(F)V

    .line 1422
    :cond_3
    :goto_1
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    if-ne p2, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    return v3
.end method


# virtual methods
.method public attachNavigationDrawerToMenuButton(Landroidx/drawerlayout/widget/DrawerLayout;)V
    .locals 1

    .line 2010
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDrawerListener:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->addDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    .line 2011
    new-instance v0, Lcom/arlib/floatingsearchview/FloatingSearchView$NavDrawerLeftMenuClickListener;

    invoke-direct {v0, p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$NavDrawerLeftMenuClickListener;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Landroidx/drawerlayout/widget/DrawerLayout;)V

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setOnLeftMenuClickListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;)V

    return-void
.end method

.method public clearQuery()V
    .locals 2

    .line 1227
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public clearSearchFocus()V
    .locals 1

    const/4 v0, 0x0

    .line 1465
    invoke-direct {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchFocusedInternal(Z)V

    return-void
.end method

.method public clearSuggestions()V
    .locals 1

    .line 1461
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->swapSuggestions(Ljava/util/List;)V

    return-void
.end method

.method public closeMenu(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 1012
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuOpen:Z

    .line 1013
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-direct {p0, v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->closeMenuDrawable(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;Z)V

    .line 1014
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnMenuClickListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;

    if-eqz p1, :cond_0

    .line 1015
    invoke-interface {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;->onMenuClosed()V

    :cond_0
    return-void
.end method

.method public detachNavigationDrawerFromMenuButton(Landroidx/drawerlayout/widget/DrawerLayout;)V
    .locals 1

    .line 2015
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDrawerListener:Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->removeDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    const/4 p1, 0x0

    .line 2016
    invoke-virtual {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setOnLeftMenuClickListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;)V

    return-void
.end method

.method public getCurrentMenuItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/appcompat/view/menu/MenuItemImpl;",
            ">;"
        }
    .end annotation

    .line 784
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-virtual {v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getCurrentMenuItems()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getQuery()Ljava/lang/String;
    .locals 1

    .line 1223
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOldQuery:Ljava/lang/String;

    return-object v0
.end method

.method public hideProgress()V
    .locals 3

    .line 1050
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchProgress:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1051
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1052
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1053
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    const-string v2, "alpha"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public inflateOverflowMenu(I)V
    .locals 2

    .line 1063
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuId:I

    .line 1064
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->actionMenuAvailWidth()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->reset(II)V

    .line 1065
    iget-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    if-eqz p1, :cond_0

    .line 1066
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->hideIfRoomItems(Z)V

    :cond_0
    return-void
.end method

.method public isSearchBarFocused()Z
    .locals 1

    .line 1469
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 2021
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 2025
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-static {v0}, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/core/view/ViewPropertyAnimatorCompat;->cancel()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 399
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    move-object p1, p0

    .line 401
    iget-boolean p2, p1, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsInitialLayout:Z

    if-eqz p2, :cond_0

    const/4 p2, 0x5

    .line 408
    invoke-static {p2}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result p2

    mul-int/lit8 p2, p2, 0x3

    .line 409
    iget-object p3, p1, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result p3

    add-int/2addr p3, p2

    .line 410
    iget-object p2, p1, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iput p3, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 411
    iget-object p2, p1, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 412
    iget-object p2, p1, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionListContainer:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p2

    .line 413
    new-instance p4, Lcom/arlib/floatingsearchview/FloatingSearchView$1;

    invoke-direct {p4, p0, p3}, Lcom/arlib/floatingsearchview/FloatingSearchView$1;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;I)V

    invoke-virtual {p2, p4}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 p2, 0x0

    .line 430
    iput-boolean p2, p1, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsInitialLayout:Z

    .line 432
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->refreshDimBackground()V

    .line 434
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->isInEditMode()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 435
    iget p2, p1, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuId:I

    invoke-virtual {p0, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->inflateOverflowMenu(I)V

    :cond_0
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2

    .line 1844
    check-cast p1, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;

    .line 1845
    invoke-virtual {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 1846
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3500(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    .line 1847
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4200(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsTitleSet:Z

    .line 1848
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5300(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuId:I

    .line 1849
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3600(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOldQuery:Ljava/lang/String;

    .line 1850
    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchText(Ljava/lang/CharSequence;)V

    .line 1851
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5900(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSectionAnimDuration:J

    .line 1852
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3700(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSuggestionItemTextSize(I)V

    .line 1853
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3900(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setDismissOnOutsideClick(Z)V

    .line 1854
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4000(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setShowMoveUpSuggestion(Z)V

    .line 1855
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4100(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setShowSearchKey(Z)V

    .line 1856
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3800(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchHint(Ljava/lang/String;)V

    .line 1857
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4300(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setBackgroundColor(I)V

    .line 1858
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4400(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSuggestionsTextColor(I)V

    .line 1859
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4500(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setQueryTextColor(I)V

    .line 1860
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5500(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setQueryTextSize(I)V

    .line 1861
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4600(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setHintTextColor(I)V

    .line 1862
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4700(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setActionMenuOverflowColor(I)V

    .line 1863
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4800(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setMenuItemIconColor(I)V

    .line 1864
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4900(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setLeftActionIconColor(I)V

    .line 1865
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5000(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setClearBtnColor(I)V

    .line 1866
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5100(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSuggestionRightIconColor(I)V

    .line 1867
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5200(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setDividerColor(I)V

    .line 1868
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5400(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setLeftActionMode(I)V

    .line 1869
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5600(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setDimBackground(Z)V

    .line 1870
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5700(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setCloseSearchOnKeyboardDismiss(Z)V

    .line 1871
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5800(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setDismissFocusOnItemSelection(Z)V

    .line 1873
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    iget-boolean v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    .line 1874
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    if-eqz v0, :cond_1

    .line 1876
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    const/16 v1, 0x96

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v0, 0x1

    .line 1877
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSkipTextChangeEvent:Z

    .line 1878
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSkipQueryFocusChangeEvent:Z

    .line 1880
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1883
    new-instance v0, Lcom/arlib/floatingsearchview/FloatingSearchView$24;

    invoke-direct {v0, p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$24;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSecHeightListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    .line 1894
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearButton:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3600(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1895
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1897
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-static {p1, v0}, Lcom/arlib/floatingsearchview/util/Util;->showSoftKeyboard(Landroid/content/Context;Landroid/widget/EditText;)V

    :cond_1
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 1812
    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 1813
    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;

    invoke-direct {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 1814
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-virtual {v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->getDataSet()Ljava/util/List;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3402(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Ljava/util/List;)Ljava/util/List;

    .line 1815
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3502(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z

    .line 1816
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getQuery()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3602(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Ljava/lang/String;)Ljava/lang/String;

    .line 1817
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsTextSizePx:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3702(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1818
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchHint:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3802(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Ljava/lang/String;)Ljava/lang/String;

    .line 1819
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissOnOutsideTouch:Z

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3902(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z

    .line 1820
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mShowMoveUpSuggestion:Z

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4002(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z

    .line 1821
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mShowSearchKey:Z

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4102(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z

    .line 1822
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsTitleSet:Z

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4202(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z

    .line 1823
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mBackgroundColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4302(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1824
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionTextColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4402(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1825
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputTextColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4502(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1826
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputHintColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4602(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1827
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOverflowIconColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4702(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1828
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mActionMenuItemColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4802(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1829
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionIconColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$4902(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1830
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearBtnColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5002(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1831
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionTextColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5102(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1832
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDividerColor:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5202(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1833
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuId:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5302(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1834
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionMode:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5402(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1835
    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQueryTextSize:I

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5502(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I

    .line 1836
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDimBackground:Z

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5602(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z

    .line 1837
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissOnOutsideTouch:Z

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5702(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z

    .line 1838
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissFocusOnItemSelection:Z

    invoke-static {v1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$5802(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z

    return-object v1
.end method

.method public openMenu(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 997
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuOpen:Z

    .line 998
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-direct {p0, v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->openMenuDrawable(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;Z)V

    .line 999
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnMenuClickListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;

    if-eqz p1, :cond_0

    .line 1000
    invoke-interface {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;->onMenuOpened()V

    :cond_0
    return-void
.end method

.method public setActionMenuOverflowColor(I)V
    .locals 1

    .line 794
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOverflowIconColor:I

    .line 795
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    if-eqz v0, :cond_0

    .line 796
    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->setOverflowColor(I)V

    :cond_0
    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 2

    .line 808
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mBackgroundColor:I

    .line 809
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQuerySection:Landroidx/cardview/widget/CardView;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_0

    .line 810
    invoke-virtual {v0, p1}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V

    .line 811
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsList:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public setClearBtnColor(I)V
    .locals 1

    .line 761
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mClearBtnColor:I

    .line 762
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconClear:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, p1}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method public setCloseSearchOnKeyboardDismiss(Z)V
    .locals 0

    .line 1113
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mCloseSearchOnSofteKeyboardDismiss:Z

    return-void
.end method

.method public setDimBackground(Z)V
    .locals 0

    .line 1146
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDimBackground:Z

    .line 1147
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->refreshDimBackground()V

    return-void
.end method

.method public setDismissFocusOnItemSelection(Z)V
    .locals 0

    .line 833
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissFocusOnItemSelection:Z

    return-void
.end method

.method public setDismissOnOutsideClick(Z)V
    .locals 1

    .line 1125
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDismissOnOutsideTouch:Z

    .line 1126
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsSection:Landroid/widget/RelativeLayout;

    new-instance v0, Lcom/arlib/floatingsearchview/FloatingSearchView$11;

    invoke-direct {v0, p0}, Lcom/arlib/floatingsearchview/FloatingSearchView$11;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public setDividerColor(I)V
    .locals 1

    .line 900
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDividerColor:I

    .line 901
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mDivider:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 902
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public setHintTextColor(I)V
    .locals 1

    .line 887
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputHintColor:I

    .line 888
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    if-eqz v0, :cond_0

    .line 889
    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setHintTextColor(I)V

    :cond_0
    return-void
.end method

.method public setLeftActionIconColor(I)V
    .locals 1

    .line 738
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionIconColor:I

    .line 739
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-virtual {v0, p1}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;->setColor(I)V

    .line 740
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconBackArrow:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, p1}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    .line 741
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIconSearch:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, p1}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method public setLeftActionMode(I)V
    .locals 0

    .line 935
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionMode:I

    .line 936
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->refreshLeftIcon()V

    return-void
.end method

.method public setLeftMenuOpen(Z)V
    .locals 1

    .line 1026
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuOpen:Z

    .line 1027
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;->setProgress(F)V

    return-void
.end method

.method public setMenuIconProgress(F)V
    .locals 6

    .line 984
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuBtnDrawable:Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;

    invoke-virtual {v0, p1}, Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;->setProgress(F)V

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 986
    invoke-virtual {p0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->closeMenu(Z)V

    return-void

    :cond_0
    float-to-double v2, p1

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double p1, v2, v4

    if-nez p1, :cond_1

    .line 988
    invoke-virtual {p0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->openMenu(Z)V

    :cond_1
    return-void
.end method

.method public setMenuItemIconColor(I)V
    .locals 1

    .line 772
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mActionMenuItemColor:I

    .line 773
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mMenuView:Lcom/arlib/floatingsearchview/util/view/MenuView;

    if-eqz v0, :cond_0

    .line 774
    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->setActionIconColor(I)V

    :cond_0
    return-void
.end method

.method public setOnBindSuggestionCallback(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;)V
    .locals 1

    .line 1450
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnBindSuggestionCallback:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;

    .line 1451
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    if-eqz v0, :cond_0

    .line 1452
    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->setOnBindSuggestionCallback(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;)V

    :cond_0
    return-void
.end method

.method public setOnClearSearchActionListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;)V
    .locals 0

    .line 1737
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnClearSearchActionListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;

    return-void
.end method

.method public setOnFocusChangeListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnFocusChangeListener;)V
    .locals 0

    .line 1692
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mFocusChangeListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnFocusChangeListener;

    return-void
.end method

.method public setOnHomeActionClickListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;)V
    .locals 0

    .line 1715
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnHomeActionClickListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;

    return-void
.end method

.method public setOnLeftMenuClickListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;)V
    .locals 0

    .line 1705
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnMenuClickListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;

    return-void
.end method

.method public setOnMenuClickListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;)V
    .locals 0

    .line 751
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnMenuClickListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;

    return-void
.end method

.method public setOnMenuItemClickListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnMenuItemClickListener;)V
    .locals 0

    .line 1725
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mActionMenuItemListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnMenuItemClickListener;

    return-void
.end method

.method public setOnQueryChangeListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;)V
    .locals 0

    .line 1666
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQueryListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;

    return-void
.end method

.method public setOnSearchListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;)V
    .locals 0

    .line 1682
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;

    return-void
.end method

.method public setOnSuggestionsListHeightChanged(Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;)V
    .locals 0

    .line 1656
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mOnSuggestionsListHeightChanged:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;

    return-void
.end method

.method public setQueryTextColor(I)V
    .locals 1

    .line 864
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInputTextColor:I

    .line 865
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    if-eqz v0, :cond_0

    .line 866
    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setQueryTextSize(I)V
    .locals 1

    .line 876
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mQueryTextSize:I

    .line 877
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setTextSize(F)V

    return-void
.end method

.method public setSearchBarTitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 1197
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mTitleText:Ljava/lang/String;

    const/4 v0, 0x1

    .line 1198
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsTitleSet:Z

    .line 1199
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setSearchFocusable(Z)V
    .locals 1

    .line 1182
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setFocusable(Z)V

    .line 1183
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setFocusableInTouchMode(Z)V

    return-void
.end method

.method public setSearchFocused(Z)Z
    .locals 2

    if-nez p1, :cond_0

    .line 1239
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1241
    :goto_0
    iget-boolean v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsFocused:Z

    if-eq p1, v1, :cond_2

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSecHeightListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    if-nez v1, :cond_2

    .line 1242
    iget-boolean v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsSuggestionsSectionHeightSet:Z

    if-eqz v1, :cond_1

    .line 1243
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchFocusedInternal(Z)V

    return v0

    .line 1245
    :cond_1
    new-instance v1, Lcom/arlib/floatingsearchview/FloatingSearchView$12;

    invoke-direct {v1, p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$12;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    iput-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSecHeightListener:Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    :cond_2
    return v0
.end method

.method public setSearchHint(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1085
    :cond_0
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/arlib/floatingsearchview/R$string;->abc_search_hint:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchHint:Ljava/lang/String;

    .line 1086
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setSearchText(Ljava/lang/CharSequence;)V
    .locals 1

    const/4 v0, 0x0

    .line 1213
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mIsTitleSet:Z

    .line 1214
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setQueryText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setShowMoveUpSuggestion(Z)V
    .locals 0

    .line 1165
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mShowMoveUpSuggestion:Z

    .line 1166
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->refreshShowMoveUpSuggestion()V

    return-void
.end method

.method public setShowSearchKey(Z)V
    .locals 1

    .line 1097
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mShowSearchKey:Z

    if-eqz p1, :cond_0

    .line 1099
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setImeOptions(I)V

    return-void

    .line 1101
    :cond_0
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchInput:Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setImeOptions(I)V

    return-void
.end method

.method public setSuggestionRightIconColor(I)V
    .locals 1

    .line 913
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionRightIconColor:I

    .line 914
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    if-eqz v0, :cond_0

    .line 915
    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->setRightIconColor(I)V

    :cond_0
    return-void
.end method

.method public setSuggestionsAnimDuration(J)V
    .locals 0

    .line 855
    iput-wide p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionSectionAnimDuration:J

    return-void
.end method

.method public setSuggestionsTextColor(I)V
    .locals 1

    .line 842
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionTextColor:I

    .line 843
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSuggestionsAdapter:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    if-eqz v0, :cond_0

    .line 844
    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setViewTextColor(I)V
    .locals 0

    .line 823
    invoke-virtual {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSuggestionsTextColor(I)V

    .line 824
    invoke-virtual {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setQueryTextColor(I)V

    return-void
.end method

.method public showProgress()V
    .locals 3

    .line 1039
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftAction:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1040
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchProgress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setAlpha(F)V

    .line 1041
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchProgress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1042
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView;->mSearchProgress:Landroid/widget/ProgressBar;

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    const-string v2, "alpha"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public swapSuggestions(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1343
    invoke-direct {p0, p1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->swapSuggestions(Ljava/util/List;Z)V

    return-void
.end method
