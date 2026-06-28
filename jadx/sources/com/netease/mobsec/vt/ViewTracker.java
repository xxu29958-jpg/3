package com.netease.mobsec.vt;

import android.os.Looper;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ViewTracker {
    public static final int ERROR_NOT_MAIN_THREAD = -2;
    public static final int ERROR_NULL_VIEW = -1;
    public static final int ERROR_REPEAT_VIEW = -3;
    public static final int ERROR_VIEW_FULL = -4;
    public static final int SUCCESS = 200;
    public static final AtomicInteger a = new AtomicInteger(1);

    public static String a7c042(char[] cArr, String str) {
        int length = str.length();
        for (int i = 0; i < cArr.length; i++) {
            char c = cArr[i];
            if (c > 255) {
                cArr[i] = (char) ((c ^ (255 & str.charAt(i % length))) & 65535);
            } else {
                int i2 = ((((((((c << 7) | (c >> 1)) & 255) + i) & 255) ^ i) & 255) + 78) & 255;
                int i3 = (((((i2 << 7) & 255) ^ ((i2 >> 1) & 255)) & 255) - 178) & 255;
                cArr[i] = (char) ((((((i3 << 5) & 255) | ((i3 >> 3) & 255)) & 255) ^ str.charAt(i % length)) & 255 & 255);
            }
        }
        return new String(cArr);
    }

    public static synchronized String getData() {
        ArrayList<c> arrayList;
        if (Looper.myLooper() == Looper.getMainLooper()) {
            return null;
        }
        if (a.get() == 1) {
            return null;
        }
        f fVarA = f.a();
        fVarA.getClass();
        try {
            arrayList = new ArrayList();
        } catch (Exception unused) {
        }
        if (fVarA.a.drainTo(arrayList) <= 0) {
            arrayList = null;
        }
        if (arrayList == null || arrayList.size() == 0) {
            return null;
        }
        JSONArray jSONArray = new JSONArray();
        for (c cVar : arrayList) {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put(a7c042(new char[]{'m', '\''}, ";ʔ̴ʻ˞̅"), cVar.d);
                jSONObject.put(a7c042(new char[]{173}, "ͺ̾ɚͨ͏̭"), cVar.a);
                jSONObject.put(a7c042(new char[]{223}, "˼̸̕ʐ̖̣"), cVar.b);
                jSONObject.put(a7c042(new char[]{'w'}, "̾̕ɧ̷ʷ˯"), cVar.c);
                jSONArray.put(jSONObject);
            } catch (Exception unused2) {
            }
        }
        if (jSONArray.length() <= 0) {
            return null;
        }
        return jSONArray.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:39:0x009c A[Catch: all -> 0x009f, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x009f, blocks: (B:26:0x0035, B:30:0x003f, B:32:0x0045, B:34:0x0081, B:33:0x0055, B:35:0x0084, B:36:0x0092, B:39:0x009c), top: B:64:0x0035, outer: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00a1  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static synchronized int track(android.view.View r12, java.lang.String r13) {
        /*
            Method dump skipped, instruction units count: 228
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.netease.mobsec.vt.ViewTracker.track(android.view.View, java.lang.String):int");
    }
}
