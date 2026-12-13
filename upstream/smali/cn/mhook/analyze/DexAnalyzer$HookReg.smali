.class final Lcn/mhook/analyze/DexAnalyzer$HookReg;
.super Ljava/lang/Object;
.source "DexAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/DexAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HookReg"
.end annotation


# instance fields
.field anonClass:Ljava/lang/String;

.field className:Ljava/lang/String;

.field constret:Lcn/mhook/analyze/DexAnalyzer$Val;

.field hasResult:Z

.field methodName:Ljava/lang/String;

.field pkg:Ljava/lang/String;

.field resultVal:Lcn/mhook/analyze/DexAnalyzer$Val;

.field sourceClass:Ljava/lang/String;

.field sourceMethod:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
