.class public Lcn/mhook/fragment/GridSpacingDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "GridSpacingDecoration.java"


# instance fields
.field private final spacing:I

.field private final spanCount:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 15
    iput p1, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spanCount:I

    .line 16
    iput p2, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spacing:I

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 2

    .line 22
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    .line 23
    iget p3, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spanCount:I

    rem-int p4, p2, p3

    .line 24
    iget v0, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spacing:I

    mul-int v1, p4, v0

    div-int/2addr v1, p3

    sub-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->left:I

    add-int/lit8 p4, p4, 0x1

    .line 25
    iget p3, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spacing:I

    mul-int/2addr p4, p3

    iget p3, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spanCount:I

    div-int/2addr p4, p3

    iput p4, p1, Landroid/graphics/Rect;->right:I

    .line 26
    iget p3, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spanCount:I

    if-ge p2, p3, :cond_0

    .line 27
    iget p2, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spacing:I

    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 29
    :cond_0
    iget p2, p0, Lcn/mhook/fragment/GridSpacingDecoration;->spacing:I

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method
