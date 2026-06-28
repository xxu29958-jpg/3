package com.xiaomi.greendao.query;

import com.xiaomi.greendao.DaoException;
import com.xiaomi.greendao.Property;
import com.xiaomi.greendao.internal.SqlUtils;
import java.util.Date;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface WhereCondition {

    public static abstract class AbstractCondition implements WhereCondition {
        public final boolean a;
        public final Object b;
        public final Object[] c;

        public AbstractCondition() {
            this.a = false;
            this.b = null;
            this.c = null;
        }

        public AbstractCondition(Object obj) {
            this.b = obj;
            this.a = true;
            this.c = null;
        }

        public AbstractCondition(Object[] objArr) {
            this.b = null;
            this.a = false;
            this.c = objArr;
        }

        @Override // com.xiaomi.greendao.query.WhereCondition
        public void a(List<Object> list) {
            if (this.a) {
                list.add(this.b);
                return;
            }
            Object[] objArr = this.c;
            if (objArr != null) {
                for (Object obj : objArr) {
                    list.add(obj);
                }
            }
        }
    }

    public static class PropertyCondition extends AbstractCondition {
        public final Property d;
        public final String e;

        public PropertyCondition(Property property, String str) {
            this.d = property;
            this.e = str;
        }

        public PropertyCondition(Property property, String str, Object obj) {
            super(a(property, obj));
            this.d = property;
            this.e = str;
        }

        public PropertyCondition(Property property, String str, Object[] objArr) {
            super(a(property, objArr));
            this.d = property;
            this.e = str;
        }

        public static Object a(Property property, Object obj) {
            if (obj != null && obj.getClass().isArray()) {
                throw new DaoException("Illegal value: found array, but simple object required");
            }
            Class<?> cls = property.b;
            if (cls == Date.class) {
                if (obj instanceof Date) {
                    return Long.valueOf(((Date) obj).getTime());
                }
                if (!(obj instanceof Long)) {
                    throw new DaoException("Illegal date value: expected java.util.Date or Long for value " + obj);
                }
            } else if (cls == Boolean.TYPE || cls == Boolean.class) {
                if (obj instanceof Boolean) {
                    return Integer.valueOf(((Boolean) obj).booleanValue() ? 1 : 0);
                }
                if (obj instanceof Number) {
                    int iIntValue = ((Number) obj).intValue();
                    if (iIntValue != 0 && iIntValue != 1) {
                        throw new DaoException("Illegal boolean value: numbers must be 0 or 1, but was " + obj);
                    }
                } else if (obj instanceof String) {
                    String str = (String) obj;
                    if ("TRUE".equalsIgnoreCase(str)) {
                        return 1;
                    }
                    if ("FALSE".equalsIgnoreCase(str)) {
                        return 0;
                    }
                    throw new DaoException("Illegal boolean value: Strings must be \"TRUE\" or \"FALSE\" (case insensitive), but was " + obj);
                }
            }
            return obj;
        }

        public static Object[] a(Property property, Object[] objArr) {
            for (int i = 0; i < objArr.length; i++) {
                objArr[i] = a(property, objArr[i]);
            }
            return objArr;
        }

        @Override // com.xiaomi.greendao.query.WhereCondition
        public void a(StringBuilder sb, String str) {
            SqlUtils.a(sb, str, this.d).append(this.e);
        }
    }

    public static class StringCondition extends AbstractCondition {
        public final String d;

        public StringCondition(String str) {
            this.d = str;
        }

        public StringCondition(String str, Object obj) {
            super(obj);
            this.d = str;
        }

        public StringCondition(String str, Object... objArr) {
            super(objArr);
            this.d = str;
        }

        @Override // com.xiaomi.greendao.query.WhereCondition
        public void a(StringBuilder sb, String str) {
            sb.append(this.d);
        }
    }

    void a(StringBuilder sb, String str);

    void a(List<Object> list);
}
