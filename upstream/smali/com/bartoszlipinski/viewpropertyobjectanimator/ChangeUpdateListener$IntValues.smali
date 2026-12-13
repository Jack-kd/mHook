.class public Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;
.super Ljava/lang/Object;
.source "ChangeUpdateListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "IntValues"
.end annotation


# instance fields
.field public mFrom:I

.field public mTo:I

.field final synthetic this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;


# direct methods
.method public constructor <init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->this$0:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput p2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    .line 48
    iput p3, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    return-void
.end method
