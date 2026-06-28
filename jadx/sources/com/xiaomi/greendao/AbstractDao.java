package com.xiaomi.greendao;

import android.database.CrossProcessCursor;
import android.database.Cursor;
import android.database.CursorWindow;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteStatement;
import com.xiaomi.greendao.identityscope.IdentityScopeLong;
import com.xiaomi.greendao.identityscope.a;
import com.xiaomi.greendao.internal.DaoConfig;
import com.xiaomi.greendao.internal.TableStatements;
import com.xiaomi.greendao.query.Query;
import com.xiaomi.greendao.query.QueryBuilder;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AbstractDao<T, K> {
    public final DaoConfig config;
    public final SQLiteDatabase db;
    public a<K, T> identityScope;
    public IdentityScopeLong<T> identityScopeLong;
    public final int pkOrdinal;
    public final AbstractDaoSession session;
    public TableStatements statements;

    public AbstractDao(DaoConfig daoConfig) {
        this(daoConfig, null);
    }

    public AbstractDao(DaoConfig daoConfig, AbstractDaoSession abstractDaoSession) {
        this.config = daoConfig;
        this.session = abstractDaoSession;
        this.db = daoConfig.a;
        IdentityScopeLong<T> identityScopeLong = (a<K, T>) daoConfig.b();
        this.identityScope = identityScopeLong;
        if (identityScopeLong instanceof IdentityScopeLong) {
            this.identityScopeLong = identityScopeLong;
        }
        this.statements = daoConfig.i;
        Property property = daoConfig.g;
        this.pkOrdinal = property != null ? property.a : -1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void deleteByKeyInsideSynchronized(K k, SQLiteStatement sQLiteStatement) {
        if (k instanceof Long) {
            sQLiteStatement.bindLong(1, ((Long) k).longValue());
        } else {
            if (k == 0) {
                throw new DaoException("Cannot delete entity, key is null");
            }
            sQLiteStatement.bindString(1, k.toString());
        }
        sQLiteStatement.execute();
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x003e A[Catch: all -> 0x003a, TryCatch #1 {all -> 0x003a, blocks: (B:10:0x001f, B:11:0x0023, B:13:0x0029, B:15:0x0036, B:19:0x003e, B:20:0x0042, B:22:0x0048, B:24:0x0051), top: B:48:0x001f, outer: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0061 A[Catch: all -> 0x0079, Merged into TryCatch #2 {all -> 0x007c, blocks: (B:3:0x000e, B:34:0x0065, B:36:0x006c, B:38:0x0070, B:43:0x007b, B:4:0x000f, B:6:0x0013, B:30:0x005d, B:32:0x0061, B:33:0x0064, B:26:0x0055, B:28:0x0059, B:29:0x005c, B:10:0x001f, B:11:0x0023, B:13:0x0029, B:15:0x0036, B:19:0x003e, B:20:0x0042, B:22:0x0048, B:24:0x0051), top: B:50:0x000e }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void deleteInTxInternal(java.lang.Iterable<T> r4, java.lang.Iterable<K> r5) {
        /*
            r3 = this;
            r3.assertSinglePk()
            com.xiaomi.greendao.internal.TableStatements r0 = r3.statements
            android.database.sqlite.SQLiteStatement r0 = r0.c()
            android.database.sqlite.SQLiteDatabase r1 = r3.db
            r1.beginTransaction()
            monitor-enter(r0)     // Catch: java.lang.Throwable -> L7c
            com.xiaomi.greendao.identityscope.a<K, T> r1 = r3.identityScope     // Catch: java.lang.Throwable -> L79
            if (r1 == 0) goto L1c
            r1.b()     // Catch: java.lang.Throwable -> L79
            java.util.ArrayList r1 = new java.util.ArrayList     // Catch: java.lang.Throwable -> L79
            r1.<init>()     // Catch: java.lang.Throwable -> L79
            goto L1d
        L1c:
            r1 = 0
        L1d:
            if (r4 == 0) goto L3c
            java.util.Iterator r4 = r4.iterator()     // Catch: java.lang.Throwable -> L3a
        L23:
            boolean r2 = r4.hasNext()     // Catch: java.lang.Throwable -> L3a
            if (r2 == 0) goto L3c
            java.lang.Object r2 = r4.next()     // Catch: java.lang.Throwable -> L3a
            java.lang.Object r2 = r3.getKeyVerified(r2)     // Catch: java.lang.Throwable -> L3a
            r3.deleteByKeyInsideSynchronized(r2, r0)     // Catch: java.lang.Throwable -> L3a
            if (r1 == 0) goto L23
            r1.add(r2)     // Catch: java.lang.Throwable -> L3a
            goto L23
        L3a:
            r4 = move-exception
            goto L55
        L3c:
            if (r5 == 0) goto L5d
            java.util.Iterator r4 = r5.iterator()     // Catch: java.lang.Throwable -> L3a
        L42:
            boolean r5 = r4.hasNext()     // Catch: java.lang.Throwable -> L3a
            if (r5 == 0) goto L5d
            java.lang.Object r5 = r4.next()     // Catch: java.lang.Throwable -> L3a
            r3.deleteByKeyInsideSynchronized(r5, r0)     // Catch: java.lang.Throwable -> L3a
            if (r1 == 0) goto L42
            r1.add(r5)     // Catch: java.lang.Throwable -> L3a
            goto L42
        L55:
            com.xiaomi.greendao.identityscope.a<K, T> r5 = r3.identityScope     // Catch: java.lang.Throwable -> L79
            if (r5 == 0) goto L5c
            r5.c()     // Catch: java.lang.Throwable -> L79
        L5c:
            throw r4     // Catch: java.lang.Throwable -> L79
        L5d:
            com.xiaomi.greendao.identityscope.a<K, T> r4 = r3.identityScope     // Catch: java.lang.Throwable -> L79
            if (r4 == 0) goto L64
            r4.c()     // Catch: java.lang.Throwable -> L79
        L64:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L79
            android.database.sqlite.SQLiteDatabase r4 = r3.db     // Catch: java.lang.Throwable -> L7c
            r4.setTransactionSuccessful()     // Catch: java.lang.Throwable -> L7c
            if (r1 == 0) goto L73
            com.xiaomi.greendao.identityscope.a<K, T> r4 = r3.identityScope     // Catch: java.lang.Throwable -> L7c
            if (r4 == 0) goto L73
            r4.a(r1)     // Catch: java.lang.Throwable -> L7c
        L73:
            android.database.sqlite.SQLiteDatabase r4 = r3.db
            r4.endTransaction()
            return
        L79:
            r4 = move-exception
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L79
            throw r4     // Catch: java.lang.Throwable -> L7c
        L7c:
            r4 = move-exception
            android.database.sqlite.SQLiteDatabase r5 = r3.db
            r5.endTransaction()
            throw r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.greendao.AbstractDao.deleteInTxInternal(java.lang.Iterable, java.lang.Iterable):void");
    }

    private long executeInsert(T t, SQLiteStatement sQLiteStatement) {
        long jExecuteInsert;
        if (this.db.isDbLockedByCurrentThread()) {
            synchronized (sQLiteStatement) {
                bindValues(sQLiteStatement, t);
                jExecuteInsert = sQLiteStatement.executeInsert();
            }
        } else {
            this.db.beginTransaction();
            try {
                synchronized (sQLiteStatement) {
                    bindValues(sQLiteStatement, t);
                    jExecuteInsert = sQLiteStatement.executeInsert();
                }
                this.db.setTransactionSuccessful();
            } finally {
                this.db.endTransaction();
            }
        }
        updateKeyAfterInsertAndAttach(t, jExecuteInsert, true);
        return jExecuteInsert;
    }

    private void executeInsertInTx(SQLiteStatement sQLiteStatement, Iterable<T> iterable, boolean z) {
        this.db.beginTransaction();
        try {
            synchronized (sQLiteStatement) {
                a<K, T> aVar = this.identityScope;
                if (aVar != null) {
                    aVar.b();
                }
                try {
                    for (T t : iterable) {
                        bindValues(sQLiteStatement, t);
                        if (z) {
                            updateKeyAfterInsertAndAttach(t, sQLiteStatement.executeInsert(), false);
                        } else {
                            sQLiteStatement.execute();
                        }
                    }
                } finally {
                    a<K, T> aVar2 = this.identityScope;
                    if (aVar2 != null) {
                        aVar2.c();
                    }
                }
            }
            this.db.setTransactionSuccessful();
        } finally {
            this.db.endTransaction();
        }
    }

    private void loadAllUnlockOnWindowBounds(Cursor cursor, CursorWindow cursorWindow, List<T> list) {
        int startPosition = cursorWindow.getStartPosition() + cursorWindow.getNumRows();
        int i = 0;
        while (true) {
            list.add(loadCurrent(cursor, 0, false));
            if (i + 1 >= startPosition) {
                CursorWindow cursorWindowMoveToNextUnlocked = moveToNextUnlocked(cursor);
                if (cursorWindowMoveToNextUnlocked == null) {
                    return;
                } else {
                    startPosition = cursorWindowMoveToNextUnlocked.getStartPosition() + cursorWindowMoveToNextUnlocked.getNumRows();
                }
            } else if (!cursor.moveToNext()) {
                return;
            }
            i += 2;
        }
    }

    private CursorWindow moveToNextUnlocked(Cursor cursor) {
        this.identityScope.c();
        try {
            if (cursor.moveToNext()) {
                return ((CrossProcessCursor) cursor).getWindow();
            }
            this.identityScope.b();
            return null;
        } finally {
            this.identityScope.b();
        }
    }

    public void assertSinglePk() {
        if (this.config.e.length == 1) {
            return;
        }
        throw new DaoException(this + " (" + this.config.b + ") does not have a single-column primary key");
    }

    public void attachEntity(T t) {
    }

    public final void attachEntity(K k, T t, boolean z) {
        attachEntity(t);
        a<K, T> aVar = this.identityScope;
        if (aVar == null || k == null) {
            return;
        }
        if (z) {
            aVar.a(k, t);
        } else {
            aVar.b(k, t);
        }
    }

    public abstract void bindValues(SQLiteStatement sQLiteStatement, T t);

    public long count() {
        return DatabaseUtils.queryNumEntries(this.db, "'" + this.config.b + '\'');
    }

    public void delete(T t) {
        assertSinglePk();
        deleteByKey(getKeyVerified(t));
    }

    public void deleteAll() {
        this.db.execSQL("DELETE FROM '" + this.config.b + "'");
        a<K, T> aVar = this.identityScope;
        if (aVar != null) {
            aVar.a();
        }
    }

    public void deleteByKey(K k) {
        assertSinglePk();
        SQLiteStatement sQLiteStatementC = this.statements.c();
        if (this.db.isDbLockedByCurrentThread()) {
            synchronized (sQLiteStatementC) {
                deleteByKeyInsideSynchronized(k, sQLiteStatementC);
            }
        } else {
            this.db.beginTransaction();
            try {
                synchronized (sQLiteStatementC) {
                    deleteByKeyInsideSynchronized(k, sQLiteStatementC);
                }
                this.db.setTransactionSuccessful();
            } finally {
                this.db.endTransaction();
            }
        }
        a<K, T> aVar = this.identityScope;
        if (aVar != null) {
            aVar.c(k);
        }
    }

    public void deleteByKeyInTx(Iterable<K> iterable) {
        deleteInTxInternal(null, iterable);
    }

    public void deleteByKeyInTx(K... kArr) {
        deleteInTxInternal(null, Arrays.asList(kArr));
    }

    public void deleteInTx(Iterable<T> iterable) {
        deleteInTxInternal(iterable, null);
    }

    public void deleteInTx(T... tArr) {
        deleteInTxInternal(Arrays.asList(tArr), null);
    }

    public boolean detach(T t) {
        if (this.identityScope == null) {
            return false;
        }
        return this.identityScope.c(getKeyVerified(t), t);
    }

    public void detachAll() {
        a<K, T> aVar = this.identityScope;
        if (aVar != null) {
            aVar.a();
        }
    }

    public String[] getAllColumns() {
        return this.config.d;
    }

    public SQLiteDatabase getDatabase() {
        return this.db;
    }

    public abstract K getKey(T t);

    public K getKeyVerified(T t) {
        K key = getKey(t);
        if (key != null) {
            return key;
        }
        if (t == null) {
            throw new NullPointerException("Entity may not be null");
        }
        throw new DaoException("Entity has no key");
    }

    public String[] getNonPkColumns() {
        return this.config.f;
    }

    public String[] getPkColumns() {
        return this.config.e;
    }

    public Property getPkProperty() {
        return this.config.g;
    }

    public Property[] getProperties() {
        return this.config.c;
    }

    public AbstractDaoSession getSession() {
        return this.session;
    }

    public TableStatements getStatements() {
        return this.config.i;
    }

    public String getTablename() {
        return this.config.b;
    }

    public long insert(T t) {
        return executeInsert(t, this.statements.a());
    }

    public void insertInTx(Iterable<T> iterable) {
        insertInTx(iterable, isEntityUpdateable());
    }

    public void insertInTx(Iterable<T> iterable, boolean z) {
        executeInsertInTx(this.statements.a(), iterable, z);
    }

    public void insertInTx(T... tArr) {
        insertInTx(Arrays.asList(tArr), isEntityUpdateable());
    }

    public long insertOrReplace(T t) {
        return executeInsert(t, this.statements.b());
    }

    public void insertOrReplaceInTx(Iterable<T> iterable) {
        insertOrReplaceInTx(iterable, isEntityUpdateable());
    }

    public void insertOrReplaceInTx(Iterable<T> iterable, boolean z) {
        executeInsertInTx(this.statements.b(), iterable, z);
    }

    public void insertOrReplaceInTx(T... tArr) {
        insertOrReplaceInTx(Arrays.asList(tArr), isEntityUpdateable());
    }

    public long insertWithoutSettingPk(T t) {
        long jExecuteInsert;
        long jExecuteInsert2;
        SQLiteStatement sQLiteStatementA = this.statements.a();
        if (this.db.isDbLockedByCurrentThread()) {
            synchronized (sQLiteStatementA) {
                bindValues(sQLiteStatementA, t);
                jExecuteInsert2 = sQLiteStatementA.executeInsert();
            }
            return jExecuteInsert2;
        }
        this.db.beginTransaction();
        try {
            synchronized (sQLiteStatementA) {
                bindValues(sQLiteStatementA, t);
                jExecuteInsert = sQLiteStatementA.executeInsert();
            }
            this.db.setTransactionSuccessful();
            return jExecuteInsert;
        } finally {
            this.db.endTransaction();
        }
    }

    public abstract boolean isEntityUpdateable();

    public T load(K k) {
        T tA;
        assertSinglePk();
        if (k == null) {
            return null;
        }
        a<K, T> aVar = this.identityScope;
        return (aVar == null || (tA = aVar.a(k)) == null) ? loadUniqueAndCloseCursor(this.db.rawQuery(this.statements.g(), new String[]{k.toString()})) : tA;
    }

    public List<T> loadAll() {
        return loadAllAndCloseCursor(this.db.rawQuery(this.statements.e(), null));
    }

    public List<T> loadAllAndCloseCursor(Cursor cursor) {
        try {
            return loadAllFromCursor(cursor);
        } finally {
            cursor.close();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x0052  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x007b  */
    /* JADX WARN: Removed duplicated region for block: B:41:? A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.util.List<T> loadAllFromCursor(android.database.Cursor r7) {
        /*
            r6 = this;
            int r0 = r7.getCount()
            if (r0 != 0) goto Lc
            java.util.ArrayList r7 = new java.util.ArrayList
            r7.<init>()
            return r7
        Lc:
            java.util.ArrayList r1 = new java.util.ArrayList
            r1.<init>(r0)
            boolean r2 = r7 instanceof android.database.CrossProcessCursor
            r3 = 0
            if (r2 == 0) goto L4a
            r2 = r7
            android.database.CrossProcessCursor r2 = (android.database.CrossProcessCursor) r2
            android.database.CursorWindow r2 = r2.getWindow()
            if (r2 == 0) goto L4b
            int r4 = r2.getNumRows()
            if (r4 != r0) goto L2c
            com.xiaomi.greendao.internal.FastCursor r7 = new com.xiaomi.greendao.internal.FastCursor
            r7.<init>(r2)
            r4 = 1
            goto L4c
        L2c:
            java.lang.StringBuilder r4 = new java.lang.StringBuilder
            java.lang.String r5 = "Window vs. result size: "
            r4.<init>(r5)
            int r5 = r2.getNumRows()
            r4.append(r5)
            java.lang.String r5 = "/"
            r4.append(r5)
            r4.append(r0)
            java.lang.String r4 = r4.toString()
            com.xiaomi.greendao.DaoLog.b(r4)
            goto L4b
        L4a:
            r2 = 0
        L4b:
            r4 = r3
        L4c:
            boolean r5 = r7.moveToFirst()
            if (r5 == 0) goto L88
            com.xiaomi.greendao.identityscope.a<K, T> r5 = r6.identityScope
            if (r5 == 0) goto L5e
            r5.b()
            com.xiaomi.greendao.identityscope.a<K, T> r5 = r6.identityScope
            r5.a(r0)
        L5e:
            if (r4 != 0) goto L6a
            if (r2 == 0) goto L6a
            com.xiaomi.greendao.identityscope.a<K, T> r0 = r6.identityScope     // Catch: java.lang.Throwable -> L7f
            if (r0 == 0) goto L6a
            r6.loadAllUnlockOnWindowBounds(r7, r2, r1)     // Catch: java.lang.Throwable -> L7f
            goto L77
        L6a:
            java.lang.Object r0 = r6.loadCurrent(r7, r3, r3)     // Catch: java.lang.Throwable -> L7f
            r1.add(r0)     // Catch: java.lang.Throwable -> L7f
            boolean r0 = r7.moveToNext()     // Catch: java.lang.Throwable -> L7f
            if (r0 != 0) goto L6a
        L77:
            com.xiaomi.greendao.identityscope.a<K, T> r7 = r6.identityScope
            if (r7 == 0) goto L88
            r7.c()
            return r1
        L7f:
            r7 = move-exception
            com.xiaomi.greendao.identityscope.a<K, T> r0 = r6.identityScope
            if (r0 == 0) goto L87
            r0.c()
        L87:
            throw r7
        L88:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.greendao.AbstractDao.loadAllFromCursor(android.database.Cursor):java.util.List");
    }

    public T loadByRowId(long j) {
        return loadUniqueAndCloseCursor(this.db.rawQuery(this.statements.h(), new String[]{Long.toString(j)}));
    }

    public final T loadCurrent(Cursor cursor, int i, boolean z) {
        if (this.identityScopeLong != null) {
            if (i != 0 && cursor.isNull(this.pkOrdinal + i)) {
                return null;
            }
            long j = cursor.getLong(this.pkOrdinal + i);
            IdentityScopeLong<T> identityScopeLong = this.identityScopeLong;
            T tA = z ? identityScopeLong.a(j) : identityScopeLong.b(j);
            if (tA != null) {
                return tA;
            }
            T entity = readEntity(cursor, i);
            attachEntity(entity);
            IdentityScopeLong<T> identityScopeLong2 = this.identityScopeLong;
            if (z) {
                identityScopeLong2.a(j, entity);
                return entity;
            }
            identityScopeLong2.b(j, entity);
            return entity;
        }
        if (this.identityScope == null) {
            if (i != 0 && readKey(cursor, i) == null) {
                return null;
            }
            T entity2 = readEntity(cursor, i);
            attachEntity(entity2);
            return entity2;
        }
        K key = readKey(cursor, i);
        if (i != 0 && key == null) {
            return null;
        }
        a<K, T> aVar = this.identityScope;
        T tA2 = z ? aVar.a(key) : aVar.b(key);
        if (tA2 != null) {
            return tA2;
        }
        T entity3 = readEntity(cursor, i);
        attachEntity(key, entity3, z);
        return entity3;
    }

    public final <O> O loadCurrentOther(AbstractDao<O, ?> abstractDao, Cursor cursor, int i) {
        return abstractDao.loadCurrent(cursor, i, true);
    }

    public T loadUnique(Cursor cursor) {
        if (!cursor.moveToFirst()) {
            return null;
        }
        if (cursor.isLast()) {
            return loadCurrent(cursor, 0, true);
        }
        throw new DaoException("Expected unique result, but count was " + cursor.getCount());
    }

    public T loadUniqueAndCloseCursor(Cursor cursor) {
        try {
            return loadUnique(cursor);
        } finally {
            cursor.close();
        }
    }

    public QueryBuilder<T> queryBuilder() {
        return QueryBuilder.a(this);
    }

    public List<T> queryRaw(String str, String... strArr) {
        return loadAllAndCloseCursor(this.db.rawQuery(this.statements.e() + str, strArr));
    }

    public Query<T> queryRawCreate(String str, Object... objArr) {
        return queryRawCreateListArgs(str, Arrays.asList(objArr));
    }

    public Query<T> queryRawCreateListArgs(String str, Collection<Object> collection) {
        return Query.a(this, this.statements.e() + str, collection.toArray());
    }

    public abstract T readEntity(Cursor cursor, int i);

    public abstract void readEntity(Cursor cursor, T t, int i);

    public abstract K readKey(Cursor cursor, int i);

    public void refresh(T t) {
        assertSinglePk();
        K keyVerified = getKeyVerified(t);
        Cursor cursorRawQuery = this.db.rawQuery(this.statements.g(), new String[]{keyVerified.toString()});
        try {
            if (!cursorRawQuery.moveToFirst()) {
                throw new DaoException("Entity does not exist in the database anymore: " + t.getClass() + " with key " + keyVerified);
            }
            if (cursorRawQuery.isLast()) {
                readEntity(cursorRawQuery, t, 0);
                attachEntity(keyVerified, t, true);
            } else {
                throw new DaoException("Expected unique result, but count was " + cursorRawQuery.getCount());
            }
        } finally {
            cursorRawQuery.close();
        }
    }

    public void update(T t) {
        assertSinglePk();
        SQLiteStatement sQLiteStatementD = this.statements.d();
        if (this.db.isDbLockedByCurrentThread()) {
            synchronized (sQLiteStatementD) {
                updateInsideSynchronized(t, sQLiteStatementD, true);
            }
            return;
        }
        this.db.beginTransaction();
        try {
            synchronized (sQLiteStatementD) {
                updateInsideSynchronized(t, sQLiteStatementD, true);
            }
            this.db.setTransactionSuccessful();
        } finally {
            this.db.endTransaction();
        }
    }

    public void updateInTx(Iterable<T> iterable) {
        SQLiteStatement sQLiteStatementD = this.statements.d();
        this.db.beginTransaction();
        try {
            synchronized (sQLiteStatementD) {
                a<K, T> aVar = this.identityScope;
                if (aVar != null) {
                    aVar.b();
                }
                try {
                    Iterator<T> it = iterable.iterator();
                    while (it.hasNext()) {
                        updateInsideSynchronized(it.next(), sQLiteStatementD, false);
                    }
                } finally {
                    a<K, T> aVar2 = this.identityScope;
                    if (aVar2 != null) {
                        aVar2.c();
                    }
                }
            }
            this.db.setTransactionSuccessful();
        } catch (RuntimeException e) {
            try {
            } catch (RuntimeException e2) {
                DaoLog.d("Could not end transaction (rethrowing initial exception)", e2);
                throw e;
            }
        } finally {
            this.db.endTransaction();
        }
    }

    public void updateInTx(T... tArr) {
        updateInTx(Arrays.asList(tArr));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void updateInsideSynchronized(T t, SQLiteStatement sQLiteStatement, boolean z) {
        bindValues(sQLiteStatement, t);
        int length = this.config.d.length + 1;
        Object key = getKey(t);
        if (key instanceof Long) {
            sQLiteStatement.bindLong(length, ((Long) key).longValue());
        } else {
            if (key == null) {
                throw new DaoException("Cannot update entity without key - was it inserted before?");
            }
            sQLiteStatement.bindString(length, key.toString());
        }
        sQLiteStatement.execute();
        attachEntity(key, t, z);
    }

    public abstract K updateKeyAfterInsert(T t, long j);

    public void updateKeyAfterInsertAndAttach(T t, long j, boolean z) {
        if (j != -1) {
            attachEntity(updateKeyAfterInsert(t, j), t, z);
        } else {
            DaoLog.d("Could not insert row (executeInsert returned -1)");
        }
    }
}
