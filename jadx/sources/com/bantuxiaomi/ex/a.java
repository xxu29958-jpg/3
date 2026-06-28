package com.bantuxiaomi.ex;

import android.content.Context;
import android.util.Log;
import com.alipay.sdk.m.u.i;
import com.bantuxiaomi.utility.h;
import com.bantuxiaomi.utility.k;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.UUID;

/* JADX INFO: compiled from: ExFileStorage.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private static final String a = "BaseLib ExFs";
    private static volatile a b = null;
    private static final String d = "UTF-8";
    private static String e = "";
    private Context c;

    private a(Context ctx) {
        this.c = null;
        this.c = ctx.getApplicationContext();
    }

    private static a a(Context context) {
        if (b == null) {
            synchronized (a.class) {
                if (b == null) {
                    if (context == null) {
                        Log.e(a, "Context is null");
                        return null;
                    }
                    b = new a(context);
                    e = String.valueOf(context.getFilesDir().getPath()) + "/log";
                }
            }
        }
        return b;
    }

    private static String b(Context context) {
        try {
            context.getSystemService("phone");
            String imei = k.a(UUID.randomUUID().toString().replace("-", ""));
            return String.valueOf(imei) + "_qSdk_ex.log";
        } catch (Exception e2) {
            e2.printStackTrace();
            return "";
        }
    }

    private File a() {
        try {
            File dir = new File(e);
            if (!dir.exists()) {
                dir.mkdirs();
            }
            File logFile = new File(dir, b(this.c));
            if (!logFile.exists()) {
                logFile.createNewFile();
                return logFile;
            }
            return logFile;
        } catch (Exception e2) {
            h.a(a, "=>getLogFile...Exception:" + e2.toString());
            e2.printStackTrace();
            return null;
        }
    }

    private void b() {
        try {
            h.a(a, "=>cleanLogFile");
            File file = new File(new File(e), b(this.c));
            FileWriter fstreamWrite = new FileWriter(file);
            BufferedWriter out = new BufferedWriter(fstreamWrite);
            out.write("");
            out.close();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private String c() {
        h.a(a, "getLogFileContent");
        String content = "";
        File file = a();
        if (file != null) {
            try {
                h.a(a, "getLogFileContent...file path:" + file.getPath());
                InputStream instream = new FileInputStream(file);
                h.a(a, "getLogFileContent...if (instream != null)");
                InputStreamReader inputreader = new InputStreamReader(instream);
                BufferedReader buffreader = new BufferedReader(inputreader);
                while (true) {
                    String line = buffreader.readLine();
                    if (line == null) {
                        break;
                    }
                    content = String.valueOf(content) + line + "\n";
                }
                instream.close();
                buffreader.close();
                h.a(a, "getLogFileContent content:" + content);
            } catch (FileNotFoundException e2) {
                e2.printStackTrace();
                return content;
            } catch (IOException e3) {
                e3.printStackTrace();
                return content;
            }
        }
        return content;
    }

    /* JADX WARN: Code restructure failed: missing block: B:35:0x001c, code lost:
    
        continue;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.lang.String a(java.lang.String r12) {
        /*
            Method dump skipped, instruction units count: 207
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.bantuxiaomi.ex.a.a(java.lang.String):java.lang.String");
    }

    private Boolean a(Throwable ex) {
        h.a(a, "isExStoredInLog");
        Boolean isExStored = false;
        File file = a();
        if (file != null) {
            try {
                InputStream instream = new FileInputStream(file);
                h.a(a, "isExStoredInLog...if (instream != null)");
                InputStreamReader inputreader = new InputStreamReader(instream);
                BufferedReader buffreader = new BufferedReader(inputreader);
                StringBuilder fileContent = new StringBuilder();
                while (true) {
                    String line = buffreader.readLine();
                    if (line == null) {
                        break;
                    }
                    fileContent.append(line);
                    fileContent.append("\n");
                    if (line.contains("eTrace")) {
                        String traceInfo = "";
                        while (true) {
                            String line2 = buffreader.readLine();
                            if (line2 != null) {
                                fileContent.append(line2);
                                fileContent.append("\n");
                                if (line2.equals(i.d)) {
                                    break;
                                }
                                traceInfo = String.valueOf(traceInfo) + line2 + "\n";
                            } else {
                                break;
                            }
                        }
                        String[] strArrSplit = ExUtils.a(ex).split("\n");
                        String[] strArrSplit2 = traceInfo.split("\n");
                        if ((strArrSplit[0].equals(strArrSplit2[0]) && strArrSplit[1].equals(strArrSplit2[1]) && strArrSplit[2].equals(strArrSplit2[2])).booleanValue()) {
                            h.a(a, "isExStoredInLog..if isExEqualWithLogETrace");
                            String line3 = buffreader.readLine();
                            int num = Integer.parseInt(line3.substring(line3.indexOf(":") + 1, line3.length()));
                            fileContent.append(line3.replace(String.valueOf(num), String.valueOf(num + 1)));
                            fileContent.append("\n");
                            isExStored = true;
                        }
                    }
                }
                instream.close();
                buffreader.close();
                if (isExStored.booleanValue()) {
                    FileWriter fstreamWrite = new FileWriter(file);
                    BufferedWriter out = new BufferedWriter(fstreamWrite);
                    out.write(fileContent.toString());
                    out.close();
                }
            } catch (FileNotFoundException e2) {
                e2.printStackTrace();
                return false;
            } catch (IOException e3) {
                e3.printStackTrace();
                return false;
            }
        }
        return isExStored;
    }

    private static Boolean a(Throwable ex, String traceInfo) {
        String[] exArray = ExUtils.a(ex).split("\n");
        String[] traceArray = traceInfo.split("\n");
        return exArray[0].equals(traceArray[0]) && exArray[1].equals(traceArray[1]) && exArray[2].equals(traceArray[2]);
    }

    private void a(ArrayList<com.bantuxiaomi.entity.a> exInfoList) {
        File file = a();
        if (file != null) {
            try {
                InputStream instream = new FileInputStream(file);
                InputStreamReader inputreader = new InputStreamReader(instream);
                BufferedReader buffreader = new BufferedReader(inputreader);
                com.bantuxiaomi.entity.a exInfo = null;
                while (true) {
                    String line = buffreader.readLine();
                    if (line != null) {
                        if (!line.startsWith("=")) {
                            if (line.startsWith("uid")) {
                                exInfo = new com.bantuxiaomi.entity.a();
                                exInfo.a(line.substring(line.indexOf(":") + 1, line.length()));
                            } else if (line.startsWith("user_name")) {
                                if (exInfo != null) {
                                    exInfo.b(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("roleName")) {
                                if (exInfo != null) {
                                    exInfo.c(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("eType")) {
                                if (exInfo != null) {
                                    exInfo.d(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("eTrace")) {
                                if (exInfo != null) {
                                    String traceInfo = "";
                                    while (true) {
                                        String line2 = buffreader.readLine();
                                        if (line2 == null || line2.equals(i.d)) {
                                            break;
                                        } else {
                                            traceInfo = String.valueOf(traceInfo) + line2 + "\n";
                                        }
                                    }
                                    exInfo.e(traceInfo);
                                }
                            } else if (line.startsWith("eNum")) {
                                if (exInfo != null) {
                                    exInfo.f(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("crashMem")) {
                                if (exInfo != null) {
                                    exInfo.g(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("crashNode")) {
                                if (exInfo != null) {
                                    exInfo.h(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("totalMem")) {
                                if (exInfo != null) {
                                    exInfo.i(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("cpuName")) {
                                if (exInfo != null) {
                                    exInfo.j(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("isCrash")) {
                                if (exInfo != null) {
                                    exInfo.k(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("sdMem")) {
                                if (exInfo != null) {
                                    exInfo.l(line.substring(line.indexOf(":") + 1, line.length()));
                                }
                            } else if (line.startsWith("sdAvailableMem") && exInfo != null) {
                                exInfo.m(line.substring(line.indexOf(":") + 1, line.length()));
                                exInfoList.add(exInfo);
                                exInfo = null;
                            }
                        }
                    } else {
                        instream.close();
                        buffreader.close();
                        return;
                    }
                }
            } catch (FileNotFoundException e2) {
                h.b(a, "initExInfoListFromLog FileNotFoundException");
                e2.printStackTrace();
            } catch (IOException e3) {
                h.b(a, "initExInfoListFromLog IOException");
                e3.printStackTrace();
            }
        } else {
            h.b(a, "initExInfoListFromLog file is null");
        }
    }

    private boolean a(String uid, String userName, String roleName, Throwable ex, String crashNode) {
        try {
            h.a(a, "saveExLog2Internal");
            if (!a(ex).booleanValue()) {
                h.a(a, "saveExLog2Internal...if append ex to log file");
                File logFile = a();
                String logString = ExUtils.a(this.c, uid.equals("") ? SDefine.p : uid, userName, roleName, ex, "1", crashNode);
                FileOutputStream fos = new FileOutputStream(logFile, true);
                fos.write(logString.getBytes("UTF-8"));
                fos.close();
            } else {
                h.a(a, "saveExLog2Internal...else ex already exist");
            }
            ExCollector.a();
            return true;
        } catch (Exception e2) {
            e2.printStackTrace();
            Log.e(a, "saveExLog2Internal failed e:" + e2);
            return false;
        }
    }
}
