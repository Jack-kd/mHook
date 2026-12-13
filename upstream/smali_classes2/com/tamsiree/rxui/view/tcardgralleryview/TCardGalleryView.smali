.class public Lcom/tamsiree/rxui/view/tcardgralleryview/TCardGalleryView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "TCardGalleryView.java"


# static fields
.field private static final FLING_MAX_VELOCITY:I = 0x1f40

.field private static final FLING_SCALE_DOWN_FACTOR:F = 0.5f


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private solveVelocity(I)I
    .locals 1

    if-lez p1, :cond_0

    const/16 v0, 0x1f40

    .line 39
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1

    :cond_0
    const/16 v0, -0x1f40

    .line 41
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method public fling(II)Z
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/tcardgralleryview/TCardGalleryView;->solveVelocity(I)I

    move-result p1

    .line 33
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/tcardgralleryview/TCardGalleryView;->solveVelocity(I)I

    move-result p2

    .line 34
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    move-result p1

    return p1
.end method
