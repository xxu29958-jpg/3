package com.xiaomi.greendao.internal;

import android.database.sqlite.SQLiteDatabase;
import com.xiaomi.greendao.AbstractDao;
import com.xiaomi.greendao.DaoException;
import com.xiaomi.greendao.Property;
import com.xiaomi.greendao.identityscope.IdentityScopeLong;
import com.xiaomi.greendao.identityscope.IdentityScopeObject;
import com.xiaomi.greendao.identityscope.IdentityScopeType;
import com.xiaomi.greendao.identityscope.a;
import java.lang.reflect.Field;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public final class DaoConfig implements Cloneable {
    public final SQLiteDatabase a;
    public final String b;
    public final Property[] c;
    public final String[] d;
    public final String[] e;
    public final String[] f;
    public final Property g;
    public final boolean h;
    public final TableStatements i;
    public a<?, ?> j;

    public DaoConfig(SQLiteDatabase sQLiteDatabase, Class<? extends AbstractDao<?, ?>> cls) {
        this.a = sQLiteDatabase;
        try {
            this.b = (String) cls.getField("TABLENAME").get(null);
            Property[] propertyArrA = a(cls);
            this.c = propertyArrA;
            this.d = new String[propertyArrA.length];
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            boolean z = false;
            Property property = null;
            for (int i = 0; i < propertyArrA.length; i++) {
                Property property2 = propertyArrA[i];
                String str = property2.e;
                this.d[i] = str;
                if (property2.d) {
                    arrayList.add(str);
                    property = property2;
                } else {
                    arrayList2.add(str);
                }
            }
            this.f = (String[]) arrayList2.toArray(new String[arrayList2.size()]);
            String[] strArr = (String[]) arrayList.toArray(new String[arrayList.size()]);
            this.e = strArr;
            Property property3 = strArr.length == 1 ? property : null;
            this.g = property3;
            this.i = new TableStatements(sQLiteDatabase, this.b, this.d, strArr);
            if (property3 != null) {
                Class<?> cls2 = property3.b;
                if (cls2.equals(Long.TYPE) || cls2.equals(Long.class) || cls2.equals(Integer.TYPE) || cls2.equals(Integer.class) || cls2.equals(Short.TYPE) || cls2.equals(Short.class) || cls2.equals(Byte.TYPE) || cls2.equals(Byte.class)) {
                    z = true;
                }
            }
            this.h = z;
        } catch (Exception e) {
            throw new DaoException("Could not init DAOConfig", e);
        }
    }

    public DaoConfig(DaoConfig daoConfig) {
        this.a = daoConfig.a;
        this.b = daoConfig.b;
        this.c = daoConfig.c;
        this.d = daoConfig.d;
        this.e = daoConfig.e;
        this.f = daoConfig.f;
        this.g = daoConfig.g;
        this.i = daoConfig.i;
        this.h = daoConfig.h;
    }

    public static Property[] a(Class<? extends AbstractDao<?, ?>> cls) throws IllegalAccessException {
        Field[] declaredFields = Class.forName(cls.getName() + "$Properties").getDeclaredFields();
        ArrayList<Property> arrayList = new ArrayList();
        for (Field field : declaredFields) {
            if ((field.getModifiers() & 9) == 9) {
                Object obj = field.get(null);
                if (obj instanceof Property) {
                    arrayList.add((Property) obj);
                }
            }
        }
        Property[] propertyArr = new Property[arrayList.size()];
        for (Property property : arrayList) {
            int i = property.a;
            if (propertyArr[i] != null) {
                throw new DaoException("Duplicate property ordinals");
            }
            propertyArr[i] = property;
        }
        return propertyArr;
    }

    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public DaoConfig clone() {
        return new DaoConfig(this);
    }

    public void a(IdentityScopeType identityScopeType) {
        a<?, ?> identityScopeLong;
        if (identityScopeType == IdentityScopeType.None) {
            identityScopeLong = null;
        } else {
            if (identityScopeType != IdentityScopeType.Session) {
                throw new IllegalArgumentException("Unsupported type: " + identityScopeType);
            }
            identityScopeLong = this.h ? new IdentityScopeLong<>() : new IdentityScopeObject<>();
        }
        this.j = identityScopeLong;
    }

    public void a(a<?, ?> aVar) {
        this.j = aVar;
    }

    public a<?, ?> b() {
        return this.j;
    }
}
