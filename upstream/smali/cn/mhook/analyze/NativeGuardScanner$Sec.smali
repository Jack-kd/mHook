.class final Lcn/mhook/analyze/NativeGuardScanner$Sec;
.super Ljava/lang/Object;
.source "NativeGuardScanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/NativeGuardScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Sec"
.end annotation


# instance fields
.field addr:J

.field entsize:J

.field info:I

.field link:J

.field name:Ljava/lang/String;

.field off:J

.field size:J

.field type:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/analyze/NativeGuardScanner-IA;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/analyze/NativeGuardScanner$Sec;-><init>()V

    return-void
.end method
