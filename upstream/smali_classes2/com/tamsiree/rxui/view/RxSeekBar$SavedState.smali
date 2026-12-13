.class Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "RxSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SavedState"
.end annotation


# instance fields
.field private cellsCount:I

.field private currSelectedMax:F

.field private currSelectedMin:F

.field private maxValue:F

.field private minValue:F

.field private reserveValue:F

.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeekBar;


# direct methods
.method private constructor <init>(Lcom/tamsiree/rxui/view/RxSeekBar;Landroid/os/Parcel;)V
    .locals 0

    .line 1008
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    .line 1009
    invoke-direct {p0, p2}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 1010
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->minValue:F

    .line 1011
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->maxValue:F

    .line 1012
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->reserveValue:F

    .line 1013
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->cellsCount:I

    .line 1014
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->currSelectedMin:F

    .line 1015
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->currSelectedMax:F

    return-void
.end method

.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeekBar;Landroid/os/Parcelable;)V
    .locals 0

    .line 1004
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    .line 1005
    invoke-direct {p0, p2}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F
    .locals 0

    .line 996
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->minValue:F

    return p0
.end method

.method static synthetic access$2402(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F
    .locals 0

    .line 996
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->minValue:F

    return p1
.end method

.method static synthetic access$2500(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F
    .locals 0

    .line 996
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->maxValue:F

    return p0
.end method

.method static synthetic access$2502(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F
    .locals 0

    .line 996
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->maxValue:F

    return p1
.end method

.method static synthetic access$2600(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F
    .locals 0

    .line 996
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->reserveValue:F

    return p0
.end method

.method static synthetic access$2602(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F
    .locals 0

    .line 996
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->reserveValue:F

    return p1
.end method

.method static synthetic access$2700(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)I
    .locals 0

    .line 996
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->cellsCount:I

    return p0
.end method

.method static synthetic access$2702(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;I)I
    .locals 0

    .line 996
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->cellsCount:I

    return p1
.end method

.method static synthetic access$2800(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F
    .locals 0

    .line 996
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->currSelectedMin:F

    return p0
.end method

.method static synthetic access$2802(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F
    .locals 0

    .line 996
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->currSelectedMin:F

    return p1
.end method

.method static synthetic access$2900(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F
    .locals 0

    .line 996
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->currSelectedMax:F

    return p0
.end method

.method static synthetic access$2902(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F
    .locals 0

    .line 996
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->currSelectedMax:F

    return p1
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1020
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1021
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->minValue:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1022
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->maxValue:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1023
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->reserveValue:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1024
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->cellsCount:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1025
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->currSelectedMin:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1026
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->currSelectedMax:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method
