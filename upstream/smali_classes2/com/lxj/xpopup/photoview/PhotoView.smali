.class public Lcom/lxj/xpopup/photoview/PhotoView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "PhotoView.java"


# instance fields
.field public attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

.field private pendingScaleType:Landroid/widget/ImageView$ScaleType;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, v0}, Lcom/lxj/xpopup/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, p2, v0}, Lcom/lxj/xpopup/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 47
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoView;->init()V

    return-void
.end method

.method private init()V
    .locals 1

    .line 51
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    .line 54
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-super {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->pendingScaleType:Landroid/widget/ImageView$ScaleType;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->pendingScaleType:Landroid/widget/ImageView$ScaleType;

    :cond_0
    return-void
.end method


# virtual methods
.method public getAttacher()Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    return-object v0
.end method

.method public getDisplayMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public getDisplayRect()Landroid/graphics/RectF;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v0

    return-object v0
.end method

.method public getImageMatrix()Landroid/graphics/Matrix;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    return-object v0
.end method

.method public getMaximumScale()F
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMaximumScale()F

    move-result v0

    return v0
.end method

.method public getMediumScale()F
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMediumScale()F

    move-result v0

    return v0
.end method

.method public getMinimumScale()F
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMinimumScale()F

    move-result v0

    return v0
.end method

.method public getScale()F
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    return-object v0
.end method

.method public getSuppMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getSuppMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public isZoomable()Z
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isZoomable()Z

    move-result v0

    return v0
.end method

.method public setAllowParentInterceptOnEdge(Z)V
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setAllowParentInterceptOnEdge(Z)V

    return-void
.end method

.method public setDisplayMatrix(Landroid/graphics/Matrix;)Z
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setDisplayMatrix(Landroid/graphics/Matrix;)Z

    move-result p1

    return p1
.end method

.method protected setFrame(IIII)Z
    .locals 0

    .line 129
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatImageView;->setFrame(IIII)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 131
    iget-object p2, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {p2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    :cond_0
    return p1
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 104
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 106
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    if-eqz p1, :cond_0

    .line 107
    invoke-virtual {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    :cond_0
    return-void
.end method

.method public setImageResource(I)V
    .locals 0

    .line 113
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 114
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    if-eqz p1, :cond_0

    .line 115
    invoke-virtual {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    :cond_0
    return-void
.end method

.method public setImageURI(Landroid/net/Uri;)V
    .locals 0

    .line 121
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageURI(Landroid/net/Uri;)V

    .line 122
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    if-eqz p1, :cond_0

    .line 123
    invoke-virtual {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    :cond_0
    return-void
.end method

.method public setMaximumScale(F)V
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setMaximumScale(F)V

    return-void
.end method

.method public setMediumScale(F)V
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setMediumScale(F)V

    return-void
.end method

.method public setMinimumScale(F)V
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setMinimumScale(F)V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public setOnMatrixChangeListener(Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;)V
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnMatrixChangeListener(Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;)V

    return-void
.end method

.method public setOnOutsidePhotoTapListener(Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;)V
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnOutsidePhotoTapListener(Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;)V

    return-void
.end method

.method public setOnPhotoTapListener(Lcom/lxj/xpopup/photoview/OnPhotoTapListener;)V
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnPhotoTapListener(Lcom/lxj/xpopup/photoview/OnPhotoTapListener;)V

    return-void
.end method

.method public setOnScaleChangeListener(Lcom/lxj/xpopup/photoview/OnScaleChangedListener;)V
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnScaleChangeListener(Lcom/lxj/xpopup/photoview/OnScaleChangedListener;)V

    return-void
.end method

.method public setOnSingleFlingListener(Lcom/lxj/xpopup/photoview/OnSingleFlingListener;)V
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnSingleFlingListener(Lcom/lxj/xpopup/photoview/OnSingleFlingListener;)V

    return-void
.end method

.method public setOnViewDragListener(Lcom/lxj/xpopup/photoview/OnViewDragListener;)V
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnViewDragListener(Lcom/lxj/xpopup/photoview/OnViewDragListener;)V

    return-void
.end method

.method public setOnViewTapListener(Lcom/lxj/xpopup/photoview/OnViewTapListener;)V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setOnViewTapListener(Lcom/lxj/xpopup/photoview/OnViewTapListener;)V

    return-void
.end method

.method public setRotationBy(F)V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setRotationBy(F)V

    return-void
.end method

.method public setRotationTo(F)V
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setRotationTo(F)V

    return-void
.end method

.method public setScale(F)V
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(F)V

    return-void
.end method

.method public setScale(FFFZ)V
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V

    return-void
.end method

.method public setScale(FZ)V
    .locals 1

    .line 233
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FZ)V

    return-void
.end method

.method public setScaleLevels(FFF)V
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1, p2, p3}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScaleLevels(FFF)V

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    if-nez v0, :cond_0

    .line 96
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoView;->pendingScaleType:Landroid/widget/ImageView$ScaleType;

    return-void

    .line 98
    :cond_0
    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method

.method public setSuppMatrix(Landroid/graphics/Matrix;)Z
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setDisplayMatrix(Landroid/graphics/Matrix;)Z

    move-result p1

    return p1
.end method

.method public setZoomTransitionDuration(I)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setZoomTransitionDuration(I)V

    return-void
.end method

.method public setZoomable(Z)V
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoView;->attacher:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setZoomable(Z)V

    return-void
.end method
