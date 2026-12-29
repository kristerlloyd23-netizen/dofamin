package top.canyie.pine.utils;

import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class Three<A, B, C> {
    public A a;
    public B b;
    public C c;

    public Three() {
    }

    public Three(A a, B b, C c) {
        this.a = a;
        this.b = b;
        this.c = c;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof Three)) {
            return false;
        }
        Three three = (Three) obj;
        return Objects.equals(this.a, three.a) && Objects.equals(this.b, three.b) && Objects.equals(this.c, three.c);
    }

    public int hashCode() {
        return (Objects.hashCode(this.a) ^ Objects.hashCode(this.b)) ^ Objects.hashCode(this.c);
    }

    public String toString() {
        return "Three{A: " + this.a + "; b: " + this.b + "; c: " + this.c + "}";
    }
}
