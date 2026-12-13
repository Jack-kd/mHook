.class Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "InkPageIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;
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
            "Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field currentPage:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 572
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState$1;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState$1;-><init>()V

    sput-object v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 0

    .line 590
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 591
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;->currentPage:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$1;)V
    .locals 0

    .line 571
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
    .locals 0

    .line 586
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 596
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 597
    iget p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;->currentPage:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
