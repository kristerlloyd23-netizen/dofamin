package top.canyie.pine.callback;

import java.lang.reflect.Member;
import top.canyie.pine.Pine;

/* JADX INFO: loaded from: classes.dex */
public abstract class MethodHook {
    public void afterCall(Pine.CallFrame callFrame) throws Throwable {
    }

    public void beforeCall(Pine.CallFrame callFrame) throws Throwable {
    }

    public class Unhook {
        private final Pine.HookRecord hookRecord;

        public Unhook(Pine.HookRecord hookRecord) {
            this.hookRecord = hookRecord;
        }

        public Member getTarget() {
            return this.hookRecord.target;
        }

        public MethodHook getCallback() {
            return MethodHook.this;
        }

        public void unhook() {
            Pine.getHookHandler().handleUnhook(this.hookRecord, MethodHook.this);
        }
    }
}
