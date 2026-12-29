package top.canyie.pine.entry;

import top.canyie.pine.Pine;
import top.canyie.pine.utils.Three;

/* JADX INFO: loaded from: classes.dex */
public final class Arm64Entry {
    private static final long BYTE_BITS = 255;
    private static final int CR_SIZE = 7;
    private static final int FPR_SIZE = 8;
    private static final long INT_BITS = 4294967295L;
    private static final long SHORT_BITS = 65535;
    private static final boolean[] EMPTY_BOOLEAN_ARRAY = new boolean[0];
    private static final long[] EMPTY_LONG_ARRAY = new long[0];
    private static final double[] EMPTY_DOUBLE_ARRAY = new double[0];

    private Arm64Entry() {
    }

    private static void voidBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        handleBridge(j, j2, j3, j4, j5, j6, j7);
    }

    private static int intBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return ((Integer) handleBridge(j, j2, j3, j4, j5, j6, j7)).intValue();
    }

    private static long longBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return ((Long) handleBridge(j, j2, j3, j4, j5, j6, j7)).longValue();
    }

    private static double doubleBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return ((Double) handleBridge(j, j2, j3, j4, j5, j6, j7)).doubleValue();
    }

    private static float floatBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return ((Float) handleBridge(j, j2, j3, j4, j5, j6, j7)).floatValue();
    }

    private static boolean booleanBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return ((Boolean) handleBridge(j, j2, j3, j4, j5, j6, j7)).booleanValue();
    }

    private static char charBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return ((Character) handleBridge(j, j2, j3, j4, j5, j6, j7)).charValue();
    }

    private static byte byteBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return ((Byte) handleBridge(j, j2, j3, j4, j5, j6, j7)).byteValue();
    }

    private static short shortBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return ((Short) handleBridge(j, j2, j3, j4, j5, j6, j7)).shortValue();
    }

    private static Object objectBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        return handleBridge(j, j2, j3, j4, j5, j6, j7);
    }

    private static Object handleBridge(long j, long j2, long j3, long j4, long j5, long j6, long j7) throws Throwable {
        Object object;
        int i;
        int i2;
        Object[] objArr;
        long j8;
        Object object2;
        long jDoubleToLongBits;
        int i3;
        Object objValueOf;
        long jCloneExtras = Pine.cloneExtras(j2);
        Pine.log("handleBridge: artMethod=%#x originExtras=%#x extras=%#x sp=%#x", Long.valueOf(j), Long.valueOf(j2), Long.valueOf(jCloneExtras), Long.valueOf(j3));
        Pine.HookRecord hookRecord = Pine.getHookRecord(j);
        Three<long[], long[], double[]> args = getArgs(hookRecord, jCloneExtras, j3, j4, j5, j6, j7);
        long[] jArr = args.a;
        long[] jArr2 = args.b;
        double[] dArr = args.c;
        long jCurrentArtThread0 = Pine.currentArtThread0();
        if (hookRecord.isStatic) {
            object = null;
            i = 0;
            i2 = 0;
        } else {
            object = Pine.getObject(jCurrentArtThread0, jArr[0]);
            i = 1;
            i2 = 1;
        }
        if (hookRecord.paramNumber > 0) {
            objArr = new Object[hookRecord.paramNumber];
            int i4 = 0;
            int i5 = 0;
            while (i4 < hookRecord.paramNumber) {
                Class<?> cls = hookRecord.paramTypes[i4];
                if (cls == Double.TYPE) {
                    if (i5 < dArr.length) {
                        i3 = i5 + 1;
                        objValueOf = Double.valueOf(dArr[i5]);
                    } else {
                        object2 = Double.valueOf(Double.longBitsToDouble(jArr2[i2]));
                    }
                    objArr[i4] = objValueOf;
                    i2++;
                    i4++;
                    i5 = i3;
                } else if (cls == Float.TYPE) {
                    if (i5 < dArr.length) {
                        jDoubleToLongBits = Double.doubleToLongBits(dArr[i5]);
                        i5++;
                    } else {
                        jDoubleToLongBits = jArr2[i2];
                    }
                    object2 = Float.valueOf(Float.intBitsToFloat((int) (jDoubleToLongBits & INT_BITS)));
                } else {
                    if (i < jArr.length) {
                        j8 = jArr[i];
                        i++;
                    } else {
                        j8 = jArr2[i2];
                    }
                    if (cls.isPrimitive()) {
                        if (cls == Integer.TYPE) {
                            object2 = Integer.valueOf((int) (j8 & INT_BITS));
                        } else if (cls == Long.TYPE) {
                            object2 = Long.valueOf(j8);
                        } else if (cls == Boolean.TYPE) {
                            object2 = Boolean.valueOf(j8 != 0);
                        } else if (cls == Short.TYPE) {
                            object2 = Short.valueOf((short) (j8 & SHORT_BITS));
                        } else if (cls == Character.TYPE) {
                            object2 = Character.valueOf((char) (j8 & SHORT_BITS));
                        } else if (cls == Byte.TYPE) {
                            object2 = Byte.valueOf((byte) (j8 & BYTE_BITS));
                        } else {
                            throw new AssertionError("Unknown primitive type: " + cls);
                        }
                    } else {
                        object2 = Pine.getObject(jCurrentArtThread0, j8 & INT_BITS);
                    }
                }
                Object obj = object2;
                i3 = i5;
                objValueOf = obj;
                objArr[i4] = objValueOf;
                i2++;
                i4++;
                i5 = i3;
            }
        } else {
            objArr = Pine.EMPTY_OBJECT_ARRAY;
        }
        return Pine.handleCall(hookRecord, object, objArr);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x003f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:29:0x0041  */
    /* JADX WARN: Code duplicated, block: B:30:0x0044  */
    /* JADX WARN: Code duplicated, block: B:32:0x0047  */
    /* JADX WARN: Code duplicated, block: B:35:0x004c  */
    /* JADX WARN: Code duplicated, block: B:38:0x0052  */
    /* JADX WARN: Code duplicated, block: B:39:0x0055  */
    private static Three<long[], long[], double[]> getArgs(Pine.HookRecord hookRecord, long j, long j2, long j3, long j4, long j5, long j6) {
        int i;
        int i2;
        boolean[] zArr;
        boolean z;
        boolean z2;
        int i3 = hookRecord.paramNumber;
        int i4 = 0;
        if (hookRecord.isStatic) {
            i = 0;
            i2 = 0;
        } else {
            i3++;
            i = 1;
            i2 = 1;
        }
        if (i3 != 0) {
            boolean[] zArr2 = new boolean[i3];
            if (!hookRecord.isStatic) {
                zArr2[0] = false;
            }
            int i5 = 0;
            for (int i6 = 0; i6 < hookRecord.paramNumber; i6++) {
                Class<?> cls = hookRecord.paramTypes[i6];
                if (cls == Double.TYPE) {
                    z = true;
                } else {
                    if (cls == Float.TYPE) {
                        z = true;
                    } else if (cls == Long.TYPE) {
                        z = false;
                    } else {
                        z = false;
                    }
                    z2 = false;
                    if (z) {
                        if (i5 < 8) {
                            i5++;
                        }
                    } else if (i < 7) {
                        i++;
                    }
                    i2 += z2 ? 8 : 4;
                    if (hookRecord.isStatic) {
                        zArr2[i6] = z2;
                    } else {
                        zArr2[i6 + 1] = z2;
                    }
                }
                z2 = true;
                if (z) {
                    if (i5 < 8) {
                        i5++;
                    }
                } else if (i < 7) {
                    i++;
                }
                i2 += z2 ? 8 : 4;
                if (hookRecord.isStatic) {
                    zArr2[i6] = z2;
                } else {
                    zArr2[i6 + 1] = z2;
                }
            }
            zArr = zArr2;
            i4 = i5;
        } else {
            zArr = EMPTY_BOOLEAN_ARRAY;
        }
        long[] jArr = i != 0 ? new long[i] : EMPTY_LONG_ARRAY;
        long[] jArr2 = i2 != 0 ? new long[i2] : EMPTY_LONG_ARRAY;
        double[] dArr = i4 != 0 ? new double[i4] : EMPTY_DOUBLE_ARRAY;
        Pine.getArgsArm64(j, j2, zArr, jArr, jArr2, dArr);
        if (i >= 4) {
            jArr[3] = j3;
            if (i != 4) {
                jArr[4] = j4;
                if (i != 5) {
                    jArr[5] = j5;
                    if (i != 6) {
                        jArr[6] = j6;
                    }
                }
            }
        }
        return new Three<>(jArr, jArr2, dArr);
    }
}
