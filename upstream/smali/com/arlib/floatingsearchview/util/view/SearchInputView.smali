.class public Lcom/arlib/floatingsearchview/util/view/SearchInputView;
.super Landroid/widget/EditText;
.source "SearchInputView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardSearchKeyClickListener;,
        Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardDismissedListener;
    }
.end annotation


# instance fields
.field private mOnKeyListener:Landroid/view/View$OnKeyListener;

.field private mOnKeyboardDismissedListener:Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardDismissedListener;

.field private mSearchKeyListener:Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardSearchKeyClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance p1, Lcom/arlib/floatingsearchview/util/view/SearchInputView$1;

    invoke-direct {p1, p0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView$1;-><init>(Lcom/arlib/floatingsearchview/util/view/SearchInputView;)V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->mOnKeyListener:Landroid/view/View$OnKeyListener;

    .line 28
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 15
    new-instance p1, Lcom/arlib/floatingsearchview/util/view/SearchInputView$1;

    invoke-direct {p1, p0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView$1;-><init>(Lcom/arlib/floatingsearchview/util/view/SearchInputView;)V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->mOnKeyListener:Landroid/view/View$OnKeyListener;

    .line 33
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 15
    new-instance p1, Lcom/arlib/floatingsearchview/util/view/SearchInputView$1;

    invoke-direct {p1, p0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView$1;-><init>(Lcom/arlib/floatingsearchview/util/view/SearchInputView;)V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->mOnKeyListener:Landroid/view/View$OnKeyListener;

    .line 38
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/arlib/floatingsearchview/util/view/SearchInputView;)Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardSearchKeyClickListener;
    .locals 0

    .line 9
    iget-object p0, p0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->mSearchKeyListener:Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardSearchKeyClickListener;

    return-object p0
.end method

.method private init()V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->mOnKeyListener:Landroid/view/View$OnKeyListener;

    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method


# virtual methods
.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 47
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->mOnKeyboardDismissedListener:Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardDismissedListener;

    if-eqz v0, :cond_0

    .line 48
    invoke-interface {v0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardDismissedListener;->onKeyboardDismissed()V

    .line 50
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public setOnKeyboardDismissedListener(Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardDismissedListener;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->mOnKeyboardDismissedListener:Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardDismissedListener;

    return-void
.end method

.method public setOnSearchKeyListener(Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardSearchKeyClickListener;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->mSearchKeyListener:Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardSearchKeyClickListener;

    return-void
.end method
