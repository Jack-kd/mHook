.class Lorg/jf/smali/SmaliMethodParameter$1;
.super Ljava/lang/Object;
.source "SmaliMethodParameter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/SmaliMethodParameter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/jf/smali/WithRegister;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 62
    check-cast p1, Lorg/jf/smali/WithRegister;

    check-cast p2, Lorg/jf/smali/WithRegister;

    invoke-virtual {p0, p1, p2}, Lorg/jf/smali/SmaliMethodParameter$1;->compare(Lorg/jf/smali/WithRegister;Lorg/jf/smali/WithRegister;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/jf/smali/WithRegister;Lorg/jf/smali/WithRegister;)I
    .locals 0

    .line 64
    invoke-interface {p1}, Lorg/jf/smali/WithRegister;->getRegister()I

    move-result p1

    invoke-interface {p2}, Lorg/jf/smali/WithRegister;->getRegister()I

    move-result p2

    invoke-static {p1, p2}, Lcom/google/common/primitives/Ints;->compare(II)I

    move-result p1

    return p1
.end method
