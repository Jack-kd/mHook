.class public Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;
.super Ljava/lang/Object;
.source "TVideoTimelineTickCriterion.java"


# instance fields
.field private dataPattern:Ljava/lang/String;

.field private keyTickInSecond:I

.field private minTickInSecond:I

.field private totalSecondsInOneScreen:I

.field private viewLength:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataPattern()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->dataPattern:Ljava/lang/String;

    return-object v0
.end method

.method public getKeyTickInSecond()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->keyTickInSecond:I

    return v0
.end method

.method public getMinTickInSecond()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->minTickInSecond:I

    return v0
.end method

.method public getTotalSecondsInOneScreen()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->totalSecondsInOneScreen:I

    return v0
.end method

.method public getViewLength()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->viewLength:I

    return v0
.end method

.method public setDataPattern(Ljava/lang/String;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->dataPattern:Ljava/lang/String;

    return-void
.end method

.method public setKeyTickInSecond(I)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->keyTickInSecond:I

    return-void
.end method

.method public setMinTickInSecond(I)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->minTickInSecond:I

    return-void
.end method

.method public setTotalSecondsInOneScreen(I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->totalSecondsInOneScreen:I

    return-void
.end method

.method public setViewLength(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->viewLength:I

    return-void
.end method
