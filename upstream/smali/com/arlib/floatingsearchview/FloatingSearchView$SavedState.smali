.class Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "FloatingSearchView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SavedState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private actionOverflowMenuColor:I

.field private backgroundColor:I

.field private clearBtnColor:I

.field private dimBackground:Z

.field private dismissFocusOnSuggestionItemClick:Z

.field private dismissOnOutsideClick:Z

.field private dismissOnSoftKeyboardDismiss:Z

.field private dividerColor:I

.field private isFocused:Z

.field private isTitleSet:Z

.field private leftActionMode:I

.field private leftIconColor:I

.field private menuId:I

.field private menuItemIconColor:I

.field private query:Ljava/lang/String;

.field private queryTextColor:I

.field private queryTextSize:I

.field private searchHint:Ljava/lang/String;

.field private searchHintTextColor:I

.field private showMoveSuggestionUpBtn:Z

.field private showSearchKey:Z

.field private suggestionTextSize:I

.field private suggestionUpBtnColor:I

.field private suggestions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;",
            ">;"
        }
    .end annotation
.end field

.field private suggestionsSectionAnimSuration:J

.field private suggestionsTextColor:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1995
    new-instance v0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState$1;

    invoke-direct {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState$1;-><init>()V

    sput-object v0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 5

    .line 1935
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 1903
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestions:Ljava/util/List;

    .line 1936
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;)V

    .line 1937
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->isFocused:Z

    .line 1938
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->query:Ljava/lang/String;

    .line 1939
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->queryTextSize:I

    .line 1940
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionTextSize:I

    .line 1941
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->searchHint:Ljava/lang/String;

    .line 1942
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissOnOutsideClick:Z

    .line 1943
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    goto :goto_2

    :cond_2
    move v0, v2

    :goto_2
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->showMoveSuggestionUpBtn:Z

    .line 1944
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_3

    move v0, v1

    goto :goto_3

    :cond_3
    move v0, v2

    :goto_3
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->showSearchKey:Z

    .line 1945
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_4

    move v0, v1

    goto :goto_4

    :cond_4
    move v0, v2

    :goto_4
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->isTitleSet:Z

    .line 1946
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->backgroundColor:I

    .line 1947
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionsTextColor:I

    .line 1948
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->queryTextColor:I

    .line 1949
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->searchHintTextColor:I

    .line 1950
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->actionOverflowMenuColor:I

    .line 1951
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->menuItemIconColor:I

    .line 1952
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->leftIconColor:I

    .line 1953
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->clearBtnColor:I

    .line 1954
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionUpBtnColor:I

    .line 1955
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dividerColor:I

    .line 1956
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->menuId:I

    .line 1957
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->leftActionMode:I

    .line 1958
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_5

    move v0, v1

    goto :goto_5

    :cond_5
    move v0, v2

    :goto_5
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dimBackground:Z

    .line 1959
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionsSectionAnimSuration:J

    .line 1960
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_6

    move v0, v1

    goto :goto_6

    :cond_6
    move v0, v2

    :goto_6
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissOnSoftKeyboardDismiss:Z

    .line 1961
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_7

    :cond_7
    move v1, v2

    :goto_7
    iput-boolean v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissFocusOnSuggestionItemClick:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/arlib/floatingsearchview/FloatingSearchView$1;)V
    .locals 0

    .line 1901
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
    .locals 0

    .line 1931
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    .line 1903
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestions:Ljava/util/List;

    return-void
.end method

.method static synthetic access$3400(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Ljava/util/List;
    .locals 0

    .line 1901
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$3402(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 1901
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestions:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$3500(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z
    .locals 0

    .line 1901
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->isFocused:Z

    return p0
.end method

.method static synthetic access$3502(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z
    .locals 0

    .line 1901
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->isFocused:Z

    return p1
.end method

.method static synthetic access$3600(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Ljava/lang/String;
    .locals 0

    .line 1901
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->query:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3602(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1901
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->query:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3700(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionTextSize:I

    return p0
.end method

.method static synthetic access$3702(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionTextSize:I

    return p1
.end method

.method static synthetic access$3800(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Ljava/lang/String;
    .locals 0

    .line 1901
    iget-object p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->searchHint:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3802(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1901
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->searchHint:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3900(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z
    .locals 0

    .line 1901
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissOnOutsideClick:Z

    return p0
.end method

.method static synthetic access$3902(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z
    .locals 0

    .line 1901
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissOnOutsideClick:Z

    return p1
.end method

.method static synthetic access$4000(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z
    .locals 0

    .line 1901
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->showMoveSuggestionUpBtn:Z

    return p0
.end method

.method static synthetic access$4002(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z
    .locals 0

    .line 1901
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->showMoveSuggestionUpBtn:Z

    return p1
.end method

.method static synthetic access$4100(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z
    .locals 0

    .line 1901
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->showSearchKey:Z

    return p0
.end method

.method static synthetic access$4102(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z
    .locals 0

    .line 1901
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->showSearchKey:Z

    return p1
.end method

.method static synthetic access$4200(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z
    .locals 0

    .line 1901
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->isTitleSet:Z

    return p0
.end method

.method static synthetic access$4202(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z
    .locals 0

    .line 1901
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->isTitleSet:Z

    return p1
.end method

.method static synthetic access$4300(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->backgroundColor:I

    return p0
.end method

.method static synthetic access$4302(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->backgroundColor:I

    return p1
.end method

.method static synthetic access$4400(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionsTextColor:I

    return p0
.end method

.method static synthetic access$4402(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionsTextColor:I

    return p1
.end method

.method static synthetic access$4500(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->queryTextColor:I

    return p0
.end method

.method static synthetic access$4502(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->queryTextColor:I

    return p1
.end method

.method static synthetic access$4600(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->searchHintTextColor:I

    return p0
.end method

.method static synthetic access$4602(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->searchHintTextColor:I

    return p1
.end method

.method static synthetic access$4700(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->actionOverflowMenuColor:I

    return p0
.end method

.method static synthetic access$4702(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->actionOverflowMenuColor:I

    return p1
.end method

.method static synthetic access$4800(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->menuItemIconColor:I

    return p0
.end method

.method static synthetic access$4802(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->menuItemIconColor:I

    return p1
.end method

.method static synthetic access$4900(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->leftIconColor:I

    return p0
.end method

.method static synthetic access$4902(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->leftIconColor:I

    return p1
.end method

.method static synthetic access$5000(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->clearBtnColor:I

    return p0
.end method

.method static synthetic access$5002(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->clearBtnColor:I

    return p1
.end method

.method static synthetic access$5100(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionUpBtnColor:I

    return p0
.end method

.method static synthetic access$5102(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionUpBtnColor:I

    return p1
.end method

.method static synthetic access$5200(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dividerColor:I

    return p0
.end method

.method static synthetic access$5202(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dividerColor:I

    return p1
.end method

.method static synthetic access$5300(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->menuId:I

    return p0
.end method

.method static synthetic access$5302(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->menuId:I

    return p1
.end method

.method static synthetic access$5400(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->leftActionMode:I

    return p0
.end method

.method static synthetic access$5402(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->leftActionMode:I

    return p1
.end method

.method static synthetic access$5500(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)I
    .locals 0

    .line 1901
    iget p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->queryTextSize:I

    return p0
.end method

.method static synthetic access$5502(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;I)I
    .locals 0

    .line 1901
    iput p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->queryTextSize:I

    return p1
.end method

.method static synthetic access$5600(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z
    .locals 0

    .line 1901
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dimBackground:Z

    return p0
.end method

.method static synthetic access$5602(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z
    .locals 0

    .line 1901
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dimBackground:Z

    return p1
.end method

.method static synthetic access$5700(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z
    .locals 0

    .line 1901
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissOnSoftKeyboardDismiss:Z

    return p0
.end method

.method static synthetic access$5702(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z
    .locals 0

    .line 1901
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissOnSoftKeyboardDismiss:Z

    return p1
.end method

.method static synthetic access$5800(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Z
    .locals 0

    .line 1901
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissFocusOnSuggestionItemClick:Z

    return p0
.end method

.method static synthetic access$5802(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;Z)Z
    .locals 0

    .line 1901
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissFocusOnSuggestionItemClick:Z

    return p1
.end method

.method static synthetic access$5900(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)J
    .locals 2

    .line 1901
    iget-wide v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionsSectionAnimSuration:J

    return-wide v0
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1966
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1967
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestions:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 1968
    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->isFocused:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1969
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->query:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1970
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->queryTextSize:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1971
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionTextSize:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1972
    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->searchHint:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1973
    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissOnOutsideClick:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1974
    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->showMoveSuggestionUpBtn:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1975
    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->showSearchKey:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1976
    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->isTitleSet:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1977
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->backgroundColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1978
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionsTextColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1979
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->queryTextColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1980
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->searchHintTextColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1981
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->actionOverflowMenuColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1982
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->menuItemIconColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1983
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->leftIconColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1984
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->clearBtnColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1985
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionUpBtnColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1986
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dividerColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1987
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->menuId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1988
    iget p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->leftActionMode:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1989
    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dimBackground:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1990
    iget-wide v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->suggestionsSectionAnimSuration:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1991
    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissOnSoftKeyboardDismiss:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1992
    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->dismissFocusOnSuggestionItemClick:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
