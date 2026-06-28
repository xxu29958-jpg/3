package com.xiaomi.gamecenter.sdk.anti;

import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import cz.msebera.android.httpclient.HttpStatus;

/* JADX INFO: loaded from: classes3.dex */
public enum MiAntiState {
    STATE_APP_BACKGROUND(1),
    STATE_APP_FOREGROUND(2),
    STATE_5_MIN_LEFT(3),
    STATE_10_MIN_LEFT(4),
    STATE_20_MIN_LEFT(5),
    STATE_NO_TIME_LEFT(6),
    STATE_5_MIN_TO_10_PM(7),
    STATE_10_MIN_TO_10_PM(8),
    STATE_20_MIN_TO_10_PM(9),
    STATE_CAN_NOT_PLAY(10),
    STATE_VISITOR_NO_TIME_LEFT(12);

    public static ChangeQuickRedirect changeQuickRedirect;
    private int a;

    MiAntiState(int i) {
        this.a = i;
    }

    public static MiAntiState fromInt(int i) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i)}, null, changeQuickRedirect, true, HttpStatus.SC_METHOD_FAILURE, new Class[]{Integer.TYPE}, MiAntiState.class);
        if (patchProxyResultProxy.isSupported) {
            return (MiAntiState) patchProxyResultProxy.result;
        }
        for (MiAntiState miAntiState : valuesCustom()) {
            if (miAntiState.a == i) {
                return miAntiState;
            }
        }
        throw new IllegalArgumentException(i + " is not a type of MiAntiState");
    }

    public static MiAntiState valueOf(String str) {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, null, changeQuickRedirect, true, HttpStatus.SC_INSUFFICIENT_SPACE_ON_RESOURCE, new Class[]{String.class}, MiAntiState.class);
        return (MiAntiState) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : Enum.valueOf(MiAntiState.class, str));
    }

    /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
    public static MiAntiState[] valuesCustom() {
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[0], null, changeQuickRedirect, true, 418, new Class[0], MiAntiState[].class);
        return (MiAntiState[]) (patchProxyResultProxy.isSupported ? patchProxyResultProxy.result : values().clone());
    }

    public int toInt() {
        return this.a;
    }
}
