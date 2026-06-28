package com.quickjoy.lib.jkhttp;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class Headers {
    private HashMap<String, List<String>> a;

    Headers(Builder builder) {
        this.a = builder.a;
    }

    public void setHeader(String name, String value) {
        List<String> values = new ArrayList<>();
        values.add(value);
        this.a.put(name, values);
    }

    public void addHeader(String name, String value) {
        List<String> values = null;
        if (this.a.containsKey(name)) {
            List<String> values2 = this.a.get(name);
            values = values2;
        }
        if (values == null) {
            values = new ArrayList<>();
        }
        values.add(value);
        this.a.put(name, values);
    }

    public String getHeaderValue(String name) {
        StringBuilder sb = new StringBuilder();
        if (this.a != null && this.a.containsKey(name) && this.a.get(name) != null) {
            for (int i = 0; i < this.a.get(name).size(); i++) {
                sb.append(this.a.get(name).get(i));
                if (i > 0 && i < this.a.get(name).size() - 1) {
                    sb.append(";");
                }
            }
        }
        return sb.toString();
    }

    public List<String> getHeaderValues(String name) {
        return this.a.get(name);
    }

    public HashMap<String, List<String>> getHeaderMaps() {
        return this.a;
    }

    public static class Builder {
        HashMap<String, List<String>> a = new HashMap<>();

        public Builder header(Map<String, List<String>> headers) {
            for (String name : headers.keySet()) {
                this.a.put(name, headers.get(name));
            }
            return this;
        }

        public Headers build() {
            return new Headers(this);
        }
    }
}
