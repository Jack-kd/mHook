.class public Lcom/lxj/xpopup/XPopup$Builder;
.super Ljava/lang/Object;
.source "XPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/XPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private final popupInfo:Lcom/lxj/xpopup/core/PopupInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Lcom/lxj/xpopup/core/PopupInfo;

    invoke-direct {v0}, Lcom/lxj/xpopup/core/PopupInfo;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    .line 86
    iput-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/XPopup$Builder;)Lcom/lxj/xpopup/core/PopupInfo;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p0
.end method


# virtual methods
.method public asAttachList([Ljava/lang/String;[IIILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .locals 2

    .line 515
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->AttachView:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 516
    new-instance v0, Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/impl/AttachListPopupView;-><init>(Landroid/content/Context;)V

    .line 517
    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/impl/AttachListPopupView;->setStringData([Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/AttachListPopupView;

    move-result-object p1

    .line 518
    invoke-virtual {p1, p3, p4}, Lcom/lxj/xpopup/impl/AttachListPopupView;->setOffsetXAndY(II)Lcom/lxj/xpopup/impl/AttachListPopupView;

    move-result-object p1

    .line 519
    invoke-virtual {p1, p5}, Lcom/lxj/xpopup/impl/AttachListPopupView;->setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/AttachListPopupView;

    move-result-object p1

    .line 520
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asAttachList([Ljava/lang/String;[ILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .locals 6

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    .line 525
    invoke-virtual/range {v0 .. v5}, Lcom/lxj/xpopup/XPopup$Builder;->asAttachList([Ljava/lang/String;[IIILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/AttachListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 7

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    .line 488
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 7

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    .line 496
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 1

    .line 478
    sget-object p5, Lcom/lxj/xpopup/enums/PopupType;->Bottom:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, p5}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 479
    new-instance p5, Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {p5, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;-><init>(Landroid/content/Context;)V

    .line 480
    invoke-virtual {p5, p1, p2, p3}, Lcom/lxj/xpopup/impl/BottomListPopupView;->setStringData(Ljava/lang/CharSequence;[Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    .line 481
    invoke-virtual {p1, p4}, Lcom/lxj/xpopup/impl/BottomListPopupView;->setCheckedPosition(I)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    .line 482
    invoke-virtual {p1, p6}, Lcom/lxj/xpopup/impl/BottomListPopupView;->setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    .line 483
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[ILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 7

    const/4 v4, -0x1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p4

    .line 492
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .locals 7

    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    move-object v6, p5

    .line 500
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .locals 6

    const/4 v3, 0x0

    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    .line 443
    invoke-virtual/range {v0 .. v5}, Lcom/lxj/xpopup/XPopup$Builder;->asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .locals 2

    .line 433
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 434
    new-instance v0, Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/impl/CenterListPopupView;-><init>(Landroid/content/Context;)V

    .line 435
    invoke-virtual {v0, p1, p2, p3}, Lcom/lxj/xpopup/impl/CenterListPopupView;->setStringData(Ljava/lang/CharSequence;[Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    .line 436
    invoke-virtual {p1, p4}, Lcom/lxj/xpopup/impl/CenterListPopupView;->setCheckedPosition(I)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    .line 437
    invoke-virtual {p1, p5}, Lcom/lxj/xpopup/impl/CenterListPopupView;->setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    .line 438
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[ILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .locals 6

    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 447
    invoke-virtual/range {v0 .. v5}, Lcom/lxj/xpopup/XPopup$Builder;->asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;)Lcom/lxj/xpopup/impl/ConfirmPopupView;
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    .line 387
    invoke-virtual/range {v0 .. v7}, Lcom/lxj/xpopup/XPopup$Builder;->asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;Z)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/ConfirmPopupView;
    .locals 8

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    move-object v6, p4

    .line 383
    invoke-virtual/range {v0 .. v7}, Lcom/lxj/xpopup/XPopup$Builder;->asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;Z)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;Z)Lcom/lxj/xpopup/impl/ConfirmPopupView;
    .locals 2

    .line 371
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 372
    new-instance v0, Lcom/lxj/xpopup/impl/ConfirmPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/impl/ConfirmPopupView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 373
    invoke-virtual {v0, p1, p2, v1}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->setTitleContent(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 374
    invoke-virtual {v0, p3}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->setCancelText(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 375
    invoke-virtual {v0, p4}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->setConfirmText(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 376
    invoke-virtual {v0, p5, p6}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->setListener(Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    if-eqz p7, :cond_0

    .line 377
    invoke-virtual {v0}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->hideCancelBtn()Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 378
    :cond_0
    iget-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object v0
.end method

.method public asCustom(Lcom/lxj/xpopup/core/BasePopupView;)Lcom/lxj/xpopup/core/BasePopupView;
    .locals 1

    .line 620
    instance-of v0, p1, Lcom/lxj/xpopup/core/CenterPopupView;

    if-eqz v0, :cond_0

    .line 621
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    goto :goto_0

    .line 622
    :cond_0
    instance-of v0, p1, Lcom/lxj/xpopup/core/BottomPopupView;

    if-eqz v0, :cond_1

    .line 623
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Bottom:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    goto :goto_0

    .line 624
    :cond_1
    instance-of v0, p1, Lcom/lxj/xpopup/core/AttachPopupView;

    if-eqz v0, :cond_2

    .line 625
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->AttachView:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    goto :goto_0

    .line 626
    :cond_2
    instance-of v0, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    if-eqz v0, :cond_3

    .line 627
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    goto :goto_0

    .line 628
    :cond_3
    instance-of v0, p1, Lcom/lxj/xpopup/core/PositionPopupView;

    if-eqz v0, :cond_4

    .line 629
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Position:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 631
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v0, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asImageViewer(Landroid/widget/ImageView;ILjava/util/List;Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ImageView;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;",
            "Lcom/lxj/xpopup/interfaces/XPopupImageLoader;",
            ")",
            "Lcom/lxj/xpopup/core/ImageViewerPopupView;"
        }
    .end annotation

    const/4 v8, -0x1

    const/4 v9, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    .line 581
    invoke-virtual/range {v0 .. v11}, Lcom/lxj/xpopup/XPopup$Builder;->asImageViewer(Landroid/widget/ImageView;ILjava/util/List;ZZIIIZLcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asImageViewer(Landroid/widget/ImageView;ILjava/util/List;ZZIIIZLcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ImageView;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;ZZIIIZ",
            "Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;",
            "Lcom/lxj/xpopup/interfaces/XPopupImageLoader;",
            ")",
            "Lcom/lxj/xpopup/core/ImageViewerPopupView;"
        }
    .end annotation

    .line 603
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 604
    new-instance v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;-><init>(Landroid/content/Context;)V

    .line 605
    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSrcView(Landroid/widget/ImageView;I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 606
    invoke-virtual {p1, p3}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setImageUrls(Ljava/util/List;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 607
    invoke-virtual {p1, p4}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 608
    invoke-virtual {p1, p5}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowPlaceholder(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 609
    invoke-virtual {p1, p6}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 610
    invoke-virtual {p1, p7}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderStrokeColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 611
    invoke-virtual {p1, p8}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderRadius(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 612
    invoke-virtual {p1, p9}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveButton(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 613
    invoke-virtual {p1, p10}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSrcViewUpdateListener(Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 614
    invoke-virtual {p1, p11}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setXPopupImageLoader(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 615
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asImageViewer(Landroid/widget/ImageView;Ljava/lang/Object;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .locals 2

    .line 535
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 536
    new-instance v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;-><init>(Landroid/content/Context;)V

    .line 537
    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSingleSrcView(Landroid/widget/ImageView;Ljava/lang/Object;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 538
    invoke-virtual {p1, p3}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setXPopupImageLoader(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 539
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asImageViewer(Landroid/widget/ImageView;Ljava/lang/Object;ZIIIZLcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .locals 2

    .line 557
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 558
    new-instance v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;-><init>(Landroid/content/Context;)V

    .line 559
    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSingleSrcView(Landroid/widget/ImageView;Ljava/lang/Object;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 560
    invoke-virtual {p1, p3}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 561
    invoke-virtual {p1, p4}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 562
    invoke-virtual {p1, p5}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderStrokeColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 563
    invoke-virtual {p1, p6}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderRadius(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 564
    invoke-virtual {p1, p7}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveButton(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 565
    invoke-virtual {p1, p8}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setXPopupImageLoader(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 566
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .locals 7

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    .line 420
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .locals 7

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    .line 416
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 412
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .locals 2

    .line 402
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 403
    new-instance v0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;-><init>(Landroid/content/Context;)V

    .line 404
    invoke-virtual {v0, p1, p2, p4}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->setTitleContent(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 405
    iput-object p3, v0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->inputContent:Ljava/lang/CharSequence;

    .line 406
    invoke-virtual {v0, p5, p6}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->setListener(Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)V

    .line 407
    iget-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object v0
.end method

.method public asLoading()Lcom/lxj/xpopup/impl/LoadingPopupView;
    .locals 1

    const/4 v0, 0x0

    .line 464
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->asLoading(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/LoadingPopupView;

    move-result-object v0

    return-object v0
.end method

.method public asLoading(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/LoadingPopupView;
    .locals 2

    .line 456
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 457
    new-instance v0, Lcom/lxj/xpopup/impl/LoadingPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/impl/LoadingPopupView;-><init>(Landroid/content/Context;)V

    .line 458
    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/impl/LoadingPopupView;->setTitle(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/LoadingPopupView;

    move-result-object p1

    .line 459
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v0, p1, Lcom/lxj/xpopup/impl/LoadingPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public atView(Landroid/view/View;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->atView:Landroid/view/View;

    return-object p0
.end method

.method public autoDismiss(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;

    return-object p0
.end method

.method public autoFocusEditText(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoFocusEditText:Z

    return-object p0
.end method

.method public autoOpenSoftInput(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    return-object p0
.end method

.method public customAnimator(Lcom/lxj/xpopup/animator/PopupAnimator;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->customAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    return-object p0
.end method

.method public dismissOnBackPressed(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnBackPressed:Ljava/lang/Boolean;

    return-object p0
.end method

.method public dismissOnTouchOutside(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    return-object p0
.end method

.method public enableDrag(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Ljava/lang/Boolean;

    return-object p0
.end method

.method public hasShadowBg(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    return-object p0
.end method

.method public hasStatusBarShadow(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    return-object p0
.end method

.method public isCenterHorizontal(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z

    return-object p0
.end method

.method public isDarkTheme(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    return-object p0
.end method

.method public isRequestFocus(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z

    return-object p0
.end method

.method public maxHeight(I)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxHeight:I

    return-object p0
.end method

.method public maxWidth(I)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    return-object p0
.end method

.method public moveUpToKeyboard(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isMoveUpToKeyboard:Ljava/lang/Boolean;

    return-object p0
.end method

.method public offsetX(I)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    return-object p0
.end method

.method public offsetY(I)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    return-object p0
.end method

.method public popupAnimation(Lcom/lxj/xpopup/enums/PopupAnimation;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    return-object p0
.end method

.method public popupPosition(Lcom/lxj/xpopup/enums/PopupPosition;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    return-object p0
.end method

.method public popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupType:Lcom/lxj/xpopup/enums/PopupType;

    return-object p0
.end method

.method public setPopupCallback(Lcom/lxj/xpopup/interfaces/XPopupCallback;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 353
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    return-object p0
.end method

.method public watchView(Landroid/view/View;)Lcom/lxj/xpopup/XPopup$Builder;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->watchView:Landroid/view/View;

    .line 157
    iget-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->watchView:Landroid/view/View;

    new-instance v0, Lcom/lxj/xpopup/XPopup$Builder$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/XPopup$Builder$1;-><init>(Lcom/lxj/xpopup/XPopup$Builder;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p0
.end method
