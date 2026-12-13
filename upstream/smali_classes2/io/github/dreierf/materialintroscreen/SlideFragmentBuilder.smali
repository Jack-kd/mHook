.class public Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;
.super Ljava/lang/Object;
.source "SlideFragmentBuilder.java"


# instance fields
.field backgroundColor:I

.field buttonsColor:I

.field description:Ljava/lang/String;

.field image:I

.field neededPermissions:[Ljava/lang/String;

.field possiblePermissions:[Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public backgroundColor(I)Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;
    .locals 0

    .line 17
    iput p1, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->backgroundColor:I

    return-object p0
.end method

.method public build()Lio/github/dreierf/materialintroscreen/SlideFragment;
    .locals 1

    .line 52
    invoke-static {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->createInstance(Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    return-object v0
.end method

.method public buttonsColor(I)Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;
    .locals 0

    .line 22
    iput p1, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->buttonsColor:I

    return-object p0
.end method

.method public description(Ljava/lang/String;)Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;
    .locals 0

    .line 32
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->description:Ljava/lang/String;

    return-object p0
.end method

.method public image(I)Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;
    .locals 0

    .line 47
    iput p1, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->image:I

    return-object p0
.end method

.method public neededPermissions([Ljava/lang/String;)Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;
    .locals 0

    .line 37
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->neededPermissions:[Ljava/lang/String;

    return-object p0
.end method

.method public possiblePermissions([Ljava/lang/String;)Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;
    .locals 0

    .line 42
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->possiblePermissions:[Ljava/lang/String;

    return-object p0
.end method

.method public title(Ljava/lang/String;)Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;
    .locals 0

    .line 27
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->title:Ljava/lang/String;

    return-object p0
.end method
