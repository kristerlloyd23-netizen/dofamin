package com.dofamine.oxide;

import external.org.apache.commons.lang3.CharUtils;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.UByte;
import kotlinx.coroutines.scheduling.WorkQueueKt;

/* JADX INFO: loaded from: classes3.dex */
final class NativeCrashSummary {
    private static final int LIMIT = 2097152;

    NativeCrashSummary() {
    }

    private static final class Field {
        Reader bytes;
        int number;
        long value;
        int wire;

        private Field() {
        }
    }

    private static final class Reader {
        final byte[] data;
        final int end;
        int pos;

        Reader(byte[] bArr, int i, int i2) {
            this.data = bArr;
            this.pos = i;
            this.end = i2;
        }

        long varint() throws IOException {
            long j = 0;
            for (int i = 0; i < 64; i += 7) {
                if (this.pos >= this.end) {
                    throw new IOException("Truncated varint");
                }
                byte[] bArr = this.data;
                int i2 = this.pos;
                this.pos = i2 + 1;
                int i3 = bArr[i2] & UByte.MAX_VALUE;
                if (i == 63 && (i3 & 254) != 0) {
                    throw new IOException("Varint overflow");
                }
                j |= ((long) (i3 & WorkQueueKt.MASK)) << i;
                if ((i3 & 128) == 0) {
                    return j;
                }
            }
            throw new IOException("Invalid varint");
        }

        Field next() throws IOException {
            if (this.pos == this.end) {
                return null;
            }
            long jVarint = varint();
            if (jVarint <= 0 || jVarint > 4294967295L) {
                throw new IOException("Invalid field");
            }
            Field field = new Field();
            field.number = (int) (jVarint >>> 3);
            field.wire = (int) (jVarint & 7);
            if (field.number == 0) {
                throw new IOException("Invalid number");
            }
            if (field.wire == 0) {
                field.value = varint();
            } else if (field.wire == 2) {
                long jVarint2 = varint();
                if (jVarint2 < 0 || jVarint2 > this.end - this.pos) {
                    throw new IOException("Invalid length");
                }
                int i = (int) jVarint2;
                field.bytes = new Reader(this.data, this.pos, this.pos + i);
                this.pos += i;
            } else if (field.wire == 1 || field.wire == 5) {
                int i2 = field.wire == 1 ? 8 : 4;
                if (this.end - this.pos < i2) {
                    throw new IOException("Truncated fixed field");
                }
                this.pos += i2;
            } else {
                throw new IOException("Unsupported wire type");
            }
            return field;
        }

        String text() {
            return new String(this.data, this.pos, Math.min(this.end - this.pos, 240), StandardCharsets.UTF_8).replace('\n', ' ').replace(CharUtils.CR, ' ');
        }
    }

    static String read(InputStream inputStream) throws IOException {
        if (inputStream == null) {
            return "Native stack: системный журнал уже недоступен";
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int i = inputStream.read(bArr);
            if (i == -1) {
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                Reader reader = new Reader(byteArray, 0, byteArray.length);
                ArrayList<Reader> arrayList = new ArrayList();
                String strText = "";
                String strText2 = strText;
                String strGroup = strText2;
                boolean z = false;
                long j = 0;
                long j2 = 0;
                while (true) {
                    Field next = reader.next();
                    int i2 = 2;
                    if (next == null) {
                        break;
                    }
                    if (next.number == 6 && next.wire == 0) {
                        j2 = next.value;
                    }
                    if (next.number == 10 && next.bytes != null) {
                        while (true) {
                            Field next2 = next.bytes.next();
                            if (next2 == null) {
                                break;
                            }
                            if (next2.number == i2 && next2.bytes != null) {
                                strText = next2.bytes.text();
                            }
                            if (next2.number == 3 && next2.wire == 0) {
                                j = (int) next2.value;
                                z = true;
                            }
                            if (next2.number != 4 || next2.bytes == null) {
                                i2 = 2;
                            } else {
                                strText2 = next2.bytes.text();
                                i2 = 2;
                            }
                        }
                    }
                    if (next.number == 15 && next.bytes != null) {
                        while (true) {
                            Field next3 = next.bytes.next();
                            if (next3 == null) {
                                break;
                            }
                            if (next3.number == 1 && next3.bytes != null) {
                                Matcher matcher = Pattern.compile("seccomp prevented call to disallowed [a-zA-Z0-9_-]+ system call [0-9]+").matcher(next3.bytes.text());
                                if (matcher.find()) {
                                    strGroup = matcher.group();
                                }
                            }
                        }
                    }
                    if (next.number == 16 && next.bytes != null && arrayList.size() < 512) {
                        arrayList.add(next.bytes);
                    }
                }
                StringBuilder sbAppend = new StringBuilder("Native stack: ").append(strText);
                if (z) {
                    sbAppend.append(" · code ").append(j);
                }
                if (!strText2.isEmpty()) {
                    sbAppend.append(" (").append(strText2).append(")");
                }
                if (!strGroup.isEmpty()) {
                    sbAppend.append("\nCause: ").append(strGroup);
                }
                for (Reader reader2 : arrayList) {
                    Reader reader3 = null;
                    long j3 = 0;
                    while (true) {
                        Field next4 = reader2.next();
                        if (next4 == null) {
                            break;
                        }
                        if (next4.number == 1 && next4.wire == 0) {
                            j3 = next4.value;
                        }
                        if (next4.number == 2 && next4.bytes != null) {
                            reader3 = next4.bytes;
                        }
                    }
                    if (j3 == j2 && reader3 != null) {
                        int i3 = 0;
                        while (true) {
                            Field next5 = reader3.next();
                            if (next5 == null) {
                                break;
                            }
                            if (next5.number == 2 && next5.bytes != null) {
                                sbAppend.append(" · поток ").append(next5.bytes.text());
                            }
                            if (next5.number == 4 && next5.bytes != null) {
                                if (i3 < 12) {
                                    String strText3 = "";
                                    String strText4 = strText3;
                                    long j4 = 0;
                                    while (true) {
                                        Field next6 = next5.bytes.next();
                                        if (next6 == null) {
                                            break;
                                        }
                                        if (next6.number == 1 && next6.wire == 0) {
                                            j4 = next6.value;
                                        }
                                        if (next6.number == 4 && next6.bytes != null) {
                                            strText4 = next6.bytes.text();
                                        }
                                        if (next6.number == 6 && next6.bytes != null) {
                                            strText3 = next6.bytes.text();
                                        }
                                    }
                                    int i4 = i3 + 1;
                                    sbAppend.append("\n  #").append(i3).append(" ").append(strText3.substring(strText3.lastIndexOf(47) + 1)).append(" +0x").append(Long.toHexString(j4));
                                    if (!strText4.isEmpty()) {
                                        sbAppend.append(" ").append(strText4);
                                    }
                                    i3 = i4;
                                }
                            }
                        }
                    }
                }
                return sbAppend.toString();
            }
            if (byteArrayOutputStream.size() + i > 2097152) {
                throw new IOException("Tombstone exceeds size limit");
            }
            byteArrayOutputStream.write(bArr, 0, i);
        }
    }
}
