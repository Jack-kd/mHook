.class public Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
.super Landroid/view/View;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$DefaultOnStateChangedListener;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$DefaultOnImageEventListener;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$DefaultOnAnimationEventListener;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnStateChangedListener;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;,
        Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;
    }
.end annotation


# static fields
.field public static final EASE_IN_OUT_QUAD:I = 0x2

.field public static final EASE_OUT_QUAD:I = 0x1

.field private static final MESSAGE_LONG_CLICK:I = 0x1

.field public static final ORIENTATION_0:I = 0x0

.field public static final ORIENTATION_180:I = 0xb4

.field public static final ORIENTATION_270:I = 0x10e

.field public static final ORIENTATION_90:I = 0x5a

.field public static final ORIENTATION_USE_EXIF:I = -0x1

.field public static final ORIGIN_ANIM:I = 0x1

.field public static final ORIGIN_DOUBLE_TAP_ZOOM:I = 0x4

.field public static final ORIGIN_FLING:I = 0x3

.field public static final ORIGIN_TOUCH:I = 0x2

.field public static final PAN_LIMIT_CENTER:I = 0x3

.field public static final PAN_LIMIT_INSIDE:I = 0x1

.field public static final PAN_LIMIT_OUTSIDE:I = 0x2

.field public static final SCALE_TYPE_CENTER_CROP:I = 0x2

.field public static final SCALE_TYPE_CENTER_INSIDE:I = 0x1

.field public static final SCALE_TYPE_CUSTOM:I = 0x3

.field private static final TAG:Ljava/lang/String; = "RxScaleImageView"

.field public static TILE_SIZE_AUTO:I = 0x0

.field private static final VALID_EASING_STYLES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALID_ORIENTATIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALID_PAN_LIMITS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALID_SCALE_TYPES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALID_ZOOM_STYLES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final ZOOM_FOCUS_CENTER:I = 0x2

.field public static final ZOOM_FOCUS_CENTER_IMMEDIATE:I = 0x3

.field public static final ZOOM_FOCUS_FIXED:I = 0x1


# instance fields
.field private anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

.field private bitmap:Landroid/graphics/Bitmap;

.field private bitmapDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageDecoder;",
            ">;"
        }
    .end annotation
.end field

.field private bitmapIsCached:Z

.field private bitmapIsPreview:Z

.field private bitmapPaint:Landroid/graphics/Paint;

.field private debug:Z

.field private debugPaint:Landroid/graphics/Paint;

.field private decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

.field private final decoderLock:Ljava/lang/Object;

.field private density:F

.field private detector:Landroid/view/GestureDetector;

.field private doubleTapZoomDuration:I

.field private doubleTapZoomScale:F

.field private doubleTapZoomStyle:I

.field private dstArray:[F

.field private fullImageSampleSize:I

.field private handler:Landroid/os/Handler;

.field private imageLoadedSent:Z

.field private isPanning:Z

.field private isQuickScaling:Z

.field private isZooming:Z

.field private matrix:Landroid/graphics/Matrix;

.field private maxScale:F

.field private maxTileHeight:I

.field private maxTileWidth:I

.field private maxTouchCount:I

.field private minScale:F

.field private minimumScaleType:I

.field private minimumTileDpi:I

.field private onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

.field private onLongClickListener:Landroid/view/View$OnLongClickListener;

.field private onStateChangedListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnStateChangedListener;

.field private orientation:I

.field private pRegion:Landroid/graphics/Rect;

.field private panEnabled:Z

.field private panLimit:I

.field private parallelLoadingEnabled:Z

.field private pendingScale:Ljava/lang/Float;

.field private quickScaleEnabled:Z

.field private quickScaleLastDistance:F

.field private quickScaleMoved:Z

.field private quickScaleSCenter:Landroid/graphics/PointF;

.field private final quickScaleThreshold:F

.field private quickScaleVLastPoint:Landroid/graphics/PointF;

.field private quickScaleVStart:Landroid/graphics/PointF;

.field private readySent:Z

.field private regionDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;",
            ">;"
        }
    .end annotation
.end field

.field private sHeight:I

.field private sOrientation:I

.field private sPendingCenter:Landroid/graphics/PointF;

.field private sRect:Landroid/graphics/RectF;

.field private sRegion:Landroid/graphics/Rect;

.field private sRequestedCenter:Landroid/graphics/PointF;

.field private sWidth:I

.field private satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

.field private scale:F

.field private scaleStart:F

.field private srcArray:[F

.field private tileBgPaint:Landroid/graphics/Paint;

.field private tileMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;",
            ">;>;"
        }
    .end annotation
.end field

.field private uri:Landroid/net/Uri;

.field private vCenterStart:Landroid/graphics/PointF;

.field private vDistStart:F

.field private vTranslate:Landroid/graphics/PointF;

.field private vTranslateBefore:Landroid/graphics/PointF;

.field private vTranslateStart:Landroid/graphics/PointF;

.field private zoomEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const/4 v0, 0x5

    .line 166
    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v2, 0x5a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    .line 167
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 166
    aput-object v2, v0, v3

    const/16 v2, 0xb4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x2

    .line 167
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 166
    aput-object v2, v0, v5

    const/16 v2, 0x10e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v7, 0x3

    .line 167
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 166
    aput-object v2, v0, v7

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v9, 0x4

    aput-object v2, v0, v9

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;

    .line 167
    new-array v0, v7, [Ljava/lang/Integer;

    aput-object v4, v0, v1

    aput-object v6, v0, v3

    aput-object v8, v0, v5

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_ZOOM_STYLES:Ljava/util/List;

    .line 168
    new-array v0, v5, [Ljava/lang/Integer;

    aput-object v6, v0, v1

    aput-object v4, v0, v3

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_EASING_STYLES:Ljava/util/List;

    .line 169
    new-array v0, v7, [Ljava/lang/Integer;

    aput-object v4, v0, v1

    aput-object v6, v0, v3

    aput-object v8, v0, v5

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_PAN_LIMITS:Ljava/util/List;

    .line 170
    new-array v0, v7, [Ljava/lang/Integer;

    aput-object v6, v0, v1

    aput-object v4, v0, v3

    aput-object v8, v0, v5

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_SCALE_TYPES:Ljava/util/List;

    const v0, 0x7fffffff

    .line 173
    sput v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TILE_SIZE_AUTO:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 336
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 285
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 174
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoderLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 192
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->orientation:I

    const/high16 v1, 0x40000000    # 2.0f

    .line 194
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxScale:F

    const/4 v1, -0x1

    .line 196
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minimumTileDpi:I

    const/4 v1, 0x1

    .line 198
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panLimit:I

    .line 200
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minimumScaleType:I

    .line 201
    sget v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TILE_SIZE_AUTO:I

    iput v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileWidth:I

    .line 202
    iput v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileHeight:I

    .line 206
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    .line 207
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->zoomEnabled:Z

    .line 208
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleEnabled:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 210
    iput v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomScale:F

    .line 211
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomStyle:I

    const/16 v2, 0x1f4

    .line 212
    iput v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomDuration:I

    .line 229
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale()F

    move-result v2

    iput v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale:F

    .line 244
    new-instance v2, Lcom/tamsiree/rxui/view/scaleimage/decoder/CompatDecoderFactory;

    const-class v3, Lcom/tamsiree/rxui/view/scaleimage/decoder/SkiaImageDecoder;

    invoke-direct {v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    .line 245
    new-instance v2, Lcom/tamsiree/rxui/view/scaleimage/decoder/CompatDecoderFactory;

    const-class v3, Lcom/tamsiree/rxui/view/scaleimage/decoder/SkiaImageRegionDecoder;

    invoke-direct {v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->regionDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    const/16 v2, 0x8

    .line 277
    new-array v3, v2, [F

    iput-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->srcArray:[F

    .line 278
    new-array v2, v2, [F

    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->dstArray:[F

    .line 286
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    iput v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->density:F

    const/16 v2, 0xa0

    .line 287
    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMinimumDpi(I)V

    .line 288
    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setDoubleTapZoomDpi(I)V

    .line 289
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setGestureDetector(Landroid/content/Context;)V

    .line 290
    new-instance v2, Landroid/os/Handler;

    new-instance v3, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)V

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->handler:Landroid/os/Handler;

    if-eqz p2, :cond_6

    .line 304
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView:[I

    invoke-virtual {v2, p2, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 305
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_assetName:I

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 306
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_assetName:I

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 307
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 308
    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->asset(Ljava/lang/String;)Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object v2

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->tilingEnabled()Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V

    .line 311
    :cond_0
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_src:I

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 312
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_src:I

    invoke-virtual {p2, v2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-lez v2, :cond_1

    .line 314
    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->newImageResource(I)Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object v2

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->tilingEnabled()Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V

    .line 317
    :cond_1
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_panEnabled:I

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 318
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_panEnabled:I

    invoke-virtual {p2, v2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setPanEnabled(Z)V

    .line 320
    :cond_2
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_zoomEnabled:I

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 321
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_zoomEnabled:I

    invoke-virtual {p2, v2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setZoomEnabled(Z)V

    .line 323
    :cond_3
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_quickScaleEnabled:I

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 324
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_quickScaleEnabled:I

    invoke-virtual {p2, v2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setQuickScaleEnabled(Z)V

    .line 326
    :cond_4
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_tileBackgroundColor:I

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 327
    sget v2, Lcom/tamsiree/rxui/R$styleable;->RxScaleImageView_tileBackgroundColor:I

    invoke-static {v0, v0, v0, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p2, v2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setTileBackgroundColor(I)V

    .line 329
    :cond_5
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 332
    :cond_6
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-static {v1, p2, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleThreshold:F

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/view/View$OnLongClickListener;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onLongClickListener:Landroid/view/View$OnLongClickListener;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)F
    .locals 0

    .line 83
    iget p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    return p0
.end method

.method static synthetic access$102(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;I)I
    .locals 0

    .line 83
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    return p1
.end method

.method static synthetic access$1400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z
    .locals 0

    .line 83
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->zoomEnabled:Z

    return p0
.end method

.method static synthetic access$1500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setGestureDetector(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z
    .locals 0

    .line 83
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleEnabled:Z

    return p0
.end method

.method static synthetic access$1700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$1802(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$1902(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;F)F
    .locals 0

    .line 83
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    return p1
.end method

.method static synthetic access$2002(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Z)Z
    .locals 0

    .line 83
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isQuickScaling:Z

    return p1
.end method

.method static synthetic access$201(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 83
    invoke-super {p0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method static synthetic access$2102(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;F)F
    .locals 0

    .line 83
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleLastDistance:F

    return p1
.end method

.method static synthetic access$2200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$2202(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$2302(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$2402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$2502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Z)Z
    .locals 0

    .line 83
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleMoved:Z

    return p1
.end method

.method static synthetic access$2600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-void
.end method

.method static synthetic access$301(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 83
    invoke-super {p0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method static synthetic access$5200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$5300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Ljava/lang/String;)I
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getExifOrientation(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$5400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/Rect;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRegion:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$5500()Ljava/lang/String;
    .locals 1

    .line 83
    sget-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;III)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onTilesInited(Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;III)V

    return-void
.end method

.method static synthetic access$5700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    return-object p0
.end method

.method static synthetic access$5800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Ljava/lang/Object;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoderLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$5900(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fileSRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    return-void
.end method

.method static synthetic access$600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z
    .locals 0

    .line 83
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    return p0
.end method

.method static synthetic access$6000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onTileLoaded()V

    return-void
.end method

.method static synthetic access$6100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onPreviewLoaded(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$6200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/Bitmap;IZ)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V

    return-void
.end method

.method static synthetic access$6300()Ljava/util/List;
    .locals 1

    .line 83
    sget-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_EASING_STYLES:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    return-object p0
.end method

.method static synthetic access$6402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    return-object p1
.end method

.method static synthetic access$6500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;F)F
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->limitedScale(F)F

    move-result p0

    return p0
.end method

.method static synthetic access$6600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->limitedSCenter(FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;ZLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(ZLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)V

    return-void
.end method

.method static synthetic access$700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z
    .locals 0

    .line 83
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->readySent:Z

    return p0
.end method

.method static synthetic access$800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$900(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z
    .locals 0

    .line 83
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    return p0
.end method

.method static synthetic access$902(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Z)Z
    .locals 0

    .line 83
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    return p1
.end method

.method private calculateInSampleSize(F)I
    .locals 3

    .line 1332
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minimumTileDpi:I

    if-lez v0, :cond_0

    .line 1333
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 1334
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    .line 1335
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minimumTileDpi:I

    int-to-float v0, v0

    div-float/2addr v0, v1

    mul-float/2addr p1, v0

    .line 1338
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    .line 1339
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int p1, v1

    if-eqz v0, :cond_6

    if-nez p1, :cond_1

    goto :goto_2

    .line 1347
    :cond_1
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, p1, :cond_3

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v1

    if-le v1, v0, :cond_2

    goto :goto_0

    :cond_2
    move p1, v2

    goto :goto_1

    .line 1349
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v1

    int-to-float v1, v1

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 1350
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v1

    int-to-float v1, v1

    int-to-float v0, v0

    div-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ge p1, v0, :cond_4

    goto :goto_1

    :cond_4
    move p1, v0

    :goto_1
    mul-int/lit8 v0, v2, 0x2

    if-ge v0, p1, :cond_5

    move v2, v0

    goto :goto_1

    :cond_5
    return v2

    :cond_6
    :goto_2
    const/16 p1, 0x20

    return p1
.end method

.method private checkImageLoaded()Z
    .locals 2

    .line 1179
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isBaseLayerReady()Z

    move-result v0

    .line 1180
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->imageLoadedSent:Z

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 1181
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->preDraw()V

    const/4 v1, 0x1

    .line 1182
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->imageLoadedSent:Z

    .line 1183
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageLoaded()V

    .line 1184
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    if-eqz v1, :cond_0

    .line 1185
    invoke-interface {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onImageLoaded()V

    :cond_0
    return v0
.end method

.method private checkReady()Z
    .locals 3

    .line 1162
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v0

    if-lez v0, :cond_1

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isBaseLayerReady()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1163
    :goto_0
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->readySent:Z

    if-nez v2, :cond_2

    if-eqz v0, :cond_2

    .line 1164
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->preDraw()V

    .line 1165
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->readySent:Z

    .line 1166
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onReady()V

    .line 1167
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    if-eqz v1, :cond_2

    .line 1168
    invoke-interface {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onReady()V

    :cond_2
    return v0
.end method

.method private createPaints()V
    .locals 2

    .line 1195
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 1196
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 1197
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1198
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1199
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1201
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug:Z

    if-eqz v0, :cond_1

    .line 1202
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x41900000    # 18.0f

    .line 1203
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1204
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    const v1, -0xff01

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1205
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_1
    return-void
.end method

.method private varargs debug(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 2022
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug:Z

    if-eqz v0, :cond_0

    .line 2023
    sget-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private distance(FFFF)F
    .locals 0

    sub-float/2addr p1, p2

    sub-float/2addr p3, p4

    mul-float/2addr p1, p1

    mul-float/2addr p3, p3

    add-float/2addr p1, p3

    float-to-double p1, p1

    .line 1776
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method private doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 12

    .line 903
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    const/4 v1, 0x2

    if-nez v0, :cond_1

    .line 904
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    if-eqz v0, :cond_0

    .line 906
    iget v0, v0, Landroid/graphics/PointF;->x:F

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 907
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iput v0, p1, Landroid/graphics/PointF;->y:F

    goto :goto_0

    .line 910
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v0

    div-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 911
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v0

    div-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 914
    :cond_1
    :goto_0
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxScale:F

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomScale:F

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 915
    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    float-to-double v2, v2

    float-to-double v4, v0

    const-wide v6, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v4, v6

    cmpg-double v2, v2, v4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gtz v2, :cond_2

    move v2, v3

    goto :goto_1

    :cond_2
    move v2, v4

    :goto_1
    if-eqz v2, :cond_3

    goto :goto_2

    .line 916
    :cond_3
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale()F

    move-result v0

    :goto_2
    move v7, v0

    .line 917
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomStyle:I

    const/4 v5, 0x3

    if-ne v0, v5, :cond_5

    .line 918
    invoke-virtual {p0, v7, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setScaleAndCenter(FLandroid/graphics/PointF;)V

    :cond_4
    move-object v6, p0

    goto :goto_4

    :cond_5
    const/4 v11, 0x4

    if-eq v0, v1, :cond_7

    if-eqz v2, :cond_7

    .line 919
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    if-nez v1, :cond_6

    goto :goto_3

    :cond_6
    if-ne v0, v3, :cond_4

    .line 922
    new-instance v5, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    const/4 v10, 0x0

    move-object v6, p0

    move-object v8, p1

    move-object v9, p2

    invoke-direct/range {v5 .. v10}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    invoke-virtual {v5, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->withInterruptible(Z)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    iget p2, v6, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomDuration:I

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->withDuration(J)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    invoke-static {p1, v11}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->access$1300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;I)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->start()V

    goto :goto_4

    :cond_7
    :goto_3
    move-object v6, p0

    move-object v8, p1

    .line 920
    new-instance p1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    const/4 p2, 0x0

    invoke-direct {p1, p0, v7, v8, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    invoke-virtual {p1, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->withInterruptible(Z)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    iget p2, v6, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomDuration:I

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->withDuration(J)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    invoke-static {p1, v11}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->access$1300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;I)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->start()V

    .line 924
    :goto_4
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    return-void
.end method

.method private ease(IJFFJ)F
    .locals 8

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    move-object v1, p0

    move-wide v2, p2

    move v4, p4

    move v5, p5

    move-wide v6, p6

    .line 1976
    invoke-direct/range {v1 .. v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->easeInOutQuad(JFFJ)F

    move-result p1

    return p1

    .line 1980
    :cond_0
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Unexpected easing type: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    move-object p1, p0

    .line 1978
    invoke-direct/range {p1 .. p7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->easeOutQuad(JFFJ)F

    move-result p2

    return p2
.end method

.method private easeInOutQuad(JFFJ)F
    .locals 0

    long-to-float p1, p1

    long-to-float p2, p5

    const/high16 p5, 0x40000000    # 2.0f

    div-float/2addr p2, p5

    div-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p6, p1, p2

    if-gez p6, :cond_0

    div-float/2addr p4, p5

    mul-float/2addr p4, p1

    :goto_0
    mul-float/2addr p4, p1

    add-float/2addr p4, p3

    return p4

    :cond_0
    sub-float/2addr p1, p2

    neg-float p4, p4

    div-float/2addr p4, p5

    sub-float p5, p1, p5

    mul-float/2addr p1, p5

    sub-float/2addr p1, p2

    goto :goto_0
.end method

.method private easeOutQuad(JFFJ)F
    .locals 0

    long-to-float p1, p1

    long-to-float p2, p5

    div-float/2addr p1, p2

    neg-float p2, p4

    mul-float/2addr p2, p1

    const/high16 p4, 0x40000000    # 2.0f

    sub-float/2addr p1, p4

    mul-float/2addr p2, p1

    add-float/2addr p2, p3

    return p2
.end method

.method private execute(Landroid/os/AsyncTask;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/AsyncTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "*>;)V"
        }
    .end annotation

    .line 1650
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->parallelLoadingEnabled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1652
    :try_start_0
    const-class v0, Landroid/os/AsyncTask;

    const-string v2, "THREAD_POOL_EXECUTOR"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x0

    .line 1653
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    .line 1654
    const-class v3, Landroid/os/AsyncTask;

    const-string v4, "executeOnExecutor"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/util/concurrent/Executor;

    aput-object v6, v5, v1

    const-class v6, [Ljava/lang/Object;

    const/4 v7, 0x1

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1655
    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1658
    sget-object v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    const-string v3, "Failed to execute AsyncTask on thread pool executor, falling back to single threaded executor"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1661
    :cond_0
    new-array v0, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private fileSRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 4

    .line 1747
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    if-nez v0, :cond_0

    .line 1748
    invoke-virtual {p2, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    return-void

    .line 1749
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_1

    .line 1750
    iget v0, p1, Landroid/graphics/Rect;->top:I

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    iget v2, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v2

    iget v2, p1, Landroid/graphics/Rect;->bottom:I

    iget v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    iget p1, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, p1

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    return-void

    .line 1751
    :cond_1
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0xb4

    if-ne v0, v1, :cond_2

    .line 1752
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    iget v1, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    iget v2, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    iget v3, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, p1

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    return-void

    .line 1754
    :cond_2
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v1

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    iget p1, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private fitToBounds(Z)V
    .locals 5

    .line 1426
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1428
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1430
    :goto_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    if-nez v2, :cond_1

    .line 1431
    new-instance v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v4, 0x0

    invoke-direct {v2, v1, v3, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    .line 1433
    :cond_1
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-static {v1, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;F)F

    .line 1434
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {v1, v2}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 1435
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-direct {p0, p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(ZLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)V

    .line 1436
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 1437
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    if-eqz v0, :cond_2

    .line 1439
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0, v0, v1, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateForSCenter(FFF)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    :cond_2
    return-void
.end method

.method private fitToBounds(ZLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)V
    .locals 11

    .line 1375
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panLimit:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    move p1, v1

    .line 1379
    :cond_0
    invoke-static {p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v0

    .line 1380
    invoke-static {p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)F

    move-result v3

    invoke-direct {p0, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->limitedScale(F)F

    move-result v3

    .line 1381
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    .line 1382
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v3

    .line 1384
    iget v6, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panLimit:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1385
    iget v6, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v8

    div-int/2addr v8, v2

    int-to-float v8, v8

    sub-float/2addr v8, v4

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->x:F

    .line 1386
    iget v6, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v8

    div-int/2addr v8, v2

    int-to-float v8, v8

    sub-float/2addr v8, v5

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->y:F

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 1388
    iget v6, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v4

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->x:F

    .line 1389
    iget v6, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v5

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->y:F

    goto :goto_0

    .line 1391
    :cond_2
    iget v6, v0, Landroid/graphics/PointF;->x:F

    neg-float v8, v4

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->x:F

    .line 1392
    iget v6, v0, Landroid/graphics/PointF;->y:F

    neg-float v8, v5

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Landroid/graphics/PointF;->y:F

    .line 1396
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v6

    const/high16 v8, 0x3f000000    # 0.5f

    if-gtz v6, :cond_4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingRight()I

    move-result v6

    if-lez v6, :cond_3

    goto :goto_1

    :cond_3
    move v6, v8

    goto :goto_2

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v9

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingRight()I

    move-result v10

    add-int/2addr v9, v10

    int-to-float v9, v9

    div-float/2addr v6, v9

    .line 1397
    :goto_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v9

    if-gtz v9, :cond_5

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingBottom()I

    move-result v9

    if-lez v9, :cond_6

    :cond_5
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v9

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingBottom()I

    move-result v10

    add-int/2addr v9, v10

    int-to-float v9, v9

    div-float/2addr v8, v9

    .line 1401
    :cond_6
    iget v9, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panLimit:I

    if-ne v9, v7, :cond_7

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result v7

    if-eqz v7, :cond_7

    .line 1402
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result p1

    div-int/2addr p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    .line 1403
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v4

    div-int/2addr v4, v2

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_3

    :cond_7
    if-eqz p1, :cond_8

    .line 1405
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p1, v4

    mul-float/2addr p1, v6

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 1406
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v5

    mul-float/2addr v2, v8

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_4

    .line 1408
    :cond_8
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    .line 1409
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_3
    int-to-float v1, v1

    .line 1412
    :goto_4
    iget v2, v0, Landroid/graphics/PointF;->x:F

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/PointF;->x:F

    .line 1413
    iget p1, v0, Landroid/graphics/PointF;->y:F

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/PointF;->y:F

    .line 1415
    invoke-static {p2, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;F)F

    return-void
.end method

.method private getExifOrientation(Landroid/content/Context;Ljava/lang/String;)I
    .locals 11

    const-string v0, "Unsupported orientation: "

    const-string v1, "Unsupported EXIF orientation: "

    .line 1605
    const-string v2, "content"

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    const/4 v1, 0x0

    .line 1608
    :try_start_0
    new-array v7, v3, [Ljava/lang/String;

    const-string v2, "orientation"

    aput-object v2, v7, v4

    .line 1609
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1611
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1612
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    .line 1613
    sget-object p2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    move v4, p1

    goto :goto_0

    .line 1616
    :cond_0
    sget-object p2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    if-eqz v1, :cond_9

    .line 1624
    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_2

    .line 1621
    :catch_0
    :try_start_1
    sget-object p1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    const-string p2, "Could not get orientation of image from media store"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_9

    goto :goto_1

    :goto_2
    if-eqz v1, :cond_2

    .line 1624
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 1626
    :cond_2
    throw p1

    .line 1627
    :cond_3
    const-string p1, "file:///"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "file:///android_asset/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1629
    :try_start_2
    new-instance v0, Landroid/media/ExifInterface;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v3

    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    .line 1630
    const-string p1, "Orientation"

    invoke-virtual {v0, p1, v3}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v3, :cond_8

    if-nez p1, :cond_4

    goto :goto_3

    :cond_4
    const/4 p2, 0x6

    if-ne p1, p2, :cond_5

    const/16 p1, 0x5a

    return p1

    :cond_5
    const/4 p2, 0x3

    if-ne p1, p2, :cond_6

    const/16 p1, 0xb4

    return p1

    :cond_6
    const/16 p2, 0x8

    if-ne p1, p2, :cond_7

    const/16 p1, 0x10e

    return p1

    .line 1640
    :cond_7
    sget-object p2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :cond_8
    :goto_3
    return v4

    .line 1643
    :catch_1
    sget-object p1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    const-string p2, "Could not get EXIF orientation of image"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_4
    return v4
.end method

.method private getMaxBitmapDimensions(Landroid/graphics/Canvas;)Landroid/graphics/Point;
    .locals 6

    const/16 v0, 0x800

    .line 1705
    :try_start_0
    const-class v1, Landroid/graphics/Canvas;

    const-string v2, "getMaximumBitmapWidth"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1706
    :try_start_1
    const-class v2, Landroid/graphics/Canvas;

    const-string v4, "getMaximumBitmapHeight"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move v1, v0

    .line 1711
    :catch_1
    :goto_0
    new-instance p1, Landroid/graphics/Point;

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileWidth:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileHeight:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {p1, v1, v0}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method

.method private getRequiredRotation()I
    .locals 2

    .line 1763
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->orientation:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 1764
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sOrientation:I

    :cond_0
    return v0
.end method

.method private declared-synchronized initialiseBaseLayer(Landroid/graphics/Point;)V
    .locals 10

    monitor-enter p0

    .line 1214
    :try_start_0
    const-string v0, "initialiseBaseLayer maxTileDimensions=%dx%d"

    iget v1, p1, Landroid/graphics/Point;->x:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p1, Landroid/graphics/Point;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1216
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    new-instance v1, Landroid/graphics/PointF;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    const/4 v1, 0x1

    .line 1217
    invoke-direct {p0, v1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(ZLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)V

    .line 1221
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->calculateInSampleSize(F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-le v0, v1, :cond_0

    .line 1223
    :try_start_1
    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v5, p0

    goto :goto_4

    .line 1226
    :cond_0
    :goto_0
    :try_start_2
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRegion:Landroid/graphics/Rect;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v0

    iget v2, p1, Landroid/graphics/Point;->x:I

    if-ge v0, v2, :cond_1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v0

    iget v2, p1, Landroid/graphics/Point;->y:I

    if-ge v0, v2, :cond_1

    .line 1229
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;->recycle()V

    .line 1230
    iput-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    .line 1231
    new-instance v4, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    iget-object v8, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->uri:Landroid/net/Uri;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v9, 0x0

    move-object v5, p0

    :try_start_3
    invoke-direct/range {v4 .. v9}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;Landroid/net/Uri;Z)V

    .line 1232
    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_2

    :cond_1
    move-object v5, p0

    .line 1234
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->initialiseTileMap(Landroid/graphics/Point;)V

    .line 1235
    iget-object p1, v5, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    iget v0, v5, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 1236
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    .line 1237
    new-instance v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;

    iget-object v3, v5, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    invoke-direct {v2, p0, v3, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)V

    .line 1238
    invoke-direct {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_1

    .line 1240
    :cond_2
    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->refreshRequiredTiles(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1243
    :goto_2
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    move-object v5, p0

    :goto_3
    move-object p1, v0

    :goto_4
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p1

    :catchall_2
    move-exception v0

    goto :goto_3
.end method

.method private initialiseTileMap(Landroid/graphics/Point;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1447
    iget v2, v1, Landroid/graphics/Point;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, v1, Landroid/graphics/Point;->y:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "initialiseTileMap maxTileDimensions=%dx%d"

    invoke-direct {v0, v3, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1448
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    .line 1449
    iget v2, v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    const/4 v3, 0x1

    move v4, v3

    move v5, v4

    .line 1453
    :goto_0
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v6

    div-int/2addr v6, v4

    .line 1454
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v7

    div-int/2addr v7, v5

    .line 1455
    div-int v8, v6, v2

    .line 1456
    div-int v9, v7, v2

    :goto_1
    add-int v10, v8, v4

    add-int/2addr v10, v3

    .line 1457
    iget v11, v1, Landroid/graphics/Point;->x:I

    if-gt v10, v11, :cond_9

    int-to-double v10, v8

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v8

    int-to-double v12, v8

    const-wide/high16 v14, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v12, v14

    cmpl-double v8, v10, v12

    if-lez v8, :cond_0

    iget v8, v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    if-ge v2, v8, :cond_0

    goto/16 :goto_9

    :cond_0
    :goto_2
    add-int v8, v9, v5

    add-int/2addr v8, v3

    .line 1462
    iget v10, v1, Landroid/graphics/Point;->y:I

    if-gt v8, v10, :cond_8

    int-to-double v8, v9

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v10

    int-to-double v10, v10

    mul-double/2addr v10, v14

    cmpl-double v8, v8, v10

    if-lez v8, :cond_1

    iget v8, v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    if-ge v2, v8, :cond_1

    goto/16 :goto_8

    .line 1467
    :cond_1
    new-instance v8, Ljava/util/ArrayList;

    mul-int v9, v4, v5

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v4, :cond_6

    const/4 v11, 0x0

    :goto_4
    if-ge v11, v5, :cond_5

    .line 1470
    new-instance v12, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    const/4 v13, 0x0

    invoke-direct {v12, v13}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    .line 1471
    invoke-static {v12, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4302(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;I)I

    .line 1472
    iget v13, v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    if-ne v2, v13, :cond_2

    move v13, v3

    goto :goto_5

    :cond_2
    const/4 v13, 0x0

    :goto_5
    invoke-static {v12, v13}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z

    .line 1473
    new-instance v13, Landroid/graphics/Rect;

    mul-int v14, v10, v6

    mul-int v15, v11, v7

    add-int/lit8 v3, v4, -0x1

    if-ne v10, v3, :cond_3

    .line 1476
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v3

    goto :goto_6

    :cond_3
    add-int/lit8 v3, v10, 0x1

    mul-int/2addr v3, v6

    :goto_6
    add-int/lit8 v9, v5, -0x1

    if-ne v11, v9, :cond_4

    .line 1477
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v9

    goto :goto_7

    :cond_4
    add-int/lit8 v9, v11, 0x1

    mul-int/2addr v9, v7

    :goto_7
    invoke-direct {v13, v14, v15, v3, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1473
    invoke-static {v12, v13}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4102(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 1479
    new-instance v3, Landroid/graphics/Rect;

    const/4 v9, 0x0

    invoke-direct {v3, v9, v9, v9, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {v12, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4202(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 1480
    new-instance v3, Landroid/graphics/Rect;

    invoke-static {v12}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v13

    invoke-direct {v3, v13}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-static {v12, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$5002(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 1481
    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x1

    goto :goto_4

    :cond_5
    const/4 v9, 0x0

    add-int/lit8 v10, v10, 0x1

    const/4 v3, 0x1

    goto :goto_3

    .line 1484
    :cond_6
    iget-object v3, v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    if-ne v2, v3, :cond_7

    return-void

    .line 1488
    :cond_7
    div-int/lit8 v2, v2, 0x2

    goto/16 :goto_0

    :cond_8
    :goto_8
    add-int/lit8 v5, v5, 0x1

    .line 1464
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v7

    div-int/2addr v7, v5

    .line 1465
    div-int v9, v7, v2

    goto/16 :goto_2

    :cond_9
    :goto_9
    add-int/lit8 v4, v4, 0x1

    .line 1459
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v6

    div-int/2addr v6, v4

    .line 1460
    div-int v8, v6, v2

    goto/16 :goto_1
.end method

.method private isBaseLayerReady()Z
    .locals 6

    .line 1138
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    if-nez v0, :cond_0

    return v1

    .line 1140
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 1142
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1143
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    if-ne v4, v5, :cond_1

    .line 1144
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    .line 1145
    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_2

    :cond_3
    move v1, v2

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    return v2
.end method

.method private limitedSCenter(FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 3

    .line 1930
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateForSCenter(FFF)Landroid/graphics/PointF;

    move-result-object p1

    .line 1931
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p2, v0

    .line 1932
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    int-to-float p2, p2

    .line 1933
    iget v1, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p2, v1

    div-float/2addr p2, p3

    int-to-float v0, v0

    .line 1934
    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, p1

    div-float/2addr v0, p3

    .line 1935
    invoke-virtual {p4, p2, v0}, Landroid/graphics/PointF;->set(FF)V

    return-object p4
.end method

.method private limitedScale(F)F
    .locals 1

    .line 1958
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale()F

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 1959
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxScale:F

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method

.method private minScale()F
    .locals 4

    .line 1943
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingBottom()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    .line 1944
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingRight()I

    move-result v2

    add-int/2addr v1, v2

    .line 1945
    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minimumScaleType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 1946
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v2

    sub-int/2addr v2, v1

    int-to-float v1, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v2

    sub-int/2addr v2, v0

    int-to-float v0, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :cond_0
    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 1947
    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale:F

    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_1

    return v2

    .line 1950
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v2

    sub-int/2addr v2, v1

    int-to-float v1, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v2

    sub-int/2addr v2, v0

    int-to-float v0, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private declared-synchronized onImageLoaded(Landroid/graphics/Bitmap;IZ)V
    .locals 3

    monitor-enter p0

    .line 1571
    :try_start_0
    const-string v0, "onImageLoaded"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1573
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    if-lez v0, :cond_1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    if-lez v2, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v0, v2, :cond_1

    .line 1574
    :cond_0
    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->reset(Z)V

    .line 1576
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    if-nez v2, :cond_2

    .line 1577
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1580
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    if-eqz v0, :cond_3

    .line 1581
    invoke-interface {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onPreviewReleased()V

    .line 1584
    :cond_3
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    .line 1585
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    .line 1586
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    .line 1587
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    iput p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    .line 1588
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    .line 1589
    iput p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sOrientation:I

    .line 1590
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->checkReady()Z

    move-result p1

    .line 1591
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->checkImageLoaded()Z

    move-result p2

    if-nez p1, :cond_4

    if-eqz p2, :cond_5

    .line 1593
    :cond_4
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    .line 1594
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1596
    :cond_5
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private declared-synchronized onPreviewLoaded(Landroid/graphics/Bitmap;)V
    .locals 4

    monitor-enter p0

    .line 1550
    :try_start_0
    const-string v0, "onPreviewLoaded"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1551
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->imageLoadedSent:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1555
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pRegion:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    .line 1556
    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pRegion:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pRegion:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pRegion:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {p1, v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 1558
    :cond_1
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    :goto_0
    const/4 p1, 0x1

    .line 1560
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    .line 1561
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->checkReady()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1562
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    .line 1563
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1565
    :cond_2
    monitor-exit p0

    return-void

    .line 1552
    :cond_3
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1553
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private declared-synchronized onTileLoaded()V
    .locals 3

    monitor-enter p0

    .line 1529
    :try_start_0
    const-string v0, "onTileLoaded"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1530
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->checkReady()Z

    .line 1531
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->checkImageLoaded()Z

    .line 1532
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isBaseLayerReady()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 1533
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    if-nez v2, :cond_0

    .line 1534
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 v0, 0x0

    .line 1536
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    .line 1537
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    if-eqz v0, :cond_1

    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    if-eqz v2, :cond_1

    .line 1538
    invoke-interface {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onPreviewReleased()V

    .line 1540
    :cond_1
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    .line 1541
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    .line 1543
    :cond_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1544
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private declared-synchronized onTilesInited(Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;III)V
    .locals 4

    monitor-enter p0

    .line 1497
    :try_start_0
    const-string v0, "onTilesInited sWidth=%d, sHeight=%d, sOrientation=%d"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->orientation:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1499
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    if-lez v0, :cond_3

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    if-lez v1, :cond_3

    if-ne v0, p2, :cond_0

    if-eq v1, p3, :cond_3

    :cond_0
    const/4 v0, 0x0

    .line 1500
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->reset(Z)V

    .line 1501
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_3

    .line 1502
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    if-nez v2, :cond_1

    .line 1503
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    const/4 v1, 0x0

    .line 1505
    iput-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    .line 1506
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    if-eqz v1, :cond_2

    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    if-eqz v2, :cond_2

    .line 1507
    invoke-interface {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onPreviewReleased()V

    .line 1509
    :cond_2
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    .line 1510
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    .line 1513
    :cond_3
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    .line 1514
    iput p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    .line 1515
    iput p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    .line 1516
    iput p4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sOrientation:I

    .line 1517
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->checkReady()Z

    .line 1518
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->checkImageLoaded()Z

    move-result p1

    if-nez p1, :cond_4

    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileWidth:I

    if-lez p1, :cond_4

    sget p2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TILE_SIZE_AUTO:I

    if-eq p1, p2, :cond_4

    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileHeight:I

    if-lez p1, :cond_4

    if-eq p1, p2, :cond_4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result p1

    if-lez p1, :cond_4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result p1

    if-lez p1, :cond_4

    .line 1519
    new-instance p1, Landroid/graphics/Point;

    iget p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileWidth:I

    iget p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileHeight:I

    invoke-direct {p1, p2, p3}, Landroid/graphics/Point;-><init>(II)V

    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->initialiseBaseLayer(Landroid/graphics/Point;)V

    .line 1521
    :cond_4
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    .line 1522
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1523
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private onTouchEventInternal(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 662
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 663
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_29

    if-eq v1, v5, :cond_20

    if-eq v1, v3, :cond_0

    const/4 v6, 0x5

    if-eq v1, v6, :cond_29

    const/4 v6, 0x6

    if-eq v1, v6, :cond_20

    const/16 v6, 0x105

    if-eq v1, v6, :cond_29

    const/16 v2, 0x106

    if-eq v1, v2, :cond_20

    goto/16 :goto_b

    .line 695
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    if-lez v1, :cond_1f

    const/high16 v1, 0x40a00000    # 5.0f

    if-lt v0, v3, :cond_8

    .line 698
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    invoke-direct {p0, v0, v6, v7, v8}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->distance(FFFF)F

    move-result v0

    .line 699
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    add-float/2addr v6, v7

    div-float/2addr v6, v2

    .line 700
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v7, p1

    div-float/2addr v7, v2

    .line 702
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->zoomEnabled:Z

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {p0, p1, v6, v2, v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->distance(FFFF)F

    move-result p1

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_1

    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vDistStart:F

    sub-float p1, v0, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_1

    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    if-eqz p1, :cond_1f

    .line 703
    :cond_1
    iput-boolean v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    .line 704
    iput-boolean v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    .line 707
    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    float-to-double v1, p1

    .line 708
    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxScale:F

    iget v8, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vDistStart:F

    div-float v8, v0, v8

    iget v9, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    mul-float/2addr v8, v9

    invoke-static {p1, v8}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 710
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale()F

    move-result v8

    cmpg-float p1, p1, v8

    if-gtz p1, :cond_2

    .line 712
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vDistStart:F

    .line 713
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    .line 714
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v6, v7}, Landroid/graphics/PointF;->set(FF)V

    .line 715
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    goto/16 :goto_0

    .line 716
    :cond_2
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    if-eqz p1, :cond_5

    .line 719
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v3

    .line 720
    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget-object v8, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v8

    .line 721
    iget v8, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget v9, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    div-float v10, v8, v9

    mul-float/2addr p1, v10

    div-float/2addr v8, v9

    mul-float/2addr v3, v8

    .line 723
    iget-object v8, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    sub-float p1, v6, p1

    iput p1, v8, Landroid/graphics/PointF;->x:F

    .line 724
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    sub-float v3, v7, v3

    iput v3, p1, Landroid/graphics/PointF;->y:F

    .line 725
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result p1

    int-to-double v8, p1

    mul-double/2addr v8, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result p1

    int-to-double v10, p1

    cmpg-double p1, v8, v10

    if-gez p1, :cond_3

    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr p1, v3

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-gez p1, :cond_4

    :cond_3
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result p1

    int-to-double v8, p1

    mul-double/2addr v1, v8

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result p1

    int-to-double v8, p1

    cmpg-double p1, v1, v8

    if-gez p1, :cond_7

    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_7

    .line 726
    :cond_4
    invoke-direct {p0, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 727
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v6, v7}, Landroid/graphics/PointF;->set(FF)V

    .line 728
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p1, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 729
    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    .line 730
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vDistStart:F

    goto :goto_0

    .line 732
    :cond_5
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    if-eqz p1, :cond_6

    .line 734
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    div-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 735
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v0

    div-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->y:F

    goto :goto_0

    .line 738
    :cond_6
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    div-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v2

    div-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 739
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v0

    div-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v2

    div-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 742
    :cond_7
    :goto_0
    invoke-direct {p0, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 743
    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->refreshRequiredTiles(Z)V

    goto/16 :goto_a

    .line 745
    :cond_8
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isQuickScaling:Z

    if-eqz v0, :cond_13

    .line 748
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-float/2addr v0, v2

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleThreshold:F

    add-float/2addr v0, v1

    .line 750
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleLastDistance:F

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_9

    .line 751
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleLastDistance:F

    .line 753
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_a

    move v1, v5

    goto :goto_1

    :cond_a
    move v1, v4

    .line 754
    :goto_1
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v6, 0x0

    invoke-virtual {v2, v6, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 756
    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleLastDistance:F

    div-float p1, v0, p1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float p1, v2, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr p1, v7

    const v7, 0x3cf5c28f    # 0.03f

    cmpl-float v7, p1, v7

    if-gtz v7, :cond_b

    .line 758
    iget-boolean v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleMoved:Z

    if-eqz v7, :cond_12

    .line 759
    :cond_b
    iput-boolean v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleMoved:Z

    .line 762
    iget v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleLastDistance:F

    cmpl-float v7, v7, v6

    if-lez v7, :cond_d

    if-eqz v1, :cond_c

    add-float/2addr p1, v2

    move v2, p1

    goto :goto_2

    :cond_c
    sub-float/2addr v2, p1

    .line 766
    :cond_d
    :goto_2
    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    float-to-double v7, p1

    .line 767
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale()F

    move-result p1

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxScale:F

    iget v9, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    mul-float/2addr v9, v2

    invoke-static {v1, v9}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 769
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    if-eqz p1, :cond_10

    .line 770
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v1

    .line 771
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    .line 772
    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    div-float v9, v2, v3

    mul-float/2addr p1, v9

    div-float/2addr v2, v3

    mul-float/2addr v1, v2

    .line 774
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, p1

    iput v3, v2, Landroid/graphics/PointF;->x:F

    .line 775
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v2, v1

    iput v2, p1, Landroid/graphics/PointF;->y:F

    .line 776
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result p1

    int-to-double v1, p1

    mul-double/2addr v1, v7

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result p1

    int-to-double v9, p1

    cmpg-double p1, v1, v9

    if-gez p1, :cond_e

    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-gez p1, :cond_f

    :cond_e
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result p1

    int-to-double v1, p1

    mul-double/2addr v7, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result p1

    int-to-double v1, p1

    cmpg-double p1, v7, v1

    if-gez p1, :cond_12

    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_12

    .line 777
    :cond_f
    invoke-direct {p0, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 778
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 779
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 780
    iget p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    move v0, v6

    goto :goto_3

    .line 783
    :cond_10
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    if-eqz p1, :cond_11

    .line 785
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v1

    div-int/2addr v1, v3

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    mul-float/2addr v2, v6

    sub-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/PointF;->x:F

    .line 786
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v1

    div-int/2addr v1, v3

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/PointF;->y:F

    goto :goto_3

    .line 789
    :cond_11
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v1

    div-int/2addr v1, v3

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v6

    div-int/2addr v6, v3

    int-to-float v6, v6

    mul-float/2addr v2, v6

    sub-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/PointF;->x:F

    .line 790
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v1

    div-int/2addr v1, v3

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v6

    div-int/2addr v6, v3

    int-to-float v3, v6

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iput v1, p1, Landroid/graphics/PointF;->y:F

    .line 794
    :cond_12
    :goto_3
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleLastDistance:F

    .line 796
    invoke-direct {p0, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 797
    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->refreshRequiredTiles(Z)V

    goto/16 :goto_a

    .line 800
    :cond_13
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    if-nez v0, :cond_1f

    .line 803
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 804
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 807
    iget v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->density:F

    mul-float/2addr v3, v1

    cmpl-float v1, v0, v3

    if-gtz v1, :cond_14

    cmpl-float v6, v2, v3

    if-gtz v6, :cond_14

    .line 808
    iget-boolean v6, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    if-eqz v6, :cond_1f

    .line 810
    :cond_14
    iget-object v6, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    iget-object v9, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v9, v9, Landroid/graphics/PointF;->x:F

    sub-float/2addr v8, v9

    add-float/2addr v7, v8

    iput v7, v6, Landroid/graphics/PointF;->x:F

    .line 811
    iget-object v6, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v8, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, v8

    add-float/2addr v7, p1

    iput v7, v6, Landroid/graphics/PointF;->y:F

    .line 813
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    .line 814
    iget-object v6, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    .line 815
    invoke-direct {p0, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 816
    iget-object v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->x:F

    cmpl-float p1, p1, v7

    if-eqz p1, :cond_15

    move p1, v5

    goto :goto_4

    :cond_15
    move p1, v4

    .line 817
    :goto_4
    iget-object v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->y:F

    cmpl-float v7, v6, v7

    if-eqz v7, :cond_16

    move v7, v5

    goto :goto_5

    :cond_16
    move v7, v4

    :goto_5
    if-eqz p1, :cond_17

    cmpl-float v8, v0, v2

    if-lez v8, :cond_17

    .line 818
    iget-boolean v8, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    if-nez v8, :cond_17

    move v8, v5

    goto :goto_6

    :cond_17
    move v8, v4

    :goto_6
    if-eqz v7, :cond_18

    cmpl-float v0, v2, v0

    if-lez v0, :cond_18

    .line 819
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    if-nez v0, :cond_18

    move v0, v5

    goto :goto_7

    :cond_18
    move v0, v4

    .line 820
    :goto_7
    iget-object v9, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v9, v9, Landroid/graphics/PointF;->y:F

    cmpl-float v6, v6, v9

    if-nez v6, :cond_19

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v6, v3

    cmpl-float v6, v2, v6

    if-lez v6, :cond_19

    move v6, v5

    goto :goto_8

    :cond_19
    move v6, v4

    :goto_8
    if-nez v8, :cond_1b

    if-nez v0, :cond_1b

    if-eqz p1, :cond_1a

    if-eqz v7, :cond_1a

    if-nez v6, :cond_1a

    .line 821
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    if-eqz p1, :cond_1b

    .line 822
    :cond_1a
    iput-boolean v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    goto :goto_9

    :cond_1b
    if-gtz v1, :cond_1c

    cmpl-float p1, v2, v3

    if-lez p1, :cond_1d

    .line 825
    :cond_1c
    iput v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    .line 826
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 827
    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->requestDisallowInterceptTouchEvent(Z)V

    .line 829
    :cond_1d
    :goto_9
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    if-nez p1, :cond_1e

    .line 830
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 831
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 832
    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->requestDisallowInterceptTouchEvent(Z)V

    .line 835
    :cond_1e
    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->refreshRequiredTiles(Z)V

    .line 840
    :goto_a
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 841
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    return v5

    :cond_1f
    :goto_b
    return v4

    .line 848
    :cond_20
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeMessages(I)V

    .line 849
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isQuickScaling:Z

    if-eqz v1, :cond_21

    .line 850
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isQuickScaling:Z

    .line 851
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleMoved:Z

    if-nez v1, :cond_21

    .line 852
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-direct {p0, v1, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoom(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 855
    :cond_21
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    if-lez v1, :cond_27

    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    if-nez v1, :cond_22

    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    if-eqz v2, :cond_27

    :cond_22
    if-eqz v1, :cond_24

    if-ne v0, v3, :cond_24

    .line 858
    iput-boolean v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    .line 859
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v2, v6}, Landroid/graphics/PointF;->set(FF)V

    .line 860
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    if-ne v1, v5, :cond_23

    .line 861
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_c

    .line 863
    :cond_23
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/PointF;->set(FF)V

    :cond_24
    :goto_c
    const/4 p1, 0x3

    if-ge v0, p1, :cond_25

    .line 868
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    :cond_25
    if-ge v0, v3, :cond_26

    .line 872
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    .line 873
    iput v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    .line 876
    :cond_26
    invoke-direct {p0, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->refreshRequiredTiles(Z)V

    return v5

    :cond_27
    if-ne v0, v5, :cond_28

    .line 880
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    .line 881
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    .line 882
    iput v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    :cond_28
    return v5

    :cond_29
    const/4 v1, 0x0

    .line 667
    iput-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    .line 668
    invoke-direct {p0, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->requestDisallowInterceptTouchEvent(Z)V

    .line 669
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    if-lt v0, v3, :cond_2b

    .line 671
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->zoomEnabled:Z

    if-eqz v0, :cond_2a

    .line 673
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    invoke-direct {p0, v0, v1, v3, v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->distance(FFFF)F

    move-result v0

    .line 674
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    .line 675
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vDistStart:F

    .line 676
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    .line 677
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    add-float/2addr v1, v3

    div-float/2addr v1, v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v3, p1

    div-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_d

    .line 680
    :cond_2a
    iput v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    .line 683
    :goto_d
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v5}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_e

    .line 684
    :cond_2b
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isQuickScaling:Z

    if-nez v0, :cond_2c

    .line 686
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 687
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 690
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->handler:Landroid/os/Handler;

    const-wide/16 v0, 0x258

    invoke-virtual {p1, v5, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2c
    :goto_e
    return v5
.end method

.method private preDraw()V
    .locals 4

    .line 1306
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    if-lez v0, :cond_3

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 1311
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pendingScale:Ljava/lang/Float;

    if-eqz v0, :cond_2

    .line 1312
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 1313
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_1

    .line 1314
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    .line 1316
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/PointF;->x:F

    .line 1317
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/PointF;->y:F

    const/4 v0, 0x0

    .line 1318
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 1319
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pendingScale:Ljava/lang/Float;

    const/4 v0, 0x1

    .line 1320
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 1321
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->refreshRequiredTiles(Z)V

    :cond_2
    const/4 v0, 0x0

    .line 1325
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method private refreshRequiredTiles(Z)V
    .locals 8

    .line 1252
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 1256
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->calculateInSampleSize(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1260
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1261
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    .line 1262
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-lt v4, v0, :cond_3

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v4

    if-le v4, v0, :cond_4

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v4

    iget v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    if-eq v4, v7, :cond_4

    .line 1263
    :cond_3
    invoke-static {v3, v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z

    .line 1264
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1265
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1266
    invoke-static {v3, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1269
    :cond_4
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v4

    const/4 v7, 0x1

    if-ne v4, v0, :cond_6

    .line 1270
    invoke-direct {p0, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileVisible(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1271
    invoke-static {v3, v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z

    .line 1272
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_2

    if-eqz p1, :cond_2

    .line 1273
    new-instance v4, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    invoke-direct {v4, p0, v5, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)V

    .line 1274
    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_0

    .line 1276
    :cond_5
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v4

    iget v7, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    if-eq v4, v7, :cond_2

    .line 1277
    invoke-static {v3, v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z

    .line 1278
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 1279
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1280
    invoke-static {v3, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    goto :goto_0

    .line 1283
    :cond_6
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v4

    iget v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    if-ne v4, v5, :cond_2

    .line 1284
    invoke-static {v3, v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z

    goto/16 :goto_0

    :cond_7
    :goto_1
    return-void
.end method

.method private requestDisallowInterceptTouchEvent(Z)V
    .locals 1

    .line 892
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 894
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private reset(Z)V
    .locals 5

    .line 448
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "reset newImage="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 449
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 450
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scaleStart:F

    const/4 v2, 0x0

    .line 451
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    .line 452
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    .line 453
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    .line 454
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 455
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 456
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    .line 457
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    .line 458
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    .line 459
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isQuickScaling:Z

    .line 460
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    .line 461
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    .line 462
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    .line 463
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vDistStart:F

    .line 464
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleLastDistance:F

    .line 465
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleMoved:Z

    .line 466
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    .line 467
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVLastPoint:Landroid/graphics/PointF;

    .line 468
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    .line 469
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    .line 470
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    .line 471
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    .line 472
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRect:Landroid/graphics/RectF;

    if-eqz p1, :cond_3

    .line 474
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->uri:Landroid/net/Uri;

    .line 475
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    if-eqz p1, :cond_0

    .line 476
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoderLock:Ljava/lang/Object;

    monitor-enter p1

    .line 477
    :try_start_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;->recycle()V

    .line 478
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    .line 479
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 481
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    if-nez v0, :cond_1

    .line 482
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 484
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    if-eqz p1, :cond_2

    .line 485
    invoke-interface {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onPreviewReleased()V

    .line 487
    :cond_2
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    .line 488
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    .line 489
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sOrientation:I

    .line 490
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRegion:Landroid/graphics/Rect;

    .line 491
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pRegion:Landroid/graphics/Rect;

    .line 492
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->readySent:Z

    .line 493
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->imageLoadedSent:Z

    .line 494
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    .line 495
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    .line 496
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    .line 498
    :cond_3
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    if-eqz p1, :cond_7

    .line 499
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 500
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    .line 501
    invoke-static {v3, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z

    .line 502
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 503
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 504
    invoke-static {v3, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    goto :goto_1

    .line 508
    :cond_6
    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    .line 510
    :cond_7
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setGestureDetector(Landroid/content/Context;)V

    return-void
.end method

.method private restoreState(Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1668
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;->getCenter()Landroid/graphics/PointF;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;->getOrientation()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1669
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;->getOrientation()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->orientation:I

    .line 1670
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;->getScale()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 1671
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;->getCenter()Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 1672
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    :cond_0
    return-void
.end method

.method private sHeight()I
    .locals 2

    .line 1732
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 1736
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    return v0

    .line 1734
    :cond_1
    :goto_0
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    return v0
.end method

.method private sWidth()I
    .locals 2

    .line 1719
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_1

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 1723
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    return v0

    .line 1721
    :cond_1
    :goto_0
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    return v0
.end method

.method private sendStateChanged(FLandroid/graphics/PointF;I)V
    .locals 2

    .line 2484
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onStateChangedListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnStateChangedListener;

    if-eqz v0, :cond_1

    .line 2485
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    cmpl-float p1, v1, p1

    if-eqz p1, :cond_0

    .line 2486
    invoke-interface {v0, v1, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnStateChangedListener;->onScaleChanged(FI)V

    .line 2488
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p1, p2}, Landroid/graphics/PointF;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 2489
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onStateChangedListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnStateChangedListener;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object p2

    invoke-interface {p1, p2, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnStateChangedListener;->onCenterChanged(Landroid/graphics/PointF;I)V

    :cond_1
    return-void
.end method

.method private setGestureDetector(Landroid/content/Context;)V
    .locals 2

    .line 514
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;

    invoke-direct {v1, p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->detector:Landroid/view/GestureDetector;

    return-void
.end method

.method private setMatrixArray([FFFFFFFFF)V
    .locals 1

    const/4 v0, 0x0

    .line 1124
    aput p2, p1, v0

    const/4 p2, 0x1

    .line 1125
    aput p3, p1, p2

    const/4 p2, 0x2

    .line 1126
    aput p4, p1, p2

    const/4 p2, 0x3

    .line 1127
    aput p5, p1, p2

    const/4 p2, 0x4

    .line 1128
    aput p6, p1, p2

    const/4 p2, 0x5

    .line 1129
    aput p7, p1, p2

    const/4 p2, 0x6

    .line 1130
    aput p8, p1, p2

    const/4 p2, 0x7

    .line 1131
    aput p9, p1, p2

    return-void
.end method

.method private sourceToViewRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 3

    .line 1899
    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    .line 1900
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewX(F)F

    move-result v0

    float-to-int v0, v0

    iget v1, p1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    .line 1901
    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewY(F)F

    move-result v1

    float-to-int v1, v1

    iget v2, p1, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    .line 1902
    invoke-direct {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewX(F)F

    move-result v2

    float-to-int v2, v2

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    .line 1903
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewY(F)F

    move-result p1

    float-to-int p1, p1

    .line 1899
    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-object p2
.end method

.method private sourceToViewX(F)F
    .locals 2

    .line 1847
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 1850
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    mul-float/2addr p1, v1

    iget v0, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr p1, v0

    return p1
.end method

.method private sourceToViewY(F)F
    .locals 2

    .line 1857
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 1860
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    mul-float/2addr p1, v1

    iget v0, v0, Landroid/graphics/PointF;->y:F

    add-float/2addr p1, v0

    return p1
.end method

.method private tileVisible(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z
    .locals 5

    const/4 v0, 0x0

    .line 1295
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceX(F)F

    move-result v1

    .line 1296
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceX(F)F

    move-result v2

    .line 1297
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceY(F)F

    move-result v0

    .line 1298
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceY(F)F

    move-result v3

    .line 1299
    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-gtz v1, :cond_0

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_0

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    cmpl-float p1, p1, v3

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private vTranslateForSCenter(FFF)Landroid/graphics/PointF;
    .locals 6

    .line 1914
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 1915
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    .line 1916
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    if-nez v2, :cond_0

    .line 1917
    new-instance v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    new-instance v3, Landroid/graphics/PointF;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x0

    invoke-direct {v2, v4, v3, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    .line 1919
    :cond_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-static {v2, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;F)F

    .line 1920
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v2

    int-to-float v0, v0

    mul-float/2addr p1, p3

    sub-float/2addr v0, p1

    int-to-float p1, v1

    mul-float/2addr p2, p3

    sub-float/2addr p1, p2

    invoke-virtual {v2, v0, p1}, Landroid/graphics/PointF;->set(FF)V

    const/4 p1, 0x1

    .line 1921
    iget-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(ZLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)V

    .line 1922
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->satTemp:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method private viewToSourceX(F)F
    .locals 1

    .line 1795
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 1798
    :cond_0
    iget v0, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    div-float/2addr p1, v0

    return p1
.end method

.method private viewToSourceY(F)F
    .locals 1

    .line 1805
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 1808
    :cond_0
    iget v0, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    div-float/2addr p1, v0

    return p1
.end method


# virtual methods
.method public animateCenter(Landroid/graphics/PointF;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 2

    .line 2504
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2507
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    invoke-direct {v0, p0, p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    return-object v0
.end method

.method public animateScale(F)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 2

    .line 2518
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2521
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    invoke-direct {v0, p0, p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    return-object v0
.end method

.method public animateScaleAndCenter(FLandroid/graphics/PointF;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 2

    .line 2532
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2535
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    return-object v0
.end method

.method public final getAppliedOrientation()I
    .locals 1

    .line 2308
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    return v0
.end method

.method public final getCenter()Landroid/graphics/PointF;
    .locals 2

    .line 2189
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 2190
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v0, v0

    int-to-float v1, v1

    .line 2191
    invoke-virtual {p0, v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceCoord(FF)Landroid/graphics/PointF;

    move-result-object v0

    return-object v0
.end method

.method public getMaxScale()F
    .locals 1

    .line 2139
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxScale:F

    return v0
.end method

.method public final getMinScale()F
    .locals 1

    .line 2155
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale()F

    move-result v0

    return v0
.end method

.method public final getOrientation()I
    .locals 1

    .line 2286
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->orientation:I

    return v0
.end method

.method public final getSHeight()I
    .locals 1

    .line 2278
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    return v0
.end method

.method public final getSWidth()I
    .locals 1

    .line 2270
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    return v0
.end method

.method public final getScale()F
    .locals 1

    .line 2198
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    return v0
.end method

.method public final getState()Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;
    .locals 4

    .line 2316
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    if-lez v0, :cond_0

    .line 2317
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getScale()F

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getOrientation()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;-><init>(FLandroid/graphics/PointF;I)V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasImage()Z
    .locals 1

    .line 2458
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->uri:Landroid/net/Uri;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final isImageLoaded()Z
    .locals 1

    .line 2255
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->imageLoadedSent:Z

    return v0
.end method

.method public final isPanEnabled()Z
    .locals 1

    .line 2354
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    return v0
.end method

.method public final isQuickScaleEnabled()Z
    .locals 1

    .line 2340
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleEnabled:Z

    return v0
.end method

.method public final isReady()Z
    .locals 1

    .line 2238
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->readySent:Z

    return v0
.end method

.method public final isZoomEnabled()Z
    .locals 1

    .line 2326
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->zoomEnabled:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v11, p1

    .line 933
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 934
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->createPaints()V

    .line 937
    iget v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    if-eqz v0, :cond_28

    iget v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    if-eqz v0, :cond_28

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_c

    .line 942
    :cond_0
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    if-nez v0, :cond_1

    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    if-eqz v0, :cond_1

    .line 943
    invoke-direct/range {p0 .. p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getMaxBitmapDimensions(Landroid/graphics/Canvas;)Landroid/graphics/Point;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->initialiseBaseLayer(Landroid/graphics/Point;)V

    .line 949
    :cond_1
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->checkReady()Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_c

    .line 954
    :cond_2
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->preDraw()V

    .line 957
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v12, 0x0

    if-eqz v0, :cond_9

    .line 959
    iget v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 960
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    if-nez v2, :cond_3

    .line 961
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v12, v12}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    .line 963
    :cond_3
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {v2, v3}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 965
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 966
    iget-object v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)J

    move-result-wide v4

    cmp-long v4, v2, v4

    if-lez v4, :cond_4

    move v13, v9

    goto :goto_0

    :cond_4
    move v13, v10

    .line 967
    :goto_0
    iget-object v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    .line 968
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)I

    move-result v2

    iget-object v5, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)F

    move-result v5

    iget-object v6, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)F

    move-result v6

    iget-object v7, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)F

    move-result v7

    sub-float/2addr v6, v7

    iget-object v7, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)J

    move-result-wide v7

    invoke-direct/range {v1 .. v8}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->ease(IJFFJ)F

    move-result v2

    iput v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 971
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)I

    move-result v2

    iget-object v5, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v5

    iget v5, v5, Landroid/graphics/PointF;->x:F

    iget-object v6, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/PointF;->x:F

    iget-object v7, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v7

    iget v7, v7, Landroid/graphics/PointF;->x:F

    sub-float/2addr v6, v7

    iget-object v7, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)J

    move-result-wide v7

    invoke-direct/range {v1 .. v8}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->ease(IJFFJ)F

    move-result v14

    .line 972
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)I

    move-result v2

    iget-object v5, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v5

    iget v5, v5, Landroid/graphics/PointF;->y:F

    iget-object v6, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/PointF;->y:F

    iget-object v7, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v7

    iget v7, v7, Landroid/graphics/PointF;->y:F

    sub-float/2addr v6, v7

    iget-object v7, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)J

    move-result-wide v7

    invoke-direct/range {v1 .. v8}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->ease(IJFFJ)F

    move-result v2

    .line 974
    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget-object v5, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v5

    iget v5, v5, Landroid/graphics/PointF;->x:F

    invoke-direct {v1, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewX(F)F

    move-result v5

    sub-float/2addr v5, v14

    sub-float/2addr v4, v5

    iput v4, v3, Landroid/graphics/PointF;->x:F

    .line 975
    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v4, v3, Landroid/graphics/PointF;->y:F

    iget-object v5, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v5

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-direct {v1, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewY(F)F

    move-result v5

    sub-float/2addr v5, v2

    sub-float/2addr v4, v5

    iput v4, v3, Landroid/graphics/PointF;->y:F

    if-nez v13, :cond_6

    .line 978
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)F

    move-result v2

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)F

    move-result v3

    cmpl-float v2, v2, v3

    if-nez v2, :cond_5

    goto :goto_1

    :cond_5
    move v2, v10

    goto :goto_2

    :cond_6
    :goto_1
    move v2, v9

    :goto_2
    invoke-direct {v1, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 979
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3900(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)I

    move-result v3

    invoke-direct {v1, v0, v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sendStateChanged(FLandroid/graphics/PointF;I)V

    .line 980
    invoke-direct {v1, v13}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->refreshRequiredTiles(Z)V

    if-eqz v13, :cond_8

    .line 982
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 984
    :try_start_0
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;->onComplete()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 986
    sget-object v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    const-string v3, "Error thrown by animation listener"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_7
    :goto_3
    const/4 v0, 0x0

    .line 989
    iput-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    .line 991
    :cond_8
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    .line 994
    :cond_9
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    const/16 v13, 0x10e

    const/16 v14, 0x5a

    const/16 v15, 0xb4

    if-eqz v0, :cond_19

    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isBaseLayerReady()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 997
    iget v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fullImageSampleSize:I

    iget v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {v1, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->calculateInSampleSize(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1001
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v12, v10

    :cond_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1002
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v0, :cond_a

    .line 1003
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_b
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    .line 1004
    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v5

    if-nez v5, :cond_c

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_b

    :cond_c
    move v12, v9

    goto :goto_4

    .line 1012
    :cond_d
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :cond_e
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1013
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v3, v0, :cond_f

    if-eqz v12, :cond_e

    .line 1014
    :cond_f
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :cond_10
    :goto_5
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    .line 1015
    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 1016
    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v2

    if-nez v2, :cond_17

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_17

    .line 1017
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    if-eqz v2, :cond_11

    .line 1018
    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1020
    :cond_11
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    if-nez v2, :cond_12

    .line 1021
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    .line 1023
    :cond_12
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    .line 1024
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->srcArray:[F

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v5, v3

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v7, v3

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v8, v3

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v10, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMatrixArray([FFFFFFFFF)V

    .line 1025
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v2

    if-nez v2, :cond_13

    .line 1026
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->dstArray:[F

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v8

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v10

    invoke-direct/range {v1 .. v10}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMatrixArray([FFFFFFFFF)V

    goto/16 :goto_6

    .line 1027
    :cond_13
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v2

    if-ne v2, v14, :cond_14

    .line 1028
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->dstArray:[F

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v8

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    invoke-direct/range {v1 .. v10}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMatrixArray([FFFFFFFFF)V

    goto/16 :goto_6

    .line 1029
    :cond_14
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v2

    if-ne v2, v15, :cond_15

    .line 1030
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->dstArray:[F

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Rect;->right:I

    int-to-float v9, v9

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    invoke-direct/range {v1 .. v10}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMatrixArray([FFFFFFFFF)V

    goto :goto_6

    .line 1031
    :cond_15
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v2

    if-ne v2, v13, :cond_16

    .line 1032
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->dstArray:[F

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Rect;->right:I

    int-to-float v9, v9

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v10

    invoke-direct/range {v1 .. v10}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMatrixArray([FFFFFFFFF)V

    .line 1034
    :cond_16
    :goto_6
    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->srcArray:[F

    iget-object v5, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->dstArray:[F

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v4, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    .line 1035
    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1036
    iget-boolean v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug:Z

    if-eqz v2, :cond_18

    .line 1037
    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_7

    .line 1039
    :cond_17
    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v2

    if-eqz v2, :cond_18

    iget-boolean v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug:Z

    if-eqz v2, :cond_18

    .line 1040
    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    add-int/lit8 v2, v2, 0x5

    int-to-float v2, v2

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->top:I

    add-int/lit8 v3, v3, 0x23

    int-to-float v3, v3

    iget-object v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    const-string v5, "LOADING"

    invoke-virtual {v11, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1042
    :cond_18
    :goto_7
    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v2

    if-eqz v2, :cond_10

    iget-boolean v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug:Z

    if-eqz v2, :cond_10

    .line 1043
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ISS "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " RECT "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->left:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->right:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int/lit8 v3, v3, 0x5

    int-to-float v3, v3

    invoke-static/range {v18 .. v18}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->top:I

    add-int/lit8 v4, v4, 0xf

    int-to-float v4, v4

    iget-object v5, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    .line 1049
    :cond_19
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_23

    .line 1051
    iget v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 1052
    iget-boolean v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    if-eqz v3, :cond_1a

    .line 1053
    iget v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v3, v0

    mul-float/2addr v2, v3

    .line 1054
    iget v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    int-to-float v3, v3

    iget-object v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    mul-float/2addr v0, v3

    goto :goto_8

    :cond_1a
    move v0, v2

    .line 1057
    :goto_8
    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    if-nez v3, :cond_1b

    .line 1058
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    .line 1060
    :cond_1b
    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    .line 1061
    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v2, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 1062
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 1063
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1065
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    if-ne v0, v15, :cond_1c

    .line 1066
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    int-to-float v3, v3

    mul-float/2addr v3, v2

    iget v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    int-to-float v4, v4

    mul-float/2addr v2, v4

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_9

    .line 1067
    :cond_1c
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    if-ne v0, v14, :cond_1d

    .line 1068
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    int-to-float v3, v3

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2, v12}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_9

    .line 1069
    :cond_1d
    invoke-direct {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getRequiredRotation()I

    move-result v0

    if-ne v0, v13, :cond_1e

    .line 1070
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    iget v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    int-to-float v3, v3

    mul-float/2addr v2, v3

    invoke-virtual {v0, v12, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1073
    :cond_1e
    :goto_9
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_22

    .line 1074
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRect:Landroid/graphics/RectF;

    if-nez v0, :cond_1f

    .line 1075
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRect:Landroid/graphics/RectF;

    .line 1077
    :cond_1f
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRect:Landroid/graphics/RectF;

    iget-boolean v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    if-eqz v2, :cond_20

    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    goto :goto_a

    :cond_20
    iget v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    :goto_a
    int-to-float v2, v2

    iget-boolean v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsPreview:Z

    if-eqz v3, :cond_21

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    goto :goto_b

    :cond_21
    iget v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    :goto_b
    int-to-float v3, v3

    invoke-virtual {v0, v12, v12, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1078
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRect:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1079
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRect:Landroid/graphics/RectF;

    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1081
    :cond_22
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmap:Landroid/graphics/Bitmap;

    iget-object v2, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->matrix:Landroid/graphics/Matrix;

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1085
    :cond_23
    iget-boolean v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug:Z

    if-eqz v0, :cond_28

    .line 1086
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Scale: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.2f"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41700000    # 15.0f

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {v11, v0, v5, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1087
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Translate: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget-object v6, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3, v4, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    const/high16 v6, 0x420c0000    # 35.0f

    invoke-virtual {v11, v0, v5, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1088
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object v0

    .line 1089
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "Source center: "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget v8, v0, Landroid/graphics/PointF;->x:F

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7, v4, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x425c0000    # 55.0f

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v5, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1090
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1091
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    const/high16 v2, 0x41f00000    # 30.0f

    const v3, -0xff0001

    const v4, -0xffff01

    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v7, -0x10000

    if-eqz v0, :cond_24

    .line 1092
    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$4400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v0

    .line 1093
    iget-object v8, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v8}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$4500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v8

    .line 1094
    iget-object v9, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v9}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v9

    invoke-virtual {v1, v9}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v9

    .line 1095
    iget v10, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    const/high16 v12, 0x41200000    # 10.0f

    iget-object v13, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v10, v0, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1096
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1097
    iget v0, v8, Landroid/graphics/PointF;->x:F

    iget v8, v8, Landroid/graphics/PointF;->y:F

    iget-object v10, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v8, v5, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1098
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1099
    iget v0, v9, Landroid/graphics/PointF;->x:F

    iget v8, v9, Landroid/graphics/PointF;->y:F

    const/high16 v9, 0x41c80000    # 25.0f

    iget-object v10, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v8, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1100
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1101
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    int-to-float v8, v8

    iget-object v9, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v8, v2, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1103
    :cond_24
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    if-eqz v0, :cond_25

    .line 1104
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1105
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v7, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->y:F

    iget-object v8, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v7, v5, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1107
    :cond_25
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    if-eqz v0, :cond_26

    .line 1108
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1109
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewX(F)F

    move-result v0

    iget-object v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleSCenter:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-direct {v1, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewY(F)F

    move-result v4

    iget-object v5, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v4, v6, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1111
    :cond_26
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    if-eqz v0, :cond_27

    .line 1112
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1113
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v3, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleVStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget-object v4, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v0, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1115
    :cond_27
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    const v2, -0xff01

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1116
    iget-object v0, v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :cond_28
    :goto_c
    return-void
.end method

.method protected onImageLoaded()V
    .locals 0

    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 586
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 587
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 588
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 589
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    if-eq v0, v4, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eq v1, v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    .line 594
    :goto_1
    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    if-lez v1, :cond_4

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    if-lez v1, :cond_4

    if-eqz v0, :cond_2

    if-eqz v2, :cond_2

    .line 596
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result p1

    .line 597
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result p2

    goto :goto_2

    :cond_2
    if-eqz v2, :cond_3

    .line 599
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result p2

    int-to-double v0, p2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result p2

    int-to-double v2, p2

    div-double/2addr v0, v2

    int-to-double v2, p1

    mul-double/2addr v0, v2

    double-to-int p2, v0

    goto :goto_2

    :cond_3
    if-eqz v0, :cond_4

    .line 601
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result p1

    int-to-double v0, p1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result p1

    int-to-double v2, p1

    div-double/2addr v0, v2

    int-to-double v2, p2

    mul-double/2addr v0, v2

    double-to-int p1, v0

    .line 604
    :cond_4
    :goto_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 605
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 606
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onReady()V
    .locals 0

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 571
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p3, p4, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "onSizeChanged %dx%d -> %dx%d"

    invoke-direct {p0, p2, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 572
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object p1

    .line 573
    iget-boolean p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->readySent:Z

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 574
    iput-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    .line 575
    iget p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 576
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 615
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 616
    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->requestDisallowInterceptTouchEvent(Z)V

    return v1

    .line 619
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 621
    :try_start_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;->onInterruptedByUser()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 623
    sget-object v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->TAG:Ljava/lang/String;

    const-string v3, "Error thrown by animation listener"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 626
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    .line 630
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_2

    return v1

    .line 634
    :cond_2
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isQuickScaling:Z

    const/4 v2, 0x0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->detector:Landroid/view/GestureDetector;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 635
    :cond_3
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isZooming:Z

    .line 636
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isPanning:Z

    .line 637
    iput v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTouchCount:I

    return v1

    .line 641
    :cond_4
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    const/4 v3, 0x0

    if-nez v0, :cond_5

    .line 642
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateStart:Landroid/graphics/PointF;

    .line 644
    :cond_5
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    if-nez v0, :cond_6

    .line 645
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    .line 647
    :cond_6
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    if-nez v0, :cond_7

    .line 648
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vCenterStart:Landroid/graphics/PointF;

    .line 652
    :cond_7
    iget v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    .line 653
    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {v3, v4}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    .line 655
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onTouchEventInternal(Landroid/view/MotionEvent;)Z

    move-result v3

    .line 656
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslateBefore:Landroid/graphics/PointF;

    const/4 v5, 0x2

    invoke-direct {p0, v0, v4, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sendStateChanged(FLandroid/graphics/PointF;I)V

    if-nez v3, :cond_9

    .line 657
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_8

    goto :goto_1

    :cond_8
    move v1, v2

    :cond_9
    :goto_1
    return v1
.end method

.method public recycle()V
    .locals 1

    const/4 v0, 0x1

    .line 1785
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->reset(Z)V

    const/4 v0, 0x0

    .line 1786
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapPaint:Landroid/graphics/Paint;

    .line 1787
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debugPaint:Landroid/graphics/Paint;

    .line 1788
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    return-void
.end method

.method public final resetScaleAndCenter()V
    .locals 3

    const/4 v0, 0x0

    .line 2221
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    const/4 v0, 0x0

    .line 2222
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->limitedScale(F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 2223
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2224
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    goto :goto_0

    .line 2226
    :cond_0
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v0, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 2228
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    return-void
.end method

.method public final setBitmapDecoderClass(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageDecoder;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2066
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/decoder/CompatDecoderFactory;

    invoke-direct {v0, p1}, Lcom/tamsiree/rxui/view/scaleimage/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    return-void

    .line 2064
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Decoder class cannot be set to null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setBitmapDecoderFactory(Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageDecoder;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2079
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    return-void

    .line 2077
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Decoder factory cannot be set to null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setDebug(Z)V
    .locals 0

    .line 2449
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->debug:Z

    return-void
.end method

.method public final setDoubleTapZoomDpi(I)V
    .locals 2

    .line 2407
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2408
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 2409
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setDoubleTapZoomScale(F)V

    return-void
.end method

.method public final setDoubleTapZoomDuration(I)V
    .locals 1

    const/4 v0, 0x0

    .line 2430
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomDuration:I

    return-void
.end method

.method public final setDoubleTapZoomScale(F)V
    .locals 0

    .line 2396
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomScale:F

    return-void
.end method

.method public final setDoubleTapZoomStyle(I)V
    .locals 3

    .line 2418
    sget-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_ZOOM_STYLES:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2421
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->doubleTapZoomStyle:I

    return-void

    .line 2419
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid zoom style: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V
    .locals 1

    const/4 v0, 0x0

    .line 345
    invoke-virtual {p0, p1, v0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;)V

    return-void
.end method

.method public final setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V
    .locals 1

    const/4 v0, 0x0

    .line 372
    invoke-virtual {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;)V

    return-void
.end method

.method public final setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;)V
    .locals 8

    if-eqz p1, :cond_b

    const/4 v2, 0x1

    .line 394
    invoke-direct {p0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->reset(Z)V

    if-eqz p3, :cond_0

    .line 396
    invoke-direct {p0, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->restoreState(Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;)V

    .line 399
    :cond_0
    const-string v6, "/"

    const-string v7, "android.resource://"

    if-eqz p2, :cond_5

    .line 400
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_4

    .line 403
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSWidth()I

    move-result v0

    if-lez v0, :cond_3

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSHeight()I

    move-result v0

    if-lez v0, :cond_3

    .line 406
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSWidth()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth:I

    .line 407
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSHeight()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight:I

    .line 408
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pRegion:Landroid/graphics/Rect;

    .line 409
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 410
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->isCached()Z

    move-result v0

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapIsCached:Z

    .line 411
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onPreviewLoaded(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 413
    :cond_1
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_2

    .line 414
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getResource()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 415
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getResource()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :cond_2
    move-object v4, v0

    .line 417
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    const/4 v5, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;Landroid/net/Uri;Z)V

    .line 418
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->execute(Landroid/os/AsyncTask;)V

    goto :goto_0

    .line 404
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Preview image cannot be used unless dimensions are provided for the main image"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 401
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Preview image cannot be used when a bitmap is provided for the main image"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 422
    :cond_5
    :goto_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 423
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-static {v0, v3, v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {p0, v0, v2, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V

    return-void

    .line 424
    :cond_6
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 425
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->isCached()Z

    move-result v3

    invoke-direct {p0, v0, v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageLoaded(Landroid/graphics/Bitmap;IZ)V

    return-void

    .line 427
    :cond_7
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getSRegion()Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRegion:Landroid/graphics/Rect;

    .line 428
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->uri:Landroid/net/Uri;

    if-nez v0, :cond_8

    .line 429
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getResource()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getResource()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->uri:Landroid/net/Uri;

    .line 432
    :cond_8
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->getTile()Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRegion:Landroid/graphics/Rect;

    if-eqz v0, :cond_9

    goto :goto_1

    .line 438
    :cond_9
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->bitmapDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->uri:Landroid/net/Uri;

    const/4 v5, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;Landroid/net/Uri;Z)V

    .line 439
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->execute(Landroid/os/AsyncTask;)V

    return-void

    .line 434
    :cond_a
    :goto_1
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->regionDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->uri:Landroid/net/Uri;

    invoke-direct {v0, p0, v2, v3, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;Landroid/net/Uri;)V

    .line 435
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->execute(Landroid/os/AsyncTask;)V

    return-void

    .line 391
    :cond_b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "imageSource must not be null"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;)V
    .locals 1

    const/4 v0, 0x0

    .line 357
    invoke-virtual {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageSource;Lcom/tamsiree/rxui/view/scaleimage/ImageViewState;)V

    return-void
.end method

.method public final setMaxScale(F)V
    .locals 0

    .line 2148
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxScale:F

    return-void
.end method

.method public setMaxTileSize(I)V
    .locals 0

    .line 1682
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileWidth:I

    .line 1683
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileHeight:I

    return-void
.end method

.method public setMaxTileSize(II)V
    .locals 0

    .line 1693
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileWidth:I

    .line 1694
    iput p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->maxTileHeight:I

    return-void
.end method

.method public final setMaximumDpi(I)V
    .locals 2

    .line 2130
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2131
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 2132
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMinScale(F)V

    return-void
.end method

.method public final setMinScale(F)V
    .locals 0

    .line 2163
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minScale:F

    return-void
.end method

.method public final setMinimumDpi(I)V
    .locals 2

    .line 2118
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2119
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 2120
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMaxScale(F)V

    return-void
.end method

.method public final setMinimumScaleType(I)V
    .locals 3

    .line 2100
    sget-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_SCALE_TYPES:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2103
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minimumScaleType:I

    .line 2104
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 2105
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 2106
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    :cond_0
    return-void

    .line 2101
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid scale type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setMinimumTileDpi(I)V
    .locals 2

    .line 2176
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2177
    iget v1, v0, Landroid/util/DisplayMetrics;->xdpi:F

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    int-to-float p1, p1

    .line 2178
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->minimumTileDpi:I

    .line 2179
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 2180
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->reset(Z)V

    .line 2181
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setOnImageEventListener(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;)V
    .locals 0

    .line 2473
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onImageEventListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 2466
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onLongClickListener:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public setOnStateChangedListener(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnStateChangedListener;)V
    .locals 0

    .line 2480
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->onStateChangedListener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnStateChangedListener;

    return-void
.end method

.method public final setOrientation(I)V
    .locals 3

    .line 2294
    sget-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_ORIENTATIONS:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2297
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->orientation:I

    const/4 p1, 0x0

    .line 2298
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->reset(Z)V

    .line 2299
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    .line 2300
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->requestLayout()V

    return-void

    .line 2295
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid orientation: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setPanEnabled(Z)V
    .locals 3

    .line 2361
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panEnabled:Z

    if-nez p1, :cond_0

    .line 2362
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-eqz p1, :cond_0

    .line 2363
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->x:F

    .line 2364
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->scale:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->y:F

    .line 2365
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 2366
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->refreshRequiredTiles(Z)V

    .line 2367
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setPanLimit(I)V
    .locals 3

    .line 2086
    sget-object v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->VALID_PAN_LIMITS:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2089
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->panLimit:I

    .line 2090
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 2091
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->fitToBounds(Z)V

    .line 2092
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    :cond_0
    return-void

    .line 2087
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid pan limit: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setParallelLoadingEnabled(Z)V
    .locals 0

    .line 2442
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->parallelLoadingEnabled:Z

    return-void
.end method

.method public final setQuickScaleEnabled(Z)V
    .locals 0

    .line 2347
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->quickScaleEnabled:Z

    return-void
.end method

.method public final setRegionDecoderClass(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2038
    new-instance v0, Lcom/tamsiree/rxui/view/scaleimage/decoder/CompatDecoderFactory;

    invoke-direct {v0, p1}, Lcom/tamsiree/rxui/view/scaleimage/decoder/CompatDecoderFactory;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->regionDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    return-void

    .line 2036
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Decoder class cannot be set to null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setRegionDecoderFactory(Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2052
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->regionDecoderFactory:Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    return-void

    .line 2050
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Decoder factory cannot be set to null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setScaleAndCenter(FLandroid/graphics/PointF;)V
    .locals 1

    const/4 v0, 0x0

    .line 2209
    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->anim:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    .line 2210
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->pendingScale:Ljava/lang/Float;

    .line 2211
    iput-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sPendingCenter:Landroid/graphics/PointF;

    .line 2212
    iput-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sRequestedCenter:Landroid/graphics/PointF;

    .line 2213
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    return-void
.end method

.method public final setTileBackgroundColor(I)V
    .locals 2

    .line 2378
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 2379
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    goto :goto_0

    .line 2381
    :cond_0
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    .line 2382
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2383
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->tileBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2385
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    return-void
.end method

.method public final setZoomEnabled(Z)V
    .locals 0

    .line 2333
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->zoomEnabled:Z

    return-void
.end method

.method public final sourceToViewCoord(FF)Landroid/graphics/PointF;
    .locals 1

    .line 1874
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 1

    .line 1888
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1891
    :cond_0
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewX(F)F

    move-result p1

    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewY(F)F

    move-result p2

    invoke-virtual {p3, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    return-object p3
.end method

.method public final sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 2

    .line 1867
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0, v0, p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final sourceToViewCoord(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 1

    .line 1881
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, v0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final viewToSourceCoord(FF)Landroid/graphics/PointF;
    .locals 1

    .line 1822
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 1

    .line 1836
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->vTranslate:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1839
    :cond_0
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceX(F)F

    move-result p1

    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceY(F)F

    move-result p2

    invoke-virtual {p3, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    return-object p3
.end method

.method public final viewToSourceCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 2

    .line 1815
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {p0, v0, p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final viewToSourceCoord(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 1

    .line 1829
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, v0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceCoord(FFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method
