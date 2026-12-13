.class Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;
.super Landroidx/core/view/AccessibilityDelegateCompat;
.source "CustomViewPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyAccessibilityDelegate"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)V
    .locals 0

    .line 3029
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-direct {p0}, Landroidx/core/view/AccessibilityDelegateCompat;-><init>()V

    return-void
.end method

.method private canScroll()Z
    .locals 2

    .line 3082
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$200(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$200(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 3033
    invoke-super {p0, p1, p2}, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    .line 3034
    const-class p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    .line 3036
    invoke-static {p2}, Landroidx/core/view/accessibility/AccessibilityEventCompat;->asRecord(Landroid/view/accessibility/AccessibilityEvent;)Landroidx/core/view/accessibility/AccessibilityRecordCompat;

    move-result-object p1

    .line 3037
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->canScroll()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/core/view/accessibility/AccessibilityRecordCompat;->setScrollable(Z)V

    .line 3038
    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result p2

    const/16 v0, 0x1000

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    .line 3039
    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$200(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)Landroidx/viewpager/widget/PagerAdapter;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 3040
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$200(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)Landroidx/viewpager/widget/PagerAdapter;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result p2

    invoke-virtual {p1, p2}, Landroidx/core/view/accessibility/AccessibilityRecordCompat;->setItemCount(I)V

    .line 3041
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$300(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroidx/core/view/accessibility/AccessibilityRecordCompat;->setFromIndex(I)V

    .line 3042
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$300(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroidx/core/view/accessibility/AccessibilityRecordCompat;->setToIndex(I)V

    :cond_0
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
    .locals 1

    .line 3048
    invoke-super {p0, p1, p2}, Landroidx/core/view/AccessibilityDelegateCompat;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V

    .line 3049
    const-class p1, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClassName(Ljava/lang/CharSequence;)V

    .line 3050
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->canScroll()Z

    move-result p1

    invoke-virtual {p2, p1}, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setScrollable(Z)V

    .line 3051
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x1000

    .line 3052
    invoke-virtual {p2, p1}, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->addAction(I)V

    .line 3054
    :cond_0
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x2000

    .line 3055
    invoke-virtual {p2, p1}, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->addAction(I)V

    :cond_1
    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 1

    .line 3061
    invoke-super {p0, p1, p2, p3}, Landroidx/core/view/AccessibilityDelegateCompat;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p1

    const/4 p3, 0x1

    if-eqz p1, :cond_0

    return p3

    :cond_0
    const/16 p1, 0x1000

    const/4 v0, 0x0

    if-eq p2, p1, :cond_3

    const/16 p1, 0x2000

    if-eq p2, p1, :cond_1

    return v0

    .line 3072
    :cond_1
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 3073
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$300(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)I

    move-result p2

    sub-int/2addr p2, p3

    invoke-virtual {p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItem(I)V

    return p3

    :cond_2
    return v0

    .line 3066
    :cond_3
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-virtual {p1, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->canScrollHorizontally(I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 3067
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$MyAccessibilityDelegate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->access$300(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;)I

    move-result p2

    add-int/2addr p2, p3

    invoke-virtual {p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->setCurrentItem(I)V

    return p3

    :cond_4
    return v0
.end method
