.class public Lnet/dongliu/apk/parser/struct/ResValue$ResDataCOMPLEX;
.super Ljava/lang/Object;
.source "ResValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ResDataCOMPLEX"
.end annotation


# static fields
.field public static final MANTISSA_MASK:I = 0xffffff

.field public static final MANTISSA_SHIFT:S = 0x8s

.field public static final RADIX_0p23:S = 0x3s

.field public static final RADIX_16p7:S = 0x1s

.field public static final RADIX_23p0:S = 0x0s

.field public static final RADIX_8p15:S = 0x2s

.field public static final RADIX_MASK:S = 0x3s

.field public static final RADIX_SHIFT:S = 0x4s

.field public static final UNIT_DIP:S = 0x1s

.field public static final UNIT_FRACTION:S = 0x0s

.field public static final UNIT_FRACTION_PARENT:S = 0x1s

.field public static final UNIT_IN:S = 0x4s

.field public static final UNIT_MASK:S = 0xfs

.field public static final UNIT_MM:S = 0x5s

.field public static final UNIT_PT:S = 0x3s

.field public static final UNIT_PX:S = 0x0s

.field public static final UNIT_SHIFT:S = 0x0s

.field public static final UNIT_SP:S = 0x2s


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
