.class public Lcn/mhook/analyze/DexAnalyzer$AppConfig;
.super Ljava/lang/Object;
.source "DexAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/DexAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppConfig"
.end annotation


# instance fields
.field public appName:Ljava/lang/String;

.field public description:Ljava/lang/String;

.field public final hooks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/analyze/DexAnalyzer$HookPoint;",
            ">;"
        }
    .end annotation
.end field

.field public packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->packageName:Ljava/lang/String;

    .line 58
    iput-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->appName:Ljava/lang/String;

    .line 59
    iput-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->description:Ljava/lang/String;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->hooks:Ljava/util/List;

    return-void
.end method
