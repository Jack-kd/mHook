.class Lcom/tamsiree/rxui/view/RxSeatMovie$4;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "RxSeatMovie.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatMovie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V
    .locals 0

    .line 1119
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 1122
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isOnClick:Z

    .line 1123
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 1124
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    const/4 v3, 0x0

    move v4, v3

    .line 1126
    :goto_0
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget v5, v5, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    if-ge v4, v5, :cond_6

    move v5, v3

    .line 1127
    :goto_1
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget v6, v6, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    if-ge v5, v6, :cond_5

    .line 1128
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$400(Lcom/tamsiree/rxui/view/RxSeatMovie;)I

    move-result v6

    mul-int/2addr v6, v5

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget v7, v7, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    mul-int/2addr v7, v5

    add-int/2addr v6, v7

    int-to-float v6, v6

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$500(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v7

    mul-float/2addr v6, v7

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$600(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v7

    add-float/2addr v6, v7

    float-to-int v6, v6

    int-to-float v7, v6

    .line 1129
    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v8}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$400(Lcom/tamsiree/rxui/view/RxSeatMovie;)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v9}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$500(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v9

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    float-to-int v7, v7

    .line 1131
    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v8}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$700(Lcom/tamsiree/rxui/view/RxSeatMovie;)I

    move-result v8

    mul-int/2addr v8, v4

    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget v9, v9, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    mul-int/2addr v9, v4

    add-int/2addr v8, v9

    int-to-float v8, v8

    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v9}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$300(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v9}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$800(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v9

    add-float/2addr v8, v9

    float-to-int v8, v8

    int-to-float v9, v8

    .line 1132
    iget-object v10, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v10}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$700(Lcom/tamsiree/rxui/view/RxSeatMovie;)I

    move-result v10

    int-to-float v10, v10

    iget-object v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v11}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$300(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v11

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    float-to-int v9, v9

    .line 1134
    iget-object v10, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v10}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$900(Lcom/tamsiree/rxui/view/RxSeatMovie;)Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    move-result-object v10

    if-eqz v10, :cond_4

    iget-object v10, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v10}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$900(Lcom/tamsiree/rxui/view/RxSeatMovie;)Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    move-result-object v10

    invoke-interface {v10, v4, v5}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->isValidSeat(II)Z

    move-result v10

    if-eqz v10, :cond_4

    iget-object v10, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v10}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$900(Lcom/tamsiree/rxui/view/RxSeatMovie;)Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    move-result-object v10

    invoke-interface {v10, v4, v5}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->isSold(II)Z

    move-result v10

    if-nez v10, :cond_4

    if-lt v0, v6, :cond_4

    if-gt v0, v7, :cond_4

    if-lt v2, v8, :cond_4

    if-gt v2, v9, :cond_4

    .line 1136
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v6, v4, v5}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$1000(Lcom/tamsiree/rxui/view/RxSeatMovie;II)I

    move-result v6

    .line 1137
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v7, v6}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$1100(Lcom/tamsiree/rxui/view/RxSeatMovie;Ljava/lang/Integer;)I

    move-result v6

    if-ltz v6, :cond_0

    .line 1139
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v7, v6}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$1200(Lcom/tamsiree/rxui/view/RxSeatMovie;I)V

    .line 1140
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$900(Lcom/tamsiree/rxui/view/RxSeatMovie;)Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 1141
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$900(Lcom/tamsiree/rxui/view/RxSeatMovie;)Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    move-result-object v6

    invoke-interface {v6, v4, v5}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->unCheck(II)V

    goto :goto_2

    .line 1144
    :cond_0
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget-object v6, v6, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget v7, v7, Lcom/tamsiree/rxui/view/RxSeatMovie;->maxSelected:I

    if-lt v6, v7, :cond_1

    .line 1145
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6700\u591a\u53ea\u80fd\u9009\u62e9"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iget v2, v2, Lcom/tamsiree/rxui/view/RxSeatMovie;->maxSelected:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u4e2a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1146
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1148
    :cond_1
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v6, v4, v5}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$1300(Lcom/tamsiree/rxui/view/RxSeatMovie;II)V

    .line 1149
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$900(Lcom/tamsiree/rxui/view/RxSeatMovie;)Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 1150
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$900(Lcom/tamsiree/rxui/view/RxSeatMovie;)Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    move-result-object v6

    invoke-interface {v6, v4, v5}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->checked(II)V

    .line 1154
    :cond_2
    :goto_2
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iput-boolean v1, v5, Lcom/tamsiree/rxui/view/RxSeatMovie;->isNeedDrawSeatBitmap:Z

    .line 1155
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    iput-boolean v1, v5, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverviewBitmap:Z

    .line 1156
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$300(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v5

    float-to-double v6, v5

    const-wide v8, 0x3ffb333333333333L    # 1.7

    cmpg-double v6, v6, v8

    if-gez v6, :cond_3

    .line 1159
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    int-to-float v7, v0

    iput v7, v6, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleX:F

    .line 1160
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    int-to-float v7, v2

    iput v7, v6, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleY:F

    .line 1161
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    const v7, 0x3ff33333    # 1.9f

    invoke-static {v6, v5, v7}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$1400(Lcom/tamsiree/rxui/view/RxSeatMovie;FF)V

    .line 1164
    :cond_3
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-virtual {v5}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    goto :goto_3

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_5
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 1171
    :cond_6
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
