.class public Lcn/mhook/protect/ProtectConfig$Opt;
.super Ljava/lang/Object;
.source "ProtectConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/protect/ProtectConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Opt"
.end annotation


# instance fields
.field public final group:Ljava/lang/String;

.field public final key:Ljava/lang/String;

.field public final minTier:I

.field public final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcn/mhook/protect/ProtectConfig$Opt;->group:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lcn/mhook/protect/ProtectConfig$Opt;->key:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lcn/mhook/protect/ProtectConfig$Opt;->title:Ljava/lang/String;

    .line 41
    iput p4, p0, Lcn/mhook/protect/ProtectConfig$Opt;->minTier:I

    return-void
.end method
