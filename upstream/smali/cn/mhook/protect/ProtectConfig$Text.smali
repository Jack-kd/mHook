.class public Lcn/mhook/protect/ProtectConfig$Text;
.super Ljava/lang/Object;
.source "ProtectConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/protect/ProtectConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Text"
.end annotation


# instance fields
.field public final hint:Ljava/lang/String;

.field public final key:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    iput-object p1, p0, Lcn/mhook/protect/ProtectConfig$Text;->key:Ljava/lang/String;

    .line 119
    iput-object p2, p0, Lcn/mhook/protect/ProtectConfig$Text;->title:Ljava/lang/String;

    .line 120
    iput-object p3, p0, Lcn/mhook/protect/ProtectConfig$Text;->hint:Ljava/lang/String;

    return-void
.end method
