package com.netease.mobsec.vt;

import android.os.Bundle;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class a extends View.AccessibilityDelegate {
    public final String a;

    public a(String str) {
        this.a = str;
    }

    @Override // android.view.View.AccessibilityDelegate
    public boolean performAccessibilityAction(View view, int i, Bundle bundle) {
        Class<?> cls;
        String name = "";
        if (view != null && (cls = view.getClass()) != null) {
            name = cls.getName();
        }
        String str = name;
        if (e.c == null) {
            synchronized (e.class) {
                if (e.c == null) {
                    e.c = new e();
                }
            }
        }
        e eVar = e.c;
        d dVar = new d(str, i, this.a, System.currentTimeMillis());
        eVar.getClass();
        try {
            eVar.a.execute(dVar);
        } catch (Exception unused) {
        }
        return super.performAccessibilityAction(view, i, bundle);
    }
}
