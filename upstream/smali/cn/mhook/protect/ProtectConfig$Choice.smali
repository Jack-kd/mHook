.class public Lcn/mhook/protect/ProtectConfig$Choice;
.super Ljava/lang/Object;
.source "ProtectConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/protect/ProtectConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Choice"
.end annotation


# instance fields
.field public final def:Ljava/lang/String;

.field public final key:Ljava/lang/String;

.field public final title:Ljava/lang/String;

.field public final values:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lcn/mhook/protect/ProtectConfig$Choice;->key:Ljava/lang/String;

    .line 97
    iput-object p2, p0, Lcn/mhook/protect/ProtectConfig$Choice;->title:Ljava/lang/String;

    .line 98
    iput-object p3, p0, Lcn/mhook/protect/ProtectConfig$Choice;->values:[Ljava/lang/String;

    .line 99
    iput-object p4, p0, Lcn/mhook/protect/ProtectConfig$Choice;->def:Ljava/lang/String;

    return-void
.end method
