package com.quickjoy.lib.jkhttp;

import com.alipay.sdk.m.s.a;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class Parameter {
    HashMap<String, Object> a;

    Parameter(Builder builder) {
        this.a = builder.a;
    }

    public final HashMap<String, Object> getParameters() {
        return this.a;
    }

    public final String toString() {
        StringBuffer buf = new StringBuffer();
        List<String> keys = new ArrayList<>(this.a.keySet());
        for (int j = 0; j < keys.size(); j++) {
            String key = keys.get(j);
            String value = (String) this.a.get(key);
            if (j != 0) {
                buf.append(a.n);
            }
            try {
                buf.append(URLEncoder.encode(key, "UTF-8")).append("=").append(URLEncoder.encode(value, "UTF-8"));
            } catch (UnsupportedEncodingException e) {
            }
        }
        return buf.toString();
    }

    public static class Builder {
        HashMap<String, Object> a = new HashMap<>();

        public Builder addParameter(String key, Object value) {
            this.a.put(key, value);
            return this;
        }

        public Parameter build() {
            return new Parameter(this);
        }
    }
}
