.class public final Lcom/tamsiree/rxui/model/ModelPicture;
.super Ljava/lang/Object;
.source "ModelPicture.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0018\u0018\u00002\u00020\u0001B\u0007\u0008\u0016\u00a2\u0006\u0002\u0010\u0002BM\u0008\u0016\u0012\u0008\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\n\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0002\u0010\u000bR\u001c\u0010\u0007\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\r\"\u0004\u0008\u0011\u0010\u000fR\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\r\"\u0004\u0008\u0013\u0010\u000fR\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\r\"\u0004\u0008\u0015\u0010\u000fR\u001c\u0010\n\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\r\"\u0004\u0008\u0017\u0010\u000fR\u001c\u0010\u0008\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\r\"\u0004\u0008\u0019\u0010\u000fR\u001c\u0010\t\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\r\"\u0004\u0008\u001b\u0010\u000f\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/tamsiree/rxui/model/ModelPicture;",
        "",
        "()V",
        "id",
        "",
        "longitude",
        "latitude",
        "date",
        "pictureName",
        "picturePath",
        "parentId",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getDate",
        "()Ljava/lang/String;",
        "setDate",
        "(Ljava/lang/String;)V",
        "getId",
        "setId",
        "getLatitude",
        "setLatitude",
        "getLongitude",
        "setLongitude",
        "getParentId",
        "setParentId",
        "getPictureName",
        "setPictureName",
        "getPicturePath",
        "setPicturePath",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private date:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private latitude:Ljava/lang/String;

.field private longitude:Ljava/lang/String;

.field private parentId:Ljava/lang/String;

.field private pictureName:Ljava/lang/String;

.field private picturePath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelPicture;->id:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Lcom/tamsiree/rxui/model/ModelPicture;->longitude:Ljava/lang/String;

    .line 21
    iput-object p3, p0, Lcom/tamsiree/rxui/model/ModelPicture;->latitude:Ljava/lang/String;

    .line 22
    iput-object p4, p0, Lcom/tamsiree/rxui/model/ModelPicture;->date:Ljava/lang/String;

    .line 23
    iput-object p5, p0, Lcom/tamsiree/rxui/model/ModelPicture;->pictureName:Ljava/lang/String;

    .line 24
    iput-object p6, p0, Lcom/tamsiree/rxui/model/ModelPicture;->picturePath:Ljava/lang/String;

    .line 25
    iput-object p7, p0, Lcom/tamsiree/rxui/model/ModelPicture;->parentId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getDate()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/tamsiree/rxui/model/ModelPicture;->date:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 9
    iget-object v0, p0, Lcom/tamsiree/rxui/model/ModelPicture;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getLatitude()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/tamsiree/rxui/model/ModelPicture;->latitude:Ljava/lang/String;

    return-object v0
.end method

.method public final getLongitude()Ljava/lang/String;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/tamsiree/rxui/model/ModelPicture;->longitude:Ljava/lang/String;

    return-object v0
.end method

.method public final getParentId()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/tamsiree/rxui/model/ModelPicture;->parentId:Ljava/lang/String;

    return-object v0
.end method

.method public final getPictureName()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/tamsiree/rxui/model/ModelPicture;->pictureName:Ljava/lang/String;

    return-object v0
.end method

.method public final getPicturePath()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/tamsiree/rxui/model/ModelPicture;->picturePath:Ljava/lang/String;

    return-object v0
.end method

.method public final setDate(Ljava/lang/String;)V
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelPicture;->date:Ljava/lang/String;

    return-void
.end method

.method public final setId(Ljava/lang/String;)V
    .locals 0

    .line 9
    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelPicture;->id:Ljava/lang/String;

    return-void
.end method

.method public final setLatitude(Ljava/lang/String;)V
    .locals 0

    .line 11
    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelPicture;->latitude:Ljava/lang/String;

    return-void
.end method

.method public final setLongitude(Ljava/lang/String;)V
    .locals 0

    .line 10
    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelPicture;->longitude:Ljava/lang/String;

    return-void
.end method

.method public final setParentId(Ljava/lang/String;)V
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelPicture;->parentId:Ljava/lang/String;

    return-void
.end method

.method public final setPictureName(Ljava/lang/String;)V
    .locals 0

    .line 13
    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelPicture;->pictureName:Ljava/lang/String;

    return-void
.end method

.method public final setPicturePath(Ljava/lang/String;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelPicture;->picturePath:Ljava/lang/String;

    return-void
.end method
