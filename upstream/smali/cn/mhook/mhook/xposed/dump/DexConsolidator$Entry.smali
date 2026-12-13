.class Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;
.super Ljava/lang/Object;
.source "DexConsolidator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/dump/DexConsolidator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Entry"
.end annotation


# instance fields
.field classes:I

.field content:Ljava/lang/String;

.field data:[B

.field empty:I

.field family:Ljava/lang/String;

.field file:Ljava/io/File;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    .line 94
    iput v0, p0, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;->empty:I

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/mhook/xposed/dump/DexConsolidator-IA;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/mhook/xposed/dump/DexConsolidator$Entry;-><init>()V

    return-void
.end method
