.class Lcn/mhook/overlay/AssistCore$PanelDrag;
.super Ljava/lang/Object;
.source "AssistCore.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/overlay/AssistCore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PanelDrag"
.end annotation


# instance fields
.field private downX:I

.field private downY:I

.field private startX:F

.field private startY:F


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 669
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/overlay/AssistCore-IA;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/overlay/AssistCore$PanelDrag;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 675
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    return v0

    .line 683
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iget v1, p0, Lcn/mhook/overlay/AssistCore$PanelDrag;->downX:I

    sub-int/2addr p1, v1

    .line 684
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget v1, p0, Lcn/mhook/overlay/AssistCore$PanelDrag;->downY:I

    sub-int/2addr p2, v1

    .line 685
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0x8

    if-gt v1, v2, :cond_1

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-le v1, v2, :cond_2

    .line 686
    :cond_1
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetpanelLp()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v2, p0, Lcn/mhook/overlay/AssistCore$PanelDrag;->startX:F

    float-to-int v2, v2

    add-int/2addr v2, p1

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 687
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetpanelLp()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget v1, p0, Lcn/mhook/overlay/AssistCore$PanelDrag;->startY:F

    float-to-int v1, v1

    add-int/2addr v1, p2

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 689
    :try_start_0
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetwm()Landroid/view/WindowManager;

    move-result-object p1

    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetpanel()Landroid/view/View;

    move-result-object p2

    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetpanelLp()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {p1, p2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return v0

    .line 677
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcn/mhook/overlay/AssistCore$PanelDrag;->downX:I

    .line 678
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcn/mhook/overlay/AssistCore$PanelDrag;->downY:I

    .line 679
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetpanelLp()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    int-to-float p1, p1

    iput p1, p0, Lcn/mhook/overlay/AssistCore$PanelDrag;->startX:F

    .line 680
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetpanelLp()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    int-to-float p1, p1

    iput p1, p0, Lcn/mhook/overlay/AssistCore$PanelDrag;->startY:F

    return v0
.end method
