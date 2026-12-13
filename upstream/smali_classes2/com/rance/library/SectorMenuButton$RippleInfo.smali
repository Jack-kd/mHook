.class Lcom/rance/library/SectorMenuButton$RippleInfo;
.super Ljava/lang/Object;
.source "SectorMenuButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rance/library/SectorMenuButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RippleInfo"
.end annotation


# instance fields
.field buttonIndex:I

.field pressX:F

.field pressY:F

.field rippleColor:I

.field rippleRadius:F


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x80000000

    .line 129
    iput v0, p0, Lcom/rance/library/SectorMenuButton$RippleInfo;->rippleColor:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/rance/library/SectorMenuButton-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton$RippleInfo;-><init>()V

    return-void
.end method
