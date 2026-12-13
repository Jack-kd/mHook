.class public Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$FloatValues;
.super Ljava/lang/Object;
.source "ChangeUpdateListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "FloatValues"
.end annotation


# instance fields
.field public mFrom:F

.field public mTo:F

.field final synthetic this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;


# direct methods
.method public constructor <init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;FF)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$FloatValues;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput p2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$FloatValues;->mFrom:F

    .line 58
    iput p3, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$FloatValues;->mTo:F

    return-void
.end method
