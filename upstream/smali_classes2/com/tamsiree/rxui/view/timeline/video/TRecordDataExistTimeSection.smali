.class public Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;
.super Ljava/lang/Object;
.source "TRecordDataExistTimeSection.java"


# static fields
.field private static mostLeftDayZeroTime:J = 0x7fffffffffffffffL

.field private static mostRightDayZeroTime:J = -0x1L


# instance fields
.field private coverDateZeroOClockList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private endTimeInMillisecond:J

.field private startTimeInMillisecond:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->coverDateZeroOClockList:Ljava/util/List;

    .line 23
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->startTimeInMillisecond:J

    .line 24
    iput-wide p3, p0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->endTimeInMillisecond:J

    .line 26
    sget-wide v0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->mostLeftDayZeroTime:J

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    .line 27
    sput-wide p1, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->mostLeftDayZeroTime:J

    .line 30
    :cond_0
    sget-wide v0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->mostRightDayZeroTime:J

    cmp-long v0, p3, v0

    if-lez v0, :cond_1

    .line 31
    sput-wide p3, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->mostRightDayZeroTime:J

    .line 34
    :cond_1
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 35
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 37
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 38
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " 00:00:00"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 40
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 41
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 44
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    .line 45
    invoke-virtual {v1, p2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p2

    .line 47
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide p3

    .line 48
    :goto_0
    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    cmp-long p1, p3, v0

    if-gtz p1, :cond_2

    .line 49
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->coverDateZeroOClockList:Ljava/util/List;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/32 v0, 0x5265c00

    add-long/2addr p3, v0

    goto :goto_0

    :cond_2
    return-void

    :catch_0
    move-exception p1

    .line 53
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public getCoverDateZeroOClockList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->coverDateZeroOClockList:Ljava/util/List;

    return-object v0
.end method

.method public getEndTimeInMillisecond()J
    .locals 2

    .line 62
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->endTimeInMillisecond:J

    return-wide v0
.end method

.method public getStartTimeInMillisecond()J
    .locals 2

    .line 58
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->startTimeInMillisecond:J

    return-wide v0
.end method
