.class public Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;
.super Ljava/lang/Object;
.source "RxRotateBarBasic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxRotateBarBasic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Rate"
.end annotation


# instance fields
.field private startAngle:F

.field private sweepAngle:F

.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxRotateBarBasic;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/RxRotateBarBasic;FF)V
    .locals 0

    .line 299
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;->this$0:Lcom/tamsiree/rxui/view/RxRotateBarBasic;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 300
    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;->startAngle:F

    .line 301
    iput p3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;->sweepAngle:F

    return-void
.end method


# virtual methods
.method public drawArc(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    .locals 6

    .line 305
    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;->startAngle:F

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;->sweepAngle:F

    const/4 v4, 0x0

    move-object v0, p1

    move-object v1, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method
