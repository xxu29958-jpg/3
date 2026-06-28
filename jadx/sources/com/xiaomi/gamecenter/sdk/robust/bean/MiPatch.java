package com.xiaomi.gamecenter.sdk.robust.bean;

import android.text.TextUtils;
import com.bantuxiaomi.a.a;

/* JADX INFO: loaded from: classes3.dex */
public class MiPatch {
    public String fixPackageUrl;
    public String md5;
    public String patchClassFullName;
    public int patchId;
    public String targetVersion;

    private boolean validateString(String str) {
        return (TextUtils.isEmpty(str) || TextUtils.equals(a.i, str)) ? false : true;
    }

    public String getFileName() {
        return this.md5 + ".dex";
    }

    public String getPatchClassFullName() {
        return this.patchClassFullName;
    }

    public boolean isValidate() {
        return validateString(this.fixPackageUrl) && validateString(this.md5) && validateString(this.patchClassFullName);
    }
}
