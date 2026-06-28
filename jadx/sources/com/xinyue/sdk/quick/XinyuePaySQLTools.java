package com.xinyue.sdk.quick;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.util.Log;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class XinyuePaySQLTools extends SQLiteOpenHelper {
    private static final String DB_NAME = "XinyuePay.db";
    private static final int DB_VERSION = 1;
    private static final String TABLE_NAME = "order_list";
    private static final String TAG = "[xinyue]";
    private static XinyuePaySQLTools mSQLTools;
    private SQLiteDatabase mReadDB;
    private SQLiteDatabase mWriteDB;

    private XinyuePaySQLTools(Context context) {
        super(context, DB_NAME, (SQLiteDatabase.CursorFactory) null, 1);
        this.mReadDB = null;
        this.mWriteDB = null;
    }

    public static XinyuePaySQLTools getInstance(Context context) {
        if (mSQLTools == null) {
            mSQLTools = new XinyuePaySQLTools(context);
        }
        return mSQLTools;
    }

    public void closeLink() {
        SQLiteDatabase sQLiteDatabase = this.mReadDB;
        if (sQLiteDatabase != null && sQLiteDatabase.isOpen()) {
            this.mReadDB.close();
            this.mReadDB = null;
        }
        SQLiteDatabase sQLiteDatabase2 = this.mWriteDB;
        if (sQLiteDatabase2 == null || !sQLiteDatabase2.isOpen()) {
            return;
        }
        this.mWriteDB.close();
        this.mWriteDB = null;
    }

    public SQLiteDatabase getReadDBLink() {
        SQLiteDatabase sQLiteDatabase = this.mReadDB;
        if (sQLiteDatabase == null || !sQLiteDatabase.isOpen()) {
            this.mReadDB = mSQLTools.getReadableDatabase();
        }
        return this.mReadDB;
    }

    public SQLiteDatabase getWriteDBLink() {
        SQLiteDatabase sQLiteDatabase = this.mWriteDB;
        if (sQLiteDatabase == null || !sQLiteDatabase.isOpen()) {
            this.mWriteDB = mSQLTools.getWritableDatabase();
        }
        return this.mWriteDB;
    }

    public long insert(XinyuePaySQLParam xinyuePaySQLParam) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("xinyue_product_id", xinyuePaySQLParam.xinyueProductId);
        contentValues.put("ext", xinyuePaySQLParam.ext);
        contentValues.put("create_time", Long.valueOf(xinyuePaySQLParam.getTime()));
        contentValues.put("xinyue_order_id", xinyuePaySQLParam.xinyueOrderId);
        return this.mWriteDB.insert(TABLE_NAME, null, contentValues);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        Log.d("[xinyue]", "onCreate: ");
        sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS order_list (_id                INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,xinyue_product_id  VARCHAR NOT NULL,ext                VARCHAR NOT NULL,xinyue_order_id    VARCHAR,create_time        INTEGER NOT NULL);");
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
    }

    public List<XinyuePaySQLParam> queryParam(String str) {
        ArrayList arrayList = new ArrayList();
        Cursor cursorQuery = this.mReadDB.query(TABLE_NAME, null, "xinyue_order_id=?", new String[]{str}, null, null, null);
        while (cursorQuery.moveToNext()) {
            XinyuePaySQLParam xinyuePaySQLParam = new XinyuePaySQLParam();
            xinyuePaySQLParam._id = cursorQuery.getInt(0);
            xinyuePaySQLParam.xinyueProductId = cursorQuery.getString(1);
            xinyuePaySQLParam.ext = cursorQuery.getString(2);
            xinyuePaySQLParam.xinyueOrderId = cursorQuery.getString(3);
            xinyuePaySQLParam.setTime(cursorQuery.getInt(4));
            arrayList.add(xinyuePaySQLParam);
        }
        cursorQuery.close();
        return arrayList;
    }
}
