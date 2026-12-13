.class public Lnet/dongliu/apk/parser/struct/dex/DexHeader;
.super Ljava/lang/Object;
.source "DexHeader.java"


# static fields
.field public static final kSHA1DigestLen:I = 0x14

.field public static final kSHA1DigestOutputLen:I = 0x29


# instance fields
.field private classDefsOff:J

.field private classDefsSize:I

.field private dataOff:J

.field private dataSize:I

.field private fieldIdsOff:J

.field private fieldIdsSize:I

.field private fileSize:J

.field private headerSize:J

.field private linkOff:J

.field private linkSize:J

.field private mapOff:J

.field private methodIdsOff:J

.field private methodIdsSize:I

.field private protoIdsOff:J

.field private protoIdsSize:I

.field private signature:[B

.field private stringIdsOff:J

.field private stringIdsSize:I

.field private typeIdsOff:J

.field private typeIdsSize:I

.field private version:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getClassDefsOff()J
    .locals 2

    .line 208
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->classDefsOff:J

    return-wide v0
.end method

.method public getClassDefsSize()I
    .locals 1

    .line 200
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->classDefsSize:I

    return v0
.end method

.method public getDataOff()J
    .locals 2

    .line 224
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->dataOff:J

    return-wide v0
.end method

.method public getDataSize()I
    .locals 1

    .line 216
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->dataSize:I

    return v0
.end method

.method public getFieldIdsOff()J
    .locals 2

    .line 176
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->fieldIdsOff:J

    return-wide v0
.end method

.method public getFieldIdsSize()I
    .locals 1

    .line 168
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->fieldIdsSize:I

    return v0
.end method

.method public getFileSize()J
    .locals 2

    .line 80
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->fileSize:J

    return-wide v0
.end method

.method public getHeaderSize()J
    .locals 2

    .line 88
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->headerSize:J

    return-wide v0
.end method

.method public getLinkOff()J
    .locals 2

    .line 104
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->linkOff:J

    return-wide v0
.end method

.method public getLinkSize()J
    .locals 2

    .line 96
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->linkSize:J

    return-wide v0
.end method

.method public getMapOff()J
    .locals 2

    .line 112
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->mapOff:J

    return-wide v0
.end method

.method public getMethodIdsOff()J
    .locals 2

    .line 192
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->methodIdsOff:J

    return-wide v0
.end method

.method public getMethodIdsSize()I
    .locals 1

    .line 184
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->methodIdsSize:I

    return v0
.end method

.method public getProtoIdsOff()J
    .locals 2

    .line 160
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->protoIdsOff:J

    return-wide v0
.end method

.method public getProtoIdsSize()I
    .locals 1

    .line 152
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->protoIdsSize:I

    return v0
.end method

.method public getSignature()[B
    .locals 1

    .line 72
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->signature:[B

    return-object v0
.end method

.method public getStringIdsOff()J
    .locals 2

    .line 128
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->stringIdsOff:J

    return-wide v0
.end method

.method public getStringIdsSize()I
    .locals 1

    .line 120
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->stringIdsSize:I

    return v0
.end method

.method public getTypeIdsOff()J
    .locals 2

    .line 144
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->typeIdsOff:J

    return-wide v0
.end method

.method public getTypeIdsSize()I
    .locals 1

    .line 136
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->typeIdsSize:I

    return v0
.end method

.method public getVersion()I
    .locals 1

    .line 64
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->version:I

    return v0
.end method

.method public setClassDefsOff(J)V
    .locals 0

    .line 212
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->classDefsOff:J

    return-void
.end method

.method public setClassDefsSize(I)V
    .locals 0

    .line 204
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->classDefsSize:I

    return-void
.end method

.method public setDataOff(J)V
    .locals 0

    .line 228
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->dataOff:J

    return-void
.end method

.method public setDataSize(I)V
    .locals 0

    .line 220
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->dataSize:I

    return-void
.end method

.method public setFieldIdsOff(J)V
    .locals 0

    .line 180
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->fieldIdsOff:J

    return-void
.end method

.method public setFieldIdsSize(I)V
    .locals 0

    .line 172
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->fieldIdsSize:I

    return-void
.end method

.method public setFileSize(J)V
    .locals 0

    .line 84
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->fileSize:J

    return-void
.end method

.method public setHeaderSize(J)V
    .locals 0

    .line 92
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->headerSize:J

    return-void
.end method

.method public setLinkOff(J)V
    .locals 0

    .line 108
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->linkOff:J

    return-void
.end method

.method public setLinkSize(J)V
    .locals 0

    .line 100
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->linkSize:J

    return-void
.end method

.method public setMapOff(J)V
    .locals 0

    .line 116
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->mapOff:J

    return-void
.end method

.method public setMethodIdsOff(J)V
    .locals 0

    .line 196
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->methodIdsOff:J

    return-void
.end method

.method public setMethodIdsSize(I)V
    .locals 0

    .line 188
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->methodIdsSize:I

    return-void
.end method

.method public setProtoIdsOff(J)V
    .locals 0

    .line 164
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->protoIdsOff:J

    return-void
.end method

.method public setProtoIdsSize(I)V
    .locals 0

    .line 156
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->protoIdsSize:I

    return-void
.end method

.method public setSignature([B)V
    .locals 0

    .line 76
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->signature:[B

    return-void
.end method

.method public setStringIdsOff(J)V
    .locals 0

    .line 132
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->stringIdsOff:J

    return-void
.end method

.method public setStringIdsSize(I)V
    .locals 0

    .line 124
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->stringIdsSize:I

    return-void
.end method

.method public setTypeIdsOff(J)V
    .locals 0

    .line 148
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->typeIdsOff:J

    return-void
.end method

.method public setTypeIdsSize(I)V
    .locals 0

    .line 140
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->typeIdsSize:I

    return-void
.end method

.method public setVersion(I)V
    .locals 0

    .line 68
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->version:I

    return-void
.end method
