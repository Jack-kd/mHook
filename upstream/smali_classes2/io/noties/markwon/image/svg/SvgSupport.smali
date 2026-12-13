.class public abstract Lio/noties/markwon/image/svg/SvgSupport;
.super Ljava/lang/Object;
.source "SvgSupport.java"


# static fields
.field private static final HAS_SVG:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 17
    :try_start_0
    const-string v0, "com.caverock.androidsvg.SVG"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    goto :goto_0

    .line 22
    :catchall_0
    const-string v0, "MarkwonImagesPlugin"

    invoke-static {}, Lio/noties/markwon/image/svg/SvgSupport;->missingMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 25
    :goto_0
    sput-boolean v0, Lio/noties/markwon/image/svg/SvgSupport;->HAS_SVG:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hasSvgSupport()Z
    .locals 1

    .line 29
    sget-boolean v0, Lio/noties/markwon/image/svg/SvgSupport;->HAS_SVG:Z

    return v0
.end method

.method static missingMessage()Ljava/lang/String;
    .locals 1

    .line 37
    const-string v0, "`com.caverock:androidsvg:*` dependency is missing, please add to your project explicitly if you wish to use SVG media-decoder"

    return-object v0
.end method
