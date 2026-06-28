package com.xiaomi.gamecenter.sdk.robust.utils;

import com.xiaomi.gamecenter.sdk.robust.MiPatchInfoProvider;
import com.xiaomi.gamecenter.sdk.robust.report.OneTrackImpl;

/* JADX INFO: loaded from: classes3.dex */
public class PatchReportUtils {
    public static void reportByWorkThread(final int i, final int i2, final MiPatchInfoProvider miPatchInfoProvider) {
        WorkThreadHandler.getInstance().post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.robust.utils.PatchReportUtils$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                OneTrackImpl.recordEvent(i, i2, miPatchInfoProvider);
            }
        });
    }

    public static void reportByWorkThread(final int i, final MiPatchInfoProvider miPatchInfoProvider) {
        WorkThreadHandler.getInstance().post(new Runnable() { // from class: com.xiaomi.gamecenter.sdk.robust.utils.PatchReportUtils$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                OneTrackImpl.recordEvent(i, -1, miPatchInfoProvider);
            }
        });
    }
}
