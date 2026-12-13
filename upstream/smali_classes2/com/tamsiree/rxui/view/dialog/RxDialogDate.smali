.class public Lcom/tamsiree/rxui/view/dialog/RxDialogDate;
.super Lcom/tamsiree/rxui/view/dialog/RxDialog;
.source "RxDialogDate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;,
        Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;
    }
.end annotation


# instance fields
.field private beginYear:I

.field private curDay:I

.field private curMonth:I

.field private curYear:I

.field private divideYear:I

.field private endYear:I

.field private llType:Landroid/widget/LinearLayout;

.field private mCalendar:Ljava/util/Calendar;

.field private mCheckBoxDay:Landroid/widget/CheckBox;

.field private mDateFormat:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

.field private mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

.field private mDays:[Ljava/lang/String;

.field private mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

.field private mMonths:[Ljava/lang/String;

.field private mTvCancel:Landroid/widget/TextView;

.field private mTvSure:Landroid/widget/TextView;

.field private mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 26

    move-object/from16 v0, p0

    .line 55
    invoke-direct/range {p0 .. p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 31
    sget-object v1, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;->年月日:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    iput-object v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDateFormat:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    const/16 v1, 0xc

    .line 44
    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "01"

    aput-object v4, v2, v3

    const/4 v5, 0x1

    const-string v6, "02"

    aput-object v6, v2, v5

    const/4 v7, 0x2

    const-string v8, "03"

    aput-object v8, v2, v7

    const/4 v9, 0x3

    const-string v10, "04"

    aput-object v10, v2, v9

    const/4 v11, 0x4

    const-string v12, "05"

    aput-object v12, v2, v11

    const/4 v13, 0x5

    const-string v14, "06"

    aput-object v14, v2, v13

    const/4 v15, 0x6

    const-string v16, "07"

    aput-object v16, v2, v15

    const/16 v17, 0x7

    const-string v18, "08"

    aput-object v18, v2, v17

    const/16 v19, 0x8

    const-string v20, "09"

    aput-object v20, v2, v19

    const/16 v21, 0x9

    const-string v22, "10"

    aput-object v22, v2, v21

    const-string v23, "11"

    const/16 v24, 0xa

    aput-object v23, v2, v24

    const/16 v23, 0xb

    const-string v25, "12"

    aput-object v25, v2, v23

    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonths:[Ljava/lang/String;

    const/16 v2, 0x1f

    .line 46
    new-array v2, v2, [Ljava/lang/String;

    aput-object v4, v2, v3

    aput-object v6, v2, v5

    aput-object v8, v2, v7

    aput-object v10, v2, v9

    aput-object v12, v2, v11

    aput-object v14, v2, v13

    aput-object v16, v2, v15

    aput-object v18, v2, v17

    aput-object v20, v2, v19

    aput-object v22, v2, v21

    const-string v4, "11"

    aput-object v4, v2, v24

    const/16 v4, 0xb

    const-string v5, "12"

    aput-object v5, v2, v4

    const-string v4, "13"

    aput-object v4, v2, v1

    const/16 v1, 0xd

    const-string v4, "14"

    aput-object v4, v2, v1

    const/16 v1, 0xe

    const-string v4, "15"

    aput-object v4, v2, v1

    const/16 v1, 0xf

    const-string v4, "16"

    aput-object v4, v2, v1

    const/16 v1, 0x10

    const-string v4, "17"

    aput-object v4, v2, v1

    const/16 v1, 0x11

    const-string v4, "18"

    aput-object v4, v2, v1

    const/16 v1, 0x12

    const-string v4, "19"

    aput-object v4, v2, v1

    const/16 v1, 0x13

    const-string v4, "20"

    aput-object v4, v2, v1

    const/16 v1, 0x14

    const-string v4, "21"

    aput-object v4, v2, v1

    const/16 v1, 0x15

    const-string v4, "22"

    aput-object v4, v2, v1

    const/16 v1, 0x16

    const-string v4, "23"

    aput-object v4, v2, v1

    const/16 v1, 0x17

    const-string v4, "24"

    aput-object v4, v2, v1

    const/16 v1, 0x18

    const-string v4, "25"

    aput-object v4, v2, v1

    const/16 v1, 0x19

    const-string v4, "26"

    aput-object v4, v2, v1

    const/16 v1, 0x1a

    const-string v4, "27"

    aput-object v4, v2, v1

    const/16 v1, 0x1b

    const-string v4, "28"

    aput-object v4, v2, v1

    const/16 v1, 0x1c

    const-string v4, "29"

    aput-object v4, v2, v1

    const/16 v1, 0x1d

    const-string v4, "30"

    aput-object v4, v2, v1

    const/16 v1, 0x1e

    const-string v4, "31"

    aput-object v4, v2, v1

    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDays:[Ljava/lang/String;

    .line 50
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    .line 51
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    .line 52
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->divideYear:I

    move-object/from16 v1, p1

    .line 56
    iput-object v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mContext:Landroid/content/Context;

    .line 57
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->build()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 26

    move-object/from16 v0, p0

    .line 61
    invoke-direct/range {p0 .. p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 31
    sget-object v1, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;->年月日:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    iput-object v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDateFormat:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    const/16 v1, 0xc

    .line 44
    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "01"

    aput-object v4, v2, v3

    const/4 v5, 0x1

    const-string v6, "02"

    aput-object v6, v2, v5

    const/4 v7, 0x2

    const-string v8, "03"

    aput-object v8, v2, v7

    const/4 v9, 0x3

    const-string v10, "04"

    aput-object v10, v2, v9

    const/4 v11, 0x4

    const-string v12, "05"

    aput-object v12, v2, v11

    const/4 v13, 0x5

    const-string v14, "06"

    aput-object v14, v2, v13

    const/4 v15, 0x6

    const-string v16, "07"

    aput-object v16, v2, v15

    const/16 v17, 0x7

    const-string v18, "08"

    aput-object v18, v2, v17

    const/16 v19, 0x8

    const-string v20, "09"

    aput-object v20, v2, v19

    const/16 v21, 0x9

    const-string v22, "10"

    aput-object v22, v2, v21

    const-string v23, "11"

    const/16 v24, 0xa

    aput-object v23, v2, v24

    const/16 v23, 0xb

    const-string v25, "12"

    aput-object v25, v2, v23

    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonths:[Ljava/lang/String;

    const/16 v2, 0x1f

    .line 46
    new-array v2, v2, [Ljava/lang/String;

    aput-object v4, v2, v3

    aput-object v6, v2, v5

    aput-object v8, v2, v7

    aput-object v10, v2, v9

    aput-object v12, v2, v11

    aput-object v14, v2, v13

    aput-object v16, v2, v15

    aput-object v18, v2, v17

    aput-object v20, v2, v19

    aput-object v22, v2, v21

    const-string v4, "11"

    aput-object v4, v2, v24

    const/16 v4, 0xb

    const-string v5, "12"

    aput-object v5, v2, v4

    const-string v4, "13"

    aput-object v4, v2, v1

    const/16 v1, 0xd

    const-string v4, "14"

    aput-object v4, v2, v1

    const/16 v1, 0xe

    const-string v4, "15"

    aput-object v4, v2, v1

    const/16 v1, 0xf

    const-string v4, "16"

    aput-object v4, v2, v1

    const/16 v1, 0x10

    const-string v4, "17"

    aput-object v4, v2, v1

    const/16 v1, 0x11

    const-string v4, "18"

    aput-object v4, v2, v1

    const/16 v1, 0x12

    const-string v4, "19"

    aput-object v4, v2, v1

    const/16 v1, 0x13

    const-string v4, "20"

    aput-object v4, v2, v1

    const/16 v1, 0x14

    const-string v4, "21"

    aput-object v4, v2, v1

    const/16 v1, 0x15

    const-string v4, "22"

    aput-object v4, v2, v1

    const/16 v1, 0x16

    const-string v4, "23"

    aput-object v4, v2, v1

    const/16 v1, 0x17

    const-string v4, "24"

    aput-object v4, v2, v1

    const/16 v1, 0x18

    const-string v4, "25"

    aput-object v4, v2, v1

    const/16 v1, 0x19

    const-string v4, "26"

    aput-object v4, v2, v1

    const/16 v1, 0x1a

    const-string v4, "27"

    aput-object v4, v2, v1

    const/16 v1, 0x1b

    const-string v4, "28"

    aput-object v4, v2, v1

    const/16 v1, 0x1c

    const-string v4, "29"

    aput-object v4, v2, v1

    const/16 v1, 0x1d

    const-string v4, "30"

    aput-object v4, v2, v1

    const/16 v1, 0x1e

    const-string v4, "31"

    aput-object v4, v2, v1

    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDays:[Ljava/lang/String;

    .line 50
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    .line 51
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    .line 52
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->divideYear:I

    move-object/from16 v1, p1

    .line 62
    iput-object v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mContext:Landroid/content/Context;

    move/from16 v1, p2

    .line 63
    iput v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    .line 64
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->build()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .locals 26

    move-object/from16 v0, p0

    .line 68
    invoke-direct/range {p0 .. p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 31
    sget-object v1, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;->年月日:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    iput-object v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDateFormat:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    const/16 v1, 0xc

    .line 44
    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "01"

    aput-object v4, v2, v3

    const/4 v5, 0x1

    const-string v6, "02"

    aput-object v6, v2, v5

    const/4 v7, 0x2

    const-string v8, "03"

    aput-object v8, v2, v7

    const/4 v9, 0x3

    const-string v10, "04"

    aput-object v10, v2, v9

    const/4 v11, 0x4

    const-string v12, "05"

    aput-object v12, v2, v11

    const/4 v13, 0x5

    const-string v14, "06"

    aput-object v14, v2, v13

    const/4 v15, 0x6

    const-string v16, "07"

    aput-object v16, v2, v15

    const/16 v17, 0x7

    const-string v18, "08"

    aput-object v18, v2, v17

    const/16 v19, 0x8

    const-string v20, "09"

    aput-object v20, v2, v19

    const/16 v21, 0x9

    const-string v22, "10"

    aput-object v22, v2, v21

    const-string v23, "11"

    const/16 v24, 0xa

    aput-object v23, v2, v24

    const/16 v23, 0xb

    const-string v25, "12"

    aput-object v25, v2, v23

    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonths:[Ljava/lang/String;

    const/16 v2, 0x1f

    .line 46
    new-array v2, v2, [Ljava/lang/String;

    aput-object v4, v2, v3

    aput-object v6, v2, v5

    aput-object v8, v2, v7

    aput-object v10, v2, v9

    aput-object v12, v2, v11

    aput-object v14, v2, v13

    aput-object v16, v2, v15

    aput-object v18, v2, v17

    aput-object v20, v2, v19

    aput-object v22, v2, v21

    const-string v4, "11"

    aput-object v4, v2, v24

    const/16 v4, 0xb

    const-string v5, "12"

    aput-object v5, v2, v4

    const-string v4, "13"

    aput-object v4, v2, v1

    const/16 v1, 0xd

    const-string v4, "14"

    aput-object v4, v2, v1

    const/16 v1, 0xe

    const-string v4, "15"

    aput-object v4, v2, v1

    const/16 v1, 0xf

    const-string v4, "16"

    aput-object v4, v2, v1

    const/16 v1, 0x10

    const-string v4, "17"

    aput-object v4, v2, v1

    const/16 v1, 0x11

    const-string v4, "18"

    aput-object v4, v2, v1

    const/16 v1, 0x12

    const-string v4, "19"

    aput-object v4, v2, v1

    const/16 v1, 0x13

    const-string v4, "20"

    aput-object v4, v2, v1

    const/16 v1, 0x14

    const-string v4, "21"

    aput-object v4, v2, v1

    const/16 v1, 0x15

    const-string v4, "22"

    aput-object v4, v2, v1

    const/16 v1, 0x16

    const-string v4, "23"

    aput-object v4, v2, v1

    const/16 v1, 0x17

    const-string v4, "24"

    aput-object v4, v2, v1

    const/16 v1, 0x18

    const-string v4, "25"

    aput-object v4, v2, v1

    const/16 v1, 0x19

    const-string v4, "26"

    aput-object v4, v2, v1

    const/16 v1, 0x1a

    const-string v4, "27"

    aput-object v4, v2, v1

    const/16 v1, 0x1b

    const-string v4, "28"

    aput-object v4, v2, v1

    const/16 v1, 0x1c

    const-string v4, "29"

    aput-object v4, v2, v1

    const/16 v1, 0x1d

    const-string v4, "30"

    aput-object v4, v2, v1

    const/16 v1, 0x1e

    const-string v4, "31"

    aput-object v4, v2, v1

    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDays:[Ljava/lang/String;

    .line 50
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    .line 51
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    .line 52
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->divideYear:I

    move-object/from16 v1, p1

    .line 69
    iput-object v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mContext:Landroid/content/Context;

    move/from16 v1, p2

    .line 70
    iput v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    move/from16 v1, p3

    .line 71
    iput v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    .line 72
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->build()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 76
    invoke-direct/range {p0 .. p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 31
    sget-object v2, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;->年月日:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDateFormat:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    const/16 v2, 0xc

    .line 44
    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "01"

    aput-object v5, v3, v4

    const/4 v6, 0x1

    const-string v7, "02"

    aput-object v7, v3, v6

    const/4 v8, 0x2

    const-string v9, "03"

    aput-object v9, v3, v8

    const/4 v10, 0x3

    const-string v11, "04"

    aput-object v11, v3, v10

    const/4 v12, 0x4

    const-string v13, "05"

    aput-object v13, v3, v12

    const/4 v14, 0x5

    const-string v15, "06"

    aput-object v15, v3, v14

    const/16 v16, 0x6

    const-string v17, "07"

    aput-object v17, v3, v16

    const/16 v18, 0x7

    const-string v19, "08"

    aput-object v19, v3, v18

    const/16 v20, 0x8

    const-string v21, "09"

    aput-object v21, v3, v20

    const/16 v22, 0x9

    const-string v23, "10"

    aput-object v23, v3, v22

    const-string v24, "11"

    const/16 v25, 0xa

    aput-object v24, v3, v25

    const/16 v24, 0xb

    const-string v26, "12"

    aput-object v26, v3, v24

    iput-object v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonths:[Ljava/lang/String;

    const/16 v3, 0x1f

    .line 46
    new-array v3, v3, [Ljava/lang/String;

    aput-object v5, v3, v4

    aput-object v7, v3, v6

    aput-object v9, v3, v8

    aput-object v11, v3, v10

    aput-object v13, v3, v12

    aput-object v15, v3, v14

    aput-object v17, v3, v16

    aput-object v19, v3, v18

    aput-object v21, v3, v20

    aput-object v23, v3, v22

    const-string v5, "11"

    aput-object v5, v3, v25

    const/16 v5, 0xb

    const-string v6, "12"

    aput-object v6, v3, v5

    const-string v5, "13"

    aput-object v5, v3, v2

    const/16 v2, 0xd

    const-string v5, "14"

    aput-object v5, v3, v2

    const/16 v2, 0xe

    const-string v5, "15"

    aput-object v5, v3, v2

    const/16 v2, 0xf

    const-string v5, "16"

    aput-object v5, v3, v2

    const/16 v2, 0x10

    const-string v5, "17"

    aput-object v5, v3, v2

    const/16 v2, 0x11

    const-string v5, "18"

    aput-object v5, v3, v2

    const/16 v2, 0x12

    const-string v5, "19"

    aput-object v5, v3, v2

    const/16 v2, 0x13

    const-string v5, "20"

    aput-object v5, v3, v2

    const/16 v2, 0x14

    const-string v5, "21"

    aput-object v5, v3, v2

    const/16 v2, 0x15

    const-string v5, "22"

    aput-object v5, v3, v2

    const/16 v2, 0x16

    const-string v5, "23"

    aput-object v5, v3, v2

    const/16 v2, 0x17

    const-string v5, "24"

    aput-object v5, v3, v2

    const/16 v2, 0x18

    const-string v5, "25"

    aput-object v5, v3, v2

    const/16 v2, 0x19

    const-string v5, "26"

    aput-object v5, v3, v2

    const/16 v2, 0x1a

    const-string v5, "27"

    aput-object v5, v3, v2

    const/16 v2, 0x1b

    const-string v5, "28"

    aput-object v5, v3, v2

    const/16 v2, 0x1c

    const-string v5, "29"

    aput-object v5, v3, v2

    const/16 v2, 0x1d

    const-string v5, "30"

    aput-object v5, v3, v2

    const/16 v2, 0x1e

    const-string v5, "31"

    aput-object v5, v3, v2

    iput-object v3, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDays:[Ljava/lang/String;

    .line 50
    iput v4, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    .line 51
    iput v4, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    .line 52
    iput v4, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->divideYear:I

    move-object/from16 v2, p1

    .line 77
    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mContext:Landroid/content/Context;

    .line 78
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->build()V

    .line 79
    iput-object v1, v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDateFormat:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    .line 80
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->setDateFormat(Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->updateDays(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    return-void
.end method

.method private build()V
    .locals 13

    .line 128
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCalendar:Ljava/util/Calendar;

    .line 129
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$layout;->dialog_year_month_day:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 131
    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$1;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;)V

    .line 138
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCalendar:Ljava/util/Calendar;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    iput v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curYear:I

    .line 139
    iget v4, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    if-nez v4, :cond_0

    add-int/lit16 v4, v2, -0x96

    .line 140
    iput v4, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    .line 142
    :cond_0
    iget v4, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    if-nez v4, :cond_1

    .line 143
    iput v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    .line 145
    :cond_1
    iget v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    iget v4, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    if-le v2, v4, :cond_2

    .line 146
    iput v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    .line 150
    :cond_2
    sget v2, Lcom/tamsiree/rxui/R$id;->wheelView_year:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    iput-object v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    .line 151
    sget v4, Lcom/tamsiree/rxui/R$drawable;->transparent_bg:I

    invoke-virtual {v2, v4}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setBackgroundResource(I)V

    .line 152
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    sget v4, Lcom/tamsiree/rxui/R$drawable;->transparent_bg:I

    invoke-virtual {v2, v4}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setWheelBackground(I)V

    .line 153
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    sget v4, Lcom/tamsiree/rxui/R$drawable;->wheel_val_holo:I

    invoke-virtual {v2, v4}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setWheelForeground(I)V

    .line 154
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    const v4, -0x252325

    const v5, -0x77252325

    const v6, 0xdadcdb

    invoke-virtual {v2, v4, v5, v6}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setShadowColor(III)V

    .line 155
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    new-instance v7, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;

    iget-object v9, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mContext:Landroid/content/Context;

    iget v10, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    iget v11, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    sub-int v12, v11, v10

    move-object v8, p0

    invoke-direct/range {v7 .. v12}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;Landroid/content/Context;III)V

    invoke-virtual {v2, v7}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setViewAdapter(Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;)V

    .line 156
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    iget v7, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    iget v9, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    sub-int/2addr v7, v9

    invoke-virtual {v2, v7}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setCurrentItem(I)V

    .line 157
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-virtual {v2, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->addChangingListener(Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelChangedListener;)V

    .line 161
    sget v2, Lcom/tamsiree/rxui/R$id;->wheelView_month:I

    .line 162
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    iput-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    .line 163
    sget v7, Lcom/tamsiree/rxui/R$drawable;->transparent_bg:I

    invoke-virtual {v2, v7}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setBackgroundResource(I)V

    .line 164
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    sget v7, Lcom/tamsiree/rxui/R$drawable;->transparent_bg:I

    invoke-virtual {v2, v7}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setWheelBackground(I)V

    .line 165
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    sget v7, Lcom/tamsiree/rxui/R$drawable;->wheel_val_holo:I

    invoke-virtual {v2, v7}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setWheelForeground(I)V

    .line 166
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-virtual {v2, v4, v5, v6}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setShadowColor(III)V

    .line 167
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCalendar:Ljava/util/Calendar;

    const/4 v7, 0x2

    invoke-virtual {v2, v7}, Ljava/util/Calendar;->get(I)I

    move-result v2

    iput v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curMonth:I

    .line 168
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    new-instance v7, Lcom/tamsiree/rxui/view/dialog/wheel/DateArrayAdapter;

    iget-object v9, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mContext:Landroid/content/Context;

    iget-object v10, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonths:[Ljava/lang/String;

    iget v11, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curMonth:I

    invoke-direct {v7, v9, v10, v11}, Lcom/tamsiree/rxui/view/dialog/wheel/DateArrayAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;I)V

    invoke-virtual {v2, v7}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setViewAdapter(Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;)V

    .line 169
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    iget v7, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curMonth:I

    invoke-virtual {v2, v7}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setCurrentItem(I)V

    .line 170
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-virtual {v2, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->addChangingListener(Lcom/tamsiree/rxui/view/dialog/wheel/OnWheelChangedListener;)V

    .line 174
    sget v1, Lcom/tamsiree/rxui/R$id;->wheelView_day:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    iput-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    .line 175
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    iget-object v7, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-direct {p0, v2, v7, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->updateDays(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V

    .line 176
    iget-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCalendar:Ljava/util/Calendar;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    iput v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curDay:I

    .line 177
    iget-object v2, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setCurrentItem(I)V

    .line 178
    iget-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    sget v2, Lcom/tamsiree/rxui/R$drawable;->transparent_bg:I

    invoke-virtual {v1, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setBackgroundResource(I)V

    .line 179
    iget-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    sget v2, Lcom/tamsiree/rxui/R$drawable;->transparent_bg:I

    invoke-virtual {v1, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setWheelBackground(I)V

    .line 180
    iget-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    sget v2, Lcom/tamsiree/rxui/R$drawable;->wheel_val_holo:I

    invoke-virtual {v1, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setWheelForeground(I)V

    .line 181
    iget-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-virtual {v1, v4, v5, v6}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setShadowColor(III)V

    .line 183
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_sure:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mTvSure:Landroid/widget/TextView;

    .line 184
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_cancel:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mTvCancel:Landroid/widget/TextView;

    .line 185
    sget v1, Lcom/tamsiree/rxui/R$id;->ll_month_type:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->llType:Landroid/widget/LinearLayout;

    .line 187
    sget v1, Lcom/tamsiree/rxui/R$id;->checkBox_day:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    iput-object v1, v8, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCheckBoxDay:Landroid/widget/CheckBox;

    .line 188
    new-instance v2, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$2;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$2;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;)V

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 200
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x11

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 201
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private getDays()[Ljava/lang/String;
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDays:[Ljava/lang/String;

    return-object v0
.end method

.method private getMonths()[Ljava/lang/String;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonths:[Ljava/lang/String;

    return-object v0
.end method

.method private updateDays(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V
    .locals 9

    .line 291
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCalendar:Ljava/util/Calendar;

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getCurrentItem()I

    move-result v2

    add-int/2addr v1, v2

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 292
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCalendar:Ljava/util/Calendar;

    const/4 v1, 0x2

    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getCurrentItem()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Calendar;->set(II)V

    .line 293
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCalendar:Ljava/util/Calendar;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->getActualMaximum(I)I

    .line 294
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getCurrentItem()I

    move-result p1

    add-int/2addr v0, p1

    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getCurrentItem()I

    move-result p1

    add-int/2addr p1, v2

    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/RxTimeTool;->getDaysByYearMonth(II)I

    move-result v7

    .line 295
    new-instance v3, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mContext:Landroid/content/Context;

    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCalendar:Ljava/util/Calendar;

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    add-int/lit8 v8, p1, -0x1

    const/4 v6, 0x1

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateNumericAdapter;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogDate;Landroid/content/Context;III)V

    invoke-virtual {p3, v3}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setViewAdapter(Lcom/tamsiree/rxui/view/dialog/wheel/WheelViewAdapter;)V

    .line 296
    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getCurrentItem()I

    move-result p1

    add-int/2addr p1, v2

    invoke-static {v7, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    sub-int/2addr p1, v2

    .line 297
    invoke-virtual {p3, p1, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->setCurrentItem(IZ)V

    return-void
.end method


# virtual methods
.method public getBeginYear()I
    .locals 1

    .line 268
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    return v0
.end method

.method public getCancleView()Landroid/widget/TextView;
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mTvCancel:Landroid/widget/TextView;

    return-object v0
.end method

.method public getCheckBoxDay()Landroid/widget/CheckBox;
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCheckBoxDay:Landroid/widget/CheckBox;

    return-object v0
.end method

.method public getCurDay()I
    .locals 1

    .line 237
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curDay:I

    return v0
.end method

.method public getCurMonth()I
    .locals 1

    .line 233
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curMonth:I

    return v0
.end method

.method public getCurYear()I
    .locals 1

    .line 213
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curYear:I

    return v0
.end method

.method public getDateCN()Ljava/lang/String;
    .locals 4

    .line 85
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$3;->$SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogDate$DateFormat:[I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDateFormat:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u6708"

    const-string v3, "\u5e74"

    if-eq v0, v1, :cond_0

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getSelectorYear()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getSelectorMonth()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getSelectorDay()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u65e5"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 87
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getSelectorYear()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getSelectorMonth()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDateEN()Ljava/lang/String;
    .locals 4

    .line 100
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$3;->$SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogDate$DateFormat:[I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDateFormat:Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const-string v2, "-"

    if-eq v0, v1, :cond_0

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curYear:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonths:[Ljava/lang/String;

    iget v3, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curMonth:I

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDays:[Ljava/lang/String;

    iget v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curDay:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 102
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curYear:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonths:[Ljava/lang/String;

    iget v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->curMonth:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDayView()Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mDayView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    return-object v0
.end method

.method public getDivideYear()I
    .locals 1

    .line 276
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->divideYear:I

    return v0
.end method

.method public getEndYear()I
    .locals 1

    .line 272
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->endYear:I

    return v0
.end method

.method public getMonthView()Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mMonthView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    return-object v0
.end method

.method public getSelectorDay()Ljava/lang/String;
    .locals 2

    .line 263
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getDays()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getDayView()Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getCurrentItem()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getSelectorMonth()Ljava/lang/String;
    .locals 2

    .line 259
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getMonths()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getMonthView()Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getCurrentItem()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getSelectorYear()I
    .locals 2

    .line 255
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->beginYear:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getYearView()Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getCurrentItem()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getSureView()Landroid/widget/TextView;
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mTvSure:Landroid/widget/TextView;

    return-object v0
.end method

.method public getYearView()Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mYearView:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    return-object v0
.end method

.method public setDateFormat(Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;)V
    .locals 2

    .line 113
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$3;->$SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogDate$DateFormat:[I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate$DateFormat;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 120
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->llType:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 121
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCheckBoxDay:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 115
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->llType:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 116
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->mCheckBoxDay:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method

.method public setOnCancelClick(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 284
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getCancleView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnSureClick(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 280
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogDate;->getSureView()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
