.class Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;
.super Landroid/view/View$BaseSavedState;
.source "TCrossView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/other/TCrossView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CrossViewState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private flagState:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 322
    new-instance v0, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState$1;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState$1;-><init>()V

    sput-object v0, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 0

    .line 339
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 340
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;->flagState:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/tamsiree/rxui/view/other/TCrossView$1;)V
    .locals 0

    .line 321
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
    .locals 0

    .line 335
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;)I
    .locals 0

    .line 321
    iget p0, p0, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;->flagState:I

    return p0
.end method

.method static synthetic access$002(Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;I)I
    .locals 0

    .line 321
    iput p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;->flagState:I

    return p1
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 345
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 346
    iget p2, p0, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;->flagState:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
