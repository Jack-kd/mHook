.class Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$PointEvaluator;
.super Ljava/lang/Object;
.source "TSectionTabLayout.java"

# interfaces
.implements Landroid/animation/TypeEvaluator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PointEvaluator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/animation/TypeEvaluator<",
        "Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)V
    .locals 0

    .line 752
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$PointEvaluator;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(FLcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;)Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;
    .locals 3

    .line 755
    iget v0, p2, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    iget v1, p3, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    iget v2, p2, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    .line 756
    iget v1, p2, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    iget p3, p3, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    iget p2, p2, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    sub-float/2addr p3, p2

    mul-float/2addr p1, p3

    add-float/2addr v1, p1

    .line 757
    new-instance p1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$PointEvaluator;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-direct {p1, p2}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;-><init>(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)V

    .line 758
    iput v0, p1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->left:F

    .line 759
    iput v1, p1, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;->right:F

    return-object p1
.end method

.method public bridge synthetic evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 752
    check-cast p2, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    check-cast p3, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$PointEvaluator;->evaluate(FLcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;)Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$IndicatorPoint;

    move-result-object p1

    return-object p1
.end method
