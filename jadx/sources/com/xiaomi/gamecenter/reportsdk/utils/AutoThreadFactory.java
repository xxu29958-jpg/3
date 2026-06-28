package com.xiaomi.gamecenter.reportsdk.utils;

import com.xiaomi.gamecenter.reportsdk.InsertRecord;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Vector;

/* JADX INFO: loaded from: classes3.dex */
public final class AutoThreadFactory {
    public static final int DEFAULT_MAX_LIFE = 60000;
    public static HashMap<String, TaskQueue> _group = new HashMap<>(2);

    public static class TaskQueue {
        public static final int DEF_MAX_WAIT_TIME = 60000;
        public WorkThreads contoller;
        public String name;
        public int priority;
        public long wait_time;

        public class WorkThreads extends Thread {
            public Runnable working;
            public Vector<Runnable> works = new Vector<>(5);
            public Object _lock_ = new Object();
            public volatile boolean running = true;

            public WorkThreads() {
            }

            public void append(Runnable runnable) {
                synchronized (this._lock_) {
                    this.works.add(runnable);
                    this._lock_.notifyAll();
                }
            }

            public void append(Runnable[] runnableArr) {
                synchronized (this._lock_) {
                    for (Runnable runnable : runnableArr) {
                        this.works.add(runnable);
                    }
                    this._lock_.notifyAll();
                }
            }

            public void cancel() {
                synchronized (this._lock_) {
                    this.running = false;
                    this._lock_.notifyAll();
                }
            }

            public void cancel(Runnable runnable) {
                synchronized (this._lock_) {
                    if (this.working != runnable) {
                        this.works.remove(runnable);
                    }
                }
            }

            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                long jCurrentTimeMillis;
                while (true) {
                    if (!this.running) {
                        break;
                    }
                    if (this.works.size() > 0) {
                        try {
                            this.works.firstElement().run();
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                        this.works.remove(0);
                    }
                    if (this.works.size() == 0) {
                        synchronized (this._lock_) {
                            try {
                                jCurrentTimeMillis = System.currentTimeMillis();
                                this._lock_.wait(TaskQueue.this.wait_time);
                            } catch (Throwable unused) {
                            }
                            if (this.works.size() <= 0 && System.currentTimeMillis() - jCurrentTimeMillis >= TaskQueue.this.wait_time) {
                                this.running = false;
                                break;
                            }
                        }
                    }
                }
                this.works.clear();
                TaskQueue.this.contoller = null;
            }
        }

        public TaskQueue() {
            this.wait_time = 60000L;
            this.priority = 3;
        }

        public TaskQueue(long j, int i, String str) {
            this.wait_time = 60000L;
            this.priority = 3;
            if (i < 1 || i > 10) {
                this.priority = 3;
            } else {
                this.priority = i;
            }
            if (j < 60000) {
                this.wait_time = 60000L;
            } else {
                this.wait_time = j;
            }
            this.name = str;
        }

        /* JADX WARN: Removed duplicated region for block: B:6:0x0013  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        private void checkThreadStatus() {
            /*
                r2 = this;
                com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory$TaskQueue$WorkThreads r0 = r2.contoller
                if (r0 != 0) goto L27
                com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory$TaskQueue$WorkThreads r0 = new com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory$TaskQueue$WorkThreads
                r0.<init>()
                r2.contoller = r0
                java.lang.String r0 = r2.name
                boolean r0 = android.text.TextUtils.isEmpty(r0)
                if (r0 != 0) goto L1a
            L13:
                com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory$TaskQueue$WorkThreads r0 = r2.contoller
                java.lang.String r1 = r2.name
                r0.setName(r1)
            L1a:
                com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory$TaskQueue$WorkThreads r0 = r2.contoller
                int r1 = r2.priority
                r0.setPriority(r1)
                com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory$TaskQueue$WorkThreads r0 = r2.contoller
                r0.start()
                return
            L27:
                boolean r0 = com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory.TaskQueue.WorkThreads.access$000(r0)
                if (r0 != 0) goto L40
                r0 = 0
                r2.contoller = r0
                com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory$TaskQueue$WorkThreads r0 = new com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory$TaskQueue$WorkThreads
                r0.<init>()
                r2.contoller = r0
                java.lang.String r0 = r2.name
                boolean r0 = android.text.TextUtils.isEmpty(r0)
                if (r0 != 0) goto L1a
                goto L13
            L40:
                return
            */
            throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.gamecenter.reportsdk.utils.AutoThreadFactory.TaskQueue.checkThreadStatus():void");
        }

        public void appendTask(Runnable runnable) {
            checkThreadStatus();
            WorkThreads workThreads = this.contoller;
            if (workThreads != null) {
                workThreads.append(runnable);
            }
        }

        public void appendTask(Runnable[] runnableArr) {
            checkThreadStatus();
            this.contoller.append(runnableArr);
        }

        public int getTaskCount() {
            WorkThreads workThreads = this.contoller;
            if (workThreads != null) {
                return workThreads.works.size();
            }
            return 0;
        }

        public void terminat() {
            WorkThreads workThreads = this.contoller;
            if (workThreads != null) {
                workThreads.cancel();
            }
        }
    }

    public static void AppendTask(Runnable runnable) {
        ReportThreadPool.getInstance().execute(runnable);
    }

    public static void AppendTask(String str, Runnable runnable, int i) {
        if (!(runnable instanceof InsertRecord)) {
            synchronized (_group) {
                TaskQueue taskQueue = _group.get(str);
                if (taskQueue == null) {
                    taskQueue = new TaskQueue(60000L, i, str);
                    _group.put(str, taskQueue);
                }
                taskQueue.appendTask(runnable);
            }
            return;
        }
        InsertRecord insertRecord = (InsertRecord) runnable;
        if (insertRecord.getMethod() == 0) {
            if (insertRecord.getNum() == 1 || insertRecord.getNum() == 4142 || insertRecord.getNum() == 20) {
                ReportThreadPool.getInstance().executeHighPriority(runnable);
            } else {
                AppendTask(runnable);
            }
        }
    }

    public static void ClearTask(String str) {
        synchronized (_group) {
            TaskQueue taskQueue = _group.get(str);
            if (taskQueue != null) {
                taskQueue.terminat();
            }
        }
    }

    public static int GetTaskCount(String str) {
        TaskQueue taskQueue = _group.get(str);
        if (taskQueue != null) {
            return taskQueue.getTaskCount();
        }
        return 0;
    }

    public static void clearTasks() {
        synchronized (_group) {
            Iterator<TaskQueue> it = _group.values().iterator();
            while (it.hasNext()) {
                it.next().terminat();
            }
            _group.clear();
        }
    }
}
