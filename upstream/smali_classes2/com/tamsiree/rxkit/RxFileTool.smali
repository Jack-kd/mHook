.class public final Lcom/tamsiree/rxkit/RxFileTool;
.super Ljava/lang/Object;
.source "RxFileTool.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/RxFileTool$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxFileTool;",
        "",
        "()V",
        "Companion",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final BUFSIZE:I = 0x2000

.field public static final Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

.field private static final TAG:Ljava/lang/String; = "RxFileTool"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxkit/RxFileTool$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final GetAllFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->GetAllFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Vector;

    move-result-object p0

    return-object p0
.end method

.method public static final Text2File(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->Text2File(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final cleanCustomCache(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->cleanCustomCache(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final cleanCustomCache(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->cleanCustomCache(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final cleanExternalCache(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->cleanExternalCache(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static final cleanInternalCache(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->cleanInternalCache(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static final cleanInternalDbByName(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->cleanInternalDbByName(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final cleanInternalDbs(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->cleanInternalDbs(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static final cleanInternalFiles(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->cleanInternalFiles(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static final cleanInternalSP(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->cleanInternalSP(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static final varargs closeIO([Ljava/io/Closeable;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return-void
.end method

.method public static final varargs closeIOQuietly([Ljava/io/Closeable;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIOQuietly([Ljava/io/Closeable;)V

    return-void
.end method

.method public static final copy(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copy(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final copyDir(Ljava/io/File;Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyDir(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final copyDir(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyDir(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final copyFile(Ljava/io/InputStream;Ljava/io/File;)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyFile(Ljava/io/InputStream;Ljava/io/File;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyFile(Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method public static final copyFile(Ljava/io/File;Ljava/io/File;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyFile(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p0

    return p0
.end method

.method public static final copyFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final copyFolder(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyFolder(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final copyOrMoveDir(Ljava/io/File;Ljava/io/File;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveDir(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p0

    return p0
.end method

.method public static final copyOrMoveDir(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveDir(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static final copyOrMoveFile(Ljava/io/File;Ljava/io/File;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveFile(Ljava/io/File;Ljava/io/File;Z)Z

    move-result p0

    return p0
.end method

.method public static final copyOrMoveFile(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->copyOrMoveFile(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static final createFileByDeleteOldFile(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createFileByDeleteOldFile(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final createFileByDeleteOldFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createFileByDeleteOldFile(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final createOrExistsDir(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsDir(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final createOrExistsDir(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsDir(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final createOrExistsFile(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsFile(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final createOrExistsFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->createOrExistsFile(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final delAllFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->delAllFile(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final deleteDir(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteDir(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final deleteDir(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteDir(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final deleteFile(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFile(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final deleteFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFile(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final deleteFilesInDir(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final deleteFilesInDir(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->deleteFilesInDir(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final exportDb2Sdcard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->exportDb2Sdcard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final file2Base64(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->file2Base64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final fileExists(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->fileExists(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final getCacheFolder(Landroid/content/Context;)Ljava/io/File;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getCacheFolder(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static final getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getDirName(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDirName(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getDirName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDirName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getDirSize(Ljava/lang/String;)J
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDirSize(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static final getDiskCacheDir(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDiskCacheDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getDiskFileDir(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getDiskFileDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileAllSize(Ljava/lang/String;)J
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileAllSize(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static final getFileByPath(Ljava/lang/String;)Ljava/io/File;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileByPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileCharsetSimple(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileCharsetSimple(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileCharsetSimple(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileCharsetSimple(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileExtension(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileLines(Ljava/io/File;)I
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileLines(Ljava/io/File;)I

    move-result p0

    return p0
.end method

.method public static final getFileLines(Ljava/lang/String;)I
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileLines(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static final getFileMD5(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileMD5(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileMD5(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileMD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileName(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileName(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFilePhotoFromUri(Landroid/app/Activity;Landroid/net/Uri;)Ljava/io/File;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFilePhotoFromUri(Landroid/app/Activity;Landroid/net/Uri;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileSize(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileSize(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileSize(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileSize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getFileUTF8(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getFileUTF8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getImageContentUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getImageContentUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static final getNativeM3u(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "+",
            "Ljava/io/File;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getNativeM3u(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getPathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getPathFromUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getRootPath()Ljava/io/File;
    .locals 1

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getRootPath()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static final getUriForFile(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->getUriForFile(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static final initDirectory(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->initDirectory(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final initFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->initFile(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final isDir(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final isDir(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDir(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final isDownloadsDocument(Landroid/net/Uri;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isDownloadsDocument(Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method public static final isExternalStorageDocument(Landroid/net/Uri;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isExternalStorageDocument(Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method public static final isFile(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFile(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final isFile(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFile(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final isFileExists(Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFileExists(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final isFileExists(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isFileExists(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final isGooglePhotosUri(Landroid/net/Uri;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isGooglePhotosUri(Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method public static final isMediaDocument(Landroid/net/Uri;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->isMediaDocument(Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method public static final listFilesInDir(Ljava/io/File;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDir(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDir(Ljava/io/File;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDir(Ljava/io/File;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDir(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDir(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDir(Ljava/lang/String;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDir(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/FilenameFilter;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/FilenameFilter;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/io/FilenameFilter;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/io/File;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FilenameFilter;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/FilenameFilter;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FilenameFilter;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FilenameFilter;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/FilenameFilter;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/lang/String;Ljava/io/FilenameFilter;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDirWithFilter(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final listFilesInDirWithFilter(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->listFilesInDirWithFilter(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final mergeFiles(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "+",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->mergeFiles(Landroid/content/Context;Ljava/io/File;Ljava/util/List;)V

    return-void
.end method

.method public static final moveDir(Ljava/io/File;Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->moveDir(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final moveDir(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->moveDir(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final moveFile(Ljava/io/File;Ljava/io/File;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->moveFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static final moveFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->moveFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final readFile2Bytes(Ljava/io/File;)[B
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2Bytes(Ljava/io/File;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final readFile2Bytes(Ljava/lang/String;)[B
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2Bytes(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "II",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2List(Ljava/io/File;IILjava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final readFile2List(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2List(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final readFile2List(Ljava/lang/String;IILjava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2List(Ljava/lang/String;IILjava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final readFile2List(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2List(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final readFile2String(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2String(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final readFile2String(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFile2String(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final readFileByLines(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->readFileByLines(Ljava/lang/String;)V

    return-void
.end method

.method public static final renameFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->renameFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final saveFile(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->saveFile(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void
.end method

.method public static final saveFileUTF8(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->saveFileUTF8(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static final sdCardIsAvailable()Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->sdCardIsAvailable()Z

    move-result v0

    return v0
.end method

.method public static final searchFileInDir(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->searchFileInDir(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final searchFileInDir(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->searchFileInDir(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final write(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->write(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->writeFileFromIS(Ljava/io/File;Ljava/io/InputStream;Z)Z

    move-result p0

    return p0
.end method

.method public static final writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;Z)Z

    move-result p0

    return p0
.end method

.method public static final writeFileFromString(Ljava/io/File;Ljava/lang/String;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->writeFileFromString(Ljava/io/File;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static final writeFileFromString(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->writeFileFromString(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
