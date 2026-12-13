.class public Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;
.super Ljava/lang/Object;
.source "RxEasingInterpolator.java"

# interfaces
.implements Landroid/animation/TimeInterpolator;


# instance fields
.field private final ease:Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;->ease:Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;

    return-void
.end method


# virtual methods
.method public getEase()Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;->ease:Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;

    return-object v0
.end method

.method public getInterpolation(F)F
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;->ease:Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingProvider;->get(Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;F)F

    move-result p1

    return p1
.end method
