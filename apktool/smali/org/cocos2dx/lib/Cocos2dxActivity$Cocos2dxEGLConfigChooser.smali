.class Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;
.super Ljava/lang/Object;
.source "Cocos2dxActivity.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$EGLConfigChooser;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/cocos2dx/lib/Cocos2dxActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Cocos2dxEGLConfigChooser"
.end annotation


# instance fields
.field private final EGL_OPENGL_ES2_BIT:I

.field private final EGL_OPENGL_ES3_BIT:I

.field private mConfigAttributes:[I

.field final synthetic this$0:Lorg/cocos2dx/lib/Cocos2dxActivity;


# direct methods
.method public constructor <init>(Lorg/cocos2dx/lib/Cocos2dxActivity;IIIIII)V
    .locals 2

    .line 351
    iput-object p1, p0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->this$0:Lorg/cocos2dx/lib/Cocos2dxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x4

    .line 348
    iput p1, p0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->EGL_OPENGL_ES2_BIT:I

    const/16 v0, 0x40

    .line 349
    iput v0, p0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->EGL_OPENGL_ES3_BIT:I

    const/4 v0, 0x6

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    aput p3, v0, p2

    const/4 p2, 0x2

    aput p4, v0, p2

    const/4 p2, 0x3

    aput p5, v0, p2

    aput p6, v0, p1

    const/4 p1, 0x5

    aput p7, v0, p1

    .line 352
    iput-object v0, p0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->mConfigAttributes:[I

    return-void
.end method

.method public constructor <init>(Lorg/cocos2dx/lib/Cocos2dxActivity;[I)V
    .locals 0

    .line 355
    iput-object p1, p0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->this$0:Lorg/cocos2dx/lib/Cocos2dxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x4

    .line 348
    iput p1, p0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->EGL_OPENGL_ES2_BIT:I

    const/16 p1, 0x40

    .line 349
    iput p1, p0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->EGL_OPENGL_ES3_BIT:I

    .line 356
    iput-object p2, p0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->mConfigAttributes:[I

    return-void
.end method

.method private doChooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[I)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 8

    const/4 v0, 0x1

    new-array v7, v0, [Ljavax/microedition/khronos/egl/EGLConfig;

    new-array v0, v0, [I

    const/4 v5, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, v7

    move-object v6, v0

    .line 406
    invoke-interface/range {v1 .. v6}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    aget p2, v0, p1

    if-lez p2, :cond_0

    aget-object p1, v7, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 25

    move-object/from16 v0, p0

    const/4 v1, 0x3

    new-array v2, v1, [[I

    const/16 v3, 0xf

    new-array v4, v3, [I

    const/4 v5, 0x0

    const/16 v6, 0x3024

    aput v6, v4, v5

    .line 362
    iget-object v7, v0, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->mConfigAttributes:[I

    aget v8, v7, v5

    const/4 v9, 0x1

    aput v8, v4, v9

    const/4 v8, 0x2

    const/16 v10, 0x3023

    aput v10, v4, v8

    aget v11, v7, v9

    aput v11, v4, v1

    const/4 v11, 0x4

    const/16 v12, 0x3022

    aput v12, v4, v11

    aget v13, v7, v8

    const/4 v14, 0x5

    aput v13, v4, v14

    const/4 v13, 0x6

    const/16 v15, 0x3021

    aput v15, v4, v13

    aget v16, v7, v1

    const/16 v17, 0x7

    aput v16, v4, v17

    const/16 v16, 0x8

    const/16 v18, 0x3025

    aput v18, v4, v16

    aget v19, v7, v11

    const/16 v20, 0x9

    aput v19, v4, v20

    const/16 v19, 0xa

    const/16 v21, 0x3026

    aput v21, v4, v19

    aget v22, v7, v14

    const/16 v23, 0xb

    aput v22, v4, v23

    const/16 v22, 0xc

    const/16 v13, 0x3040

    aput v13, v4, v22

    const/16 v24, 0xd

    aput v11, v4, v24

    const/16 v24, 0xe

    const/16 v13, 0x3038

    aput v13, v4, v24

    aput-object v4, v2, v5

    new-array v3, v3, [I

    aput v6, v3, v5

    aget v4, v7, v5

    aput v4, v3, v9

    aput v10, v3, v8

    aget v4, v7, v9

    aput v4, v3, v1

    aput v12, v3, v11

    aget v4, v7, v8

    aput v4, v3, v14

    const/4 v4, 0x6

    aput v15, v3, v4

    aget v4, v7, v1

    aput v4, v3, v17

    aput v18, v3, v16

    .line 380
    aget v4, v7, v11

    const/16 v6, 0x18

    if-lt v4, v6, :cond_0

    const/16 v4, 0x10

    :cond_0
    aput v4, v3, v20

    aput v21, v3, v19

    aget v4, v7, v14

    aput v4, v3, v23

    const/16 v4, 0x3040

    aput v4, v3, v22

    const/16 v6, 0xd

    aput v11, v3, v6

    const/16 v6, 0xe

    aput v13, v3, v6

    aput-object v3, v2, v9

    filled-new-array {v4, v11, v13}, [I

    move-result-object v3

    aput-object v3, v2, v8

    :goto_0
    if-ge v5, v1, :cond_2

    .line 393
    aget-object v3, v2, v5

    move-object/from16 v4, p1

    move-object/from16 v6, p2

    .line 394
    invoke-direct {v0, v4, v6, v3}, Lorg/cocos2dx/lib/Cocos2dxActivity$Cocos2dxEGLConfigChooser;->doChooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[I)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v3

    if-eqz v3, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    const-string v1, "device_policy"

    const-string v2, "Can not select an EGLConfig for rendering."

    .line 399
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    return-object v1
.end method
