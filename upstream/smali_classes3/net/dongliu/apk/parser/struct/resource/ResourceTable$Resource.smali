.class public Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;
.super Ljava/lang/Object;
.source "ResourceTable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/resource/ResourceTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Resource"
.end annotation


# instance fields
.field private resourceEntry:Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

.field private type:Lnet/dongliu/apk/parser/struct/resource/Type;

.field private typeSpec:Lnet/dongliu/apk/parser/struct/resource/TypeSpec;


# direct methods
.method public constructor <init>(Lnet/dongliu/apk/parser/struct/resource/TypeSpec;Lnet/dongliu/apk/parser/struct/resource/Type;Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;)V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->typeSpec:Lnet/dongliu/apk/parser/struct/resource/TypeSpec;

    .line 100
    iput-object p2, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->type:Lnet/dongliu/apk/parser/struct/resource/Type;

    .line 101
    iput-object p3, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->resourceEntry:Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    return-void
.end method


# virtual methods
.method public getResourceEntry()Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;
    .locals 1

    .line 113
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->resourceEntry:Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    return-object v0
.end method

.method public getType()Lnet/dongliu/apk/parser/struct/resource/Type;
    .locals 1

    .line 109
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->type:Lnet/dongliu/apk/parser/struct/resource/Type;

    return-object v0
.end method

.method public getTypeSpec()Lnet/dongliu/apk/parser/struct/resource/TypeSpec;
    .locals 1

    .line 105
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->typeSpec:Lnet/dongliu/apk/parser/struct/resource/TypeSpec;

    return-object v0
.end method
