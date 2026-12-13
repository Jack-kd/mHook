.class Lcom/reandroid/apk/FrameworkOptimizer$1;
.super Ljava/lang/Object;
.source "FrameworkOptimizer.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/apk/FrameworkOptimizer;->compressManifest(Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/apk/FrameworkOptimizer;


# direct methods
.method constructor <init>(Lcom/reandroid/apk/FrameworkOptimizer;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/reandroid/apk/FrameworkOptimizer$1;->this$0:Lcom/reandroid/apk/FrameworkOptimizer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z
    .locals 1

    .line 139
    instance-of v0, p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    sget-object v0, Lcom/reandroid/app/AndroidManifest;->TAG_application:Ljava/lang/String;

    .line 140
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->equalsName(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 136
    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/FrameworkOptimizer$1;->test(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    move-result p1

    return p1
.end method
