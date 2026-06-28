package com.xiaomi.gamecenter.sdk.robust;

import android.content.Context;
import com.xiaomi.gamecenter.sdk.robust.bean.Patch;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PatchManipulate {
    protected abstract boolean ensurePatchExist(Patch patch);

    protected abstract List<Patch> fetchPatchList(Context context);

    protected abstract boolean verifyPatch(Context context, Patch patch);
}
