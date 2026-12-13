.class final Lcn/mhook/npatch/ShellStubGenerator$StubMethod;
.super Ljava/lang/Object;
.source "ShellStubGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/npatch/ShellStubGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StubMethod"
.end annotation


# instance fields
.field final isCtor:Z

.field final isStatic:Z

.field final name:Ljava/lang/String;

.field final params:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final ret:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "ZZ)V"
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->name:Ljava/lang/String;

    .line 74
    iput-object p2, p0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    .line 75
    iput-object p3, p0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    .line 76
    iput-boolean p4, p0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isStatic:Z

    .line 77
    iput-boolean p5, p0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isCtor:Z

    return-void
.end method


# virtual methods
.method sig()Ljava/lang/String;
    .locals 3

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    iget-object v2, p0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    invoke-static {v1, v2}, Lcn/mhook/analyze/NativeGuardScanner$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
