.class public Lnet/dongliu/apk/parser/struct/signingv2/ApkSigningBlock;
.super Ljava/lang/Object;
.source "ApkSigningBlock.java"


# static fields
.field public static final MAGIC:Ljava/lang/String; = "APK Sig Block 42"

.field public static final SIGNING_V2_ID:I = 0x7109871a


# instance fields
.field private signerBlocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/signingv2/ApkSigningBlock;->signerBlocks:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getSignerBlocks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;",
            ">;"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/signingv2/ApkSigningBlock;->signerBlocks:Ljava/util/List;

    return-object v0
.end method
