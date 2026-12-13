.class public final synthetic Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcn/mhook/protect/DexStringEncrypt$Throwing;


# instance fields
.field public final synthetic f$0:Ljava/util/zip/ZipFile;

.field public final synthetic f$1:Ljava/util/zip/ZipEntry;

.field public final synthetic f$2:[I


# direct methods
.method public synthetic constructor <init>(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;->f$0:Ljava/util/zip/ZipFile;

    iput-object p2, p0, Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;->f$1:Ljava/util/zip/ZipEntry;

    iput-object p3, p0, Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;->f$2:[I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;->f$0:Ljava/util/zip/ZipFile;

    iget-object v1, p0, Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;->f$1:Ljava/util/zip/ZipEntry;

    iget-object v2, p0, Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;->f$2:[I

    invoke-static {v0, v1, v2}, Lcn/mhook/protect/DexStringEncrypt;->lambda$encryptApk$0(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;[I)[B

    move-result-object v0

    return-object v0
.end method
