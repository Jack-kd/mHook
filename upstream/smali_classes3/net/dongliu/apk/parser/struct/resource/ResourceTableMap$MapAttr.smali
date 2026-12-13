.class public Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap$MapAttr;
.super Ljava/lang/Object;
.source "ResourceTableMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MapAttr"
.end annotation


# static fields
.field public static final FEW:I = 0x1000008

.field public static final L10N:I = 0x1000003

.field public static final MANY:I = 0x1000009

.field public static final MAX:I = 0x1000002

.field public static final MIN:I = 0x1000001

.field public static final ONE:I = 0x1000006

.field public static final OTHER:I = 0x1000004

.field public static final TWO:I = 0x1000007

.field public static final TYPE:I = 0x1000000

.field public static final ZERO:I = 0x1000005


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static makeArray(I)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    const/high16 v0, 0x2000000

    or-int/2addr p0, v0

    return p0
.end method
