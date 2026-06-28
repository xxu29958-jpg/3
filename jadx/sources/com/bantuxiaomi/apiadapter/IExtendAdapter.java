package com.bantuxiaomi.apiadapter;

import android.app.Activity;
import com.bantuxiaomi.BaseCallBack;

/* JADX INFO: loaded from: classes.dex */
public interface IExtendAdapter {
    String callFunction(Activity activity, int i);

    void callFunctionWithParams(Activity activity, int i, Object... objArr);

    void callFunctionWithParamsCallBack(Activity activity, int i, BaseCallBack baseCallBack, Object... objArr);

    boolean isFunctionSupported(int i);
}
