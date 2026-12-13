.class public final Lcom/tamsiree/rxkit/RxTimeTool;
.super Ljava/lang/Object;
.source "RxTimeTool.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRxTimeTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RxTimeTool.kt\ncom/tamsiree/rxkit/RxTimeTool\n*L\n1#1,693:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0010\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u000c\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0014\u001a\u00020\u00102\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0008H\u0007J\u0010\u0010\u0016\u001a\u00020\u000c2\u0006\u0010\u0017\u001a\u00020\u0008H\u0007J\u001c\u0010\u0018\u001a\u00020\u00102\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00082\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u0004H\u0007J\u0012\u0010\u001a\u001a\u00020\u000c2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0010H\u0007J\u0010\u0010\u001b\u001a\u00020\u00102\u0006\u0010\u001c\u001a\u00020\u000cH\u0007J\u0010\u0010\u0012\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u0004H\u0007J\u0012\u0010\u001d\u001a\u00020\u00102\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0010H\u0007J\u001c\u0010\u001e\u001a\u00020\u00102\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u00102\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0010H\u0007J\u0018\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020!2\u0006\u0010#\u001a\u00020!H\u0007J\u001a\u0010$\u001a\u00020\u000c2\u0006\u0010\u0017\u001a\u00020\u00082\u0008\u0010%\u001a\u0004\u0018\u00010&H\u0007J\u001c\u0010$\u001a\u00020\u000c2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00102\u0008\u0010%\u001a\u0004\u0018\u00010&H\u0007J$\u0010$\u001a\u00020\u000c2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00102\u0008\u0010%\u001a\u0004\u0018\u00010&2\u0006\u0010\u0019\u001a\u00020\u0004H\u0007J\"\u0010\'\u001a\u00020\u000c2\u0006\u0010(\u001a\u00020\u00082\u0006\u0010)\u001a\u00020\u00082\u0008\u0010%\u001a\u0004\u0018\u00010&H\u0007J&\u0010\'\u001a\u00020\u000c2\u0008\u0010*\u001a\u0004\u0018\u00010\u00102\u0008\u0010(\u001a\u0004\u0018\u00010\u00102\u0008\u0010%\u001a\u0004\u0018\u00010&H\u0007J.\u0010\'\u001a\u00020\u000c2\u0008\u0010*\u001a\u0004\u0018\u00010\u00102\u0008\u0010(\u001a\u0004\u0018\u00010\u00102\u0008\u0010%\u001a\u0004\u0018\u00010&2\u0006\u0010\u0019\u001a\u00020\u0004H\u0007J\u0012\u0010+\u001a\u00020\u00102\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0010H\u0007J\u0010\u0010,\u001a\u00020-2\u0006\u0010\"\u001a\u00020!H\u0007J\u0010\u0010.\u001a\u00020\u00082\u0006\u0010\u001c\u001a\u00020\u000cH\u0007J\u001a\u0010/\u001a\u00020\u00102\u0006\u0010\u001c\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u0004H\u0007J\u001a\u00100\u001a\u00020\u000c2\u0006\u0010\u001c\u001a\u00020\u000c2\u0008\u0010%\u001a\u0004\u0018\u00010&H\u0007J\u001c\u00101\u001a\u00020\u00102\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u00102\u0008\u00102\u001a\u0004\u0018\u00010\u0008H\u0007J\u001c\u00103\u001a\u00020\u00082\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00102\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u0004H\u0007J\u001e\u00103\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u00102\u0008\u00104\u001a\u0004\u0018\u00010\u0010H\u0007J\u001c\u00105\u001a\u00020\u000c2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00102\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u0004H\u0007J\u001c\u00106\u001a\u00020\u00102\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u00102\u0008\u00104\u001a\u0004\u0018\u00010\u0010H\u0007J\u0012\u00107\u001a\u00020!2\u0008\u00108\u001a\u0004\u0018\u00010\u0010H\u0007J\u001a\u00107\u001a\u00020!2\u0008\u00108\u001a\u0004\u0018\u00010\u00102\u0006\u00101\u001a\u00020\u0004H\u0007R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\u00088F\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u000b\u001a\u00020\u000c8F\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\u00108FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0011\u0010\u0002\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u00069"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxTimeTool;",
        "",
        "()V",
        "DEFAULT_SDF",
        "Ljava/text/SimpleDateFormat;",
        "getDEFAULT_SDF",
        "()Ljava/text/SimpleDateFormat;",
        "curTimeDate",
        "Ljava/util/Date;",
        "getCurTimeDate",
        "()Ljava/util/Date;",
        "curTimeMills",
        "",
        "getCurTimeMills",
        "()J",
        "curTimeString",
        "",
        "curTimeString$annotations",
        "getCurTimeString",
        "()Ljava/lang/String;",
        "Date2Timestamp",
        "mDate",
        "date2Milliseconds",
        "time",
        "date2String",
        "format",
        "formatSeconds",
        "formatTime",
        "milliseconds",
        "getCurrentDateTime",
        "getDate",
        "times",
        "getDaysByYearMonth",
        "",
        "year",
        "month",
        "getIntervalByNow",
        "unit",
        "Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;",
        "getIntervalTime",
        "time1",
        "time2",
        "time0",
        "getYestoryDate",
        "isLeapYear",
        "",
        "milliseconds2Date",
        "milliseconds2String",
        "milliseconds2Unit",
        "simpleDateFormat",
        "date",
        "string2Date",
        "datess",
        "string2Milliseconds",
        "string2Timestamp",
        "stringForWeek",
        "strDate",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field private static final DEFAULT_SDF:Ljava/text/SimpleDateFormat;

.field public static final INSTANCE:Lcom/tamsiree/rxkit/RxTimeTool;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Lcom/tamsiree/rxkit/RxTimeTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxTimeTool;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/RxTimeTool;->INSTANCE:Lcom/tamsiree/rxkit/RxTimeTool;

    .line 180
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/tamsiree/rxkit/RxTimeTool;->DEFAULT_SDF:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final Date2Timestamp(Ljava/util/Date;)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-nez p0, :cond_0

    .line 529
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "(this as java.lang.Strin\u2026ing(startIndex, endIndex)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_1
    new-instance p0, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type java.lang.String"

    invoke-direct {p0, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic curTimeString$annotations()V
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static final date2Milliseconds(Ljava/util/Date;)J
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "time"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 283
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public static final date2String(Ljava/util/Date;)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, v0, v1, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->date2String$default(Ljava/util/Date;Ljava/text/SimpleDateFormat;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final date2String(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "format"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 272
    invoke-virtual {p1, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format.format(time)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic date2String$default(Ljava/util/Date;Ljava/text/SimpleDateFormat;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    .line 271
    sget-object p1, Lcom/tamsiree/rxkit/RxTimeTool;->DEFAULT_SDF:Ljava/text/SimpleDateFormat;

    :cond_0
    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxTimeTool;->date2String(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final formatSeconds(Ljava/lang/String;)J
    .locals 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 627
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 628
    const-string v1, "GMT+0"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    const-wide/16 v1, 0x0

    .line 632
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    const-string v0, "sdf.parse(time)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 633
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    .line 635
    const-string p0, "\u65f6\u95f4\u6233"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v1

    :catch_0
    move-exception p0

    .line 637
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    return-wide v1
.end method

.method public static final formatTime(J)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 613
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 614
    const-string v1, "GMT+0"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 615
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "sdf.format(milliseconds)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final getCurTimeString()Ljava/lang/String;
    .locals 3

    .line 407
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2, v1}, Lcom/tamsiree/rxkit/RxTimeTool;->date2String$default(Ljava/util/Date;Ljava/text/SimpleDateFormat;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final getCurTimeString(Ljava/text/SimpleDateFormat;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "format"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 419
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-static {v0, p0}, Lcom/tamsiree/rxkit/RxTimeTool;->date2String(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getCurrentDateTime(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 574
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-static {p0, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->simpleDateFormat(Ljava/lang/String;Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getDate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 588
    new-instance v0, Ljava/util/Date;

    sget-object v1, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v1, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->stringToInt(Ljava/lang/String;)I

    move-result p0

    int-to-long v1, p0

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->simpleDateFormat(Ljava/lang/String;Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getDaysByYearMonth(II)I
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 647
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x1

    .line 648
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->set(II)V

    const/4 p0, 0x2

    sub-int/2addr p1, v1

    .line 649
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->set(II)V

    const/4 p0, 0x5

    .line 650
    invoke-virtual {v0, p0, v1}, Ljava/util/Calendar;->set(II)V

    const/4 p1, -0x1

    .line 651
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->roll(II)V

    .line 652
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    return p0
.end method

.method public static final getIntervalByNow(Ljava/lang/String;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;)J
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 449
    sget-object v0, Lcom/tamsiree/rxkit/RxTimeTool;->DEFAULT_SDF:Ljava/text/SimpleDateFormat;

    invoke-static {p0, p1, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->getIntervalByNow(Ljava/lang/String;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;Ljava/text/SimpleDateFormat;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final getIntervalByNow(Ljava/lang/String;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;Ljava/text/SimpleDateFormat;)J
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "format"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 470
    invoke-static {}, Lcom/tamsiree/rxkit/RxTimeTool;->getCurTimeString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxTimeTool;->getIntervalTime(Ljava/lang/String;Ljava/lang/String;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;Ljava/text/SimpleDateFormat;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final getIntervalByNow(Ljava/util/Date;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;)J
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "time"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 490
    sget-object v0, Lcom/tamsiree/rxkit/RxTimeTool;->INSTANCE:Lcom/tamsiree/rxkit/RxTimeTool;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxTimeTool;->getCurTimeDate()Ljava/util/Date;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lcom/tamsiree/rxkit/RxTimeTool;->getIntervalTime(Ljava/util/Date;Ljava/util/Date;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final getIntervalTime(Ljava/lang/String;Ljava/lang/String;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;)J
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 342
    sget-object v0, Lcom/tamsiree/rxkit/RxTimeTool;->DEFAULT_SDF:Ljava/text/SimpleDateFormat;

    invoke-static {p0, p1, p2, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->getIntervalTime(Ljava/lang/String;Ljava/lang/String;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;Ljava/text/SimpleDateFormat;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final getIntervalTime(Ljava/lang/String;Ljava/lang/String;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;Ljava/text/SimpleDateFormat;)J
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "format"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 364
    invoke-static {p0, p3}, Lcom/tamsiree/rxkit/RxTimeTool;->string2Milliseconds(Ljava/lang/String;Ljava/text/SimpleDateFormat;)J

    move-result-wide v0

    .line 365
    invoke-static {p1, p3}, Lcom/tamsiree/rxkit/RxTimeTool;->string2Milliseconds(Ljava/lang/String;Ljava/text/SimpleDateFormat;)J

    move-result-wide p0

    sub-long/2addr v0, p0

    .line 364
    invoke-static {v0, v1, p2}, Lcom/tamsiree/rxkit/RxTimeTool;->milliseconds2Unit(JLcom/tamsiree/rxkit/RxConstTool$TimeUnit;)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final getIntervalTime(Ljava/util/Date;Ljava/util/Date;Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;)J
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "time1"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "time2"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 386
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxTimeTool;->date2Milliseconds(Ljava/util/Date;)J

    move-result-wide v0

    .line 387
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxTimeTool;->date2Milliseconds(Ljava/util/Date;)J

    move-result-wide p0

    sub-long/2addr v0, p0

    .line 386
    invoke-static {v0, v1, p2}, Lcom/tamsiree/rxkit/RxTimeTool;->milliseconds2Unit(JLcom/tamsiree/rxkit/RxConstTool$TimeUnit;)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final getYestoryDate(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 599
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, -0x1

    .line 600
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 601
    const-string v1, "calendar"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->simpleDateFormat(Ljava/lang/String;Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final isLeapYear(I)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 502
    rem-int/lit8 v0, p0, 0x4

    if-nez v0, :cond_0

    rem-int/lit8 v0, p0, 0x64

    if-nez v0, :cond_1

    :cond_0
    rem-int/lit16 p0, p0, 0x190

    if-nez p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static final milliseconds2Date(J)Ljava/util/Date;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 294
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public static final milliseconds2String(J)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->milliseconds2String$default(JLjava/text/SimpleDateFormat;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final milliseconds2String(JLjava/text/SimpleDateFormat;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "format"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 201
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p2, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format.format(Date(milliseconds))"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic milliseconds2String$default(JLjava/text/SimpleDateFormat;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 200
    sget-object p2, Lcom/tamsiree/rxkit/RxTimeTool;->DEFAULT_SDF:Ljava/text/SimpleDateFormat;

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/tamsiree/rxkit/RxTimeTool;->milliseconds2String(JLjava/text/SimpleDateFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final milliseconds2Unit(JLcom/tamsiree/rxkit/RxConstTool$TimeUnit;)J
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-nez p2, :cond_0

    goto :goto_0

    .line 312
    :cond_0
    sget-object v0, Lcom/tamsiree/rxkit/RxTimeTool$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/tamsiree/rxkit/RxConstTool$TimeUnit;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_5

    const/4 v0, 0x2

    if-eq p2, v0, :cond_4

    const/4 v0, 0x3

    if-eq p2, v0, :cond_3

    const/4 v0, 0x4

    if-eq p2, v0, :cond_2

    const/4 v0, 0x5

    if-eq p2, v0, :cond_1

    :goto_0
    const-wide/16 p0, -0x1

    return-wide p0

    :cond_1
    const p2, 0x5265c00

    int-to-long v0, p2

    .line 317
    div-long/2addr p0, v0

    return-wide p0

    :cond_2
    const p2, 0x36ee80

    int-to-long v0, p2

    .line 316
    div-long/2addr p0, v0

    return-wide p0

    :cond_3
    const p2, 0xea60

    int-to-long v0, p2

    .line 315
    div-long/2addr p0, v0

    return-wide p0

    :cond_4
    const/16 p2, 0x3e8

    int-to-long v0, p2

    .line 314
    div-long/2addr p0, v0

    :cond_5
    return-wide p0
.end method

.method public static final simpleDateFormat(Ljava/lang/String;Ljava/util/Date;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 515
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->isNullString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 516
    const-string p0, "yyyy-MM-dd HH:mm:ss SSS"

    .line 518
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "SimpleDateFormat(format).format(date)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final string2Date(Ljava/lang/String;)Ljava/util/Date;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, v0, v1, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->string2Date$default(Ljava/lang/String;Ljava/text/SimpleDateFormat;ILjava/lang/Object;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static final string2Date(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Date;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 542
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 543
    move-object v1, p0

    check-cast v1, Ljava/util/Date;

    .line 545
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    .line 547
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    return-object p0
.end method

.method public static final string2Date(Ljava/lang/String;Ljava/text/SimpleDateFormat;)Ljava/util/Date;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "format"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 250
    new-instance v0, Ljava/util/Date;

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxTimeTool;->string2Milliseconds(Ljava/lang/String;Ljava/text/SimpleDateFormat;)J

    move-result-wide p0

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public static synthetic string2Date$default(Ljava/lang/String;Ljava/text/SimpleDateFormat;ILjava/lang/Object;)Ljava/util/Date;
    .locals 0

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    .line 249
    sget-object p1, Lcom/tamsiree/rxkit/RxTimeTool;->DEFAULT_SDF:Ljava/text/SimpleDateFormat;

    :cond_0
    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxTimeTool;->string2Date(Ljava/lang/String;Ljava/text/SimpleDateFormat;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static final string2Milliseconds(Ljava/lang/String;)J
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, v0, v1, v0}, Lcom/tamsiree/rxkit/RxTimeTool;->string2Milliseconds$default(Ljava/lang/String;Ljava/text/SimpleDateFormat;ILjava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static final string2Milliseconds(Ljava/lang/String;Ljava/text/SimpleDateFormat;)J
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "format"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 224
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    const-string p1, "format.parse(time)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    move-exception p0

    .line 226
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method public static synthetic string2Milliseconds$default(Ljava/lang/String;Ljava/text/SimpleDateFormat;ILjava/lang/Object;)J
    .locals 0

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    .line 222
    sget-object p1, Lcom/tamsiree/rxkit/RxTimeTool;->DEFAULT_SDF:Ljava/text/SimpleDateFormat;

    :cond_0
    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxTimeTool;->string2Milliseconds(Ljava/lang/String;Ljava/text/SimpleDateFormat;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final string2Timestamp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 561
    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxTimeTool;->string2Date(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    .line 562
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxTimeTool;->Date2Timestamp(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final stringForWeek(Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 665
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 666
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 667
    const-string v2, "c"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 p0, 0x7

    .line 668
    invoke-virtual {v1, p0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return p0

    .line 671
    :cond_0
    invoke-virtual {v1, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    sub-int/2addr p0, v2

    return p0
.end method

.method public static final stringForWeek(Ljava/lang/String;Ljava/text/SimpleDateFormat;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "simpleDateFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 685
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 686
    const-string v1, "c"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 p0, 0x7

    .line 687
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    return p0

    .line 690
    :cond_0
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    sub-int/2addr p0, v1

    return p0
.end method


# virtual methods
.method public final getCurTimeDate()Ljava/util/Date;
    .locals 1

    .line 430
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    return-object v0
.end method

.method public final getCurTimeMills()J
    .locals 2

    .line 396
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getDEFAULT_SDF()Ljava/text/SimpleDateFormat;
    .locals 1

    .line 180
    sget-object v0, Lcom/tamsiree/rxkit/RxTimeTool;->DEFAULT_SDF:Ljava/text/SimpleDateFormat;

    return-object v0
.end method
