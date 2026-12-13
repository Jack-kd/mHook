.class public abstract Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;
.super Ljava/lang/Object;
.source "InkPageIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "StartPredicate"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

.field thresholdValue:F


# direct methods
.method constructor <init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)V
    .locals 0

    .line 732
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;->this$0:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 733
    iput p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;->thresholdValue:F

    return-void
.end method


# virtual methods
.method abstract shouldStart(F)Z
.end method
