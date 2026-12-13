.class public Lcn/mhook/analyze/DexAnalyzer$HookPoint;
.super Ljava/lang/Object;
.source "DexAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/DexAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HookPoint"
.end annotation


# instance fields
.field public className:Ljava/lang/String;

.field public methodName:Ljava/lang/String;

.field public resultData:Ljava/lang/String;

.field public returnType:Ljava/lang/String;

.field public source:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
