package top.niunaijun.blackbox.utils;

import java.io.BufferedReader;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ShellUtils {
    public static final String COMMAND_EXIT = "exit\n";
    public static final String COMMAND_LINE_END = "\n";
    public static final String COMMAND_SH = "sh";
    public static final String COMMAND_SU = "su";

    private ShellUtils() {
        throw new AssertionError();
    }

    public static boolean checkRootPermission() {
        return execCommand("echo root", true, false).result == 0;
    }

    public static CommandResult execCommand(String str, boolean z) {
        return execCommand(new String[]{str}, z, true);
    }

    public static CommandResult execCommand(List<String> list, boolean z) {
        return execCommand(list == null ? null : (String[]) list.toArray(new String[0]), z, true);
    }

    public static CommandResult execCommand(String[] strArr, boolean z) {
        return execCommand(strArr, z, true);
    }

    public static CommandResult execCommand(String str, boolean z, boolean z2) {
        return execCommand(new String[]{str}, z, z2);
    }

    public static CommandResult execCommand(List<String> list, boolean z, boolean z2) {
        return execCommand(list == null ? null : (String[]) list.toArray(new String[0]), z, z2);
    }

    /* JADX WARN: Code duplicated, block: B:104:0x012a  */
    /* JADX WARN: Code duplicated, block: B:114:0x0140 A[Catch: IOException -> 0x013c, TRY_LEAVE, TryCatch #20 {IOException -> 0x013c, blocks: (B:110:0x0138, B:114:0x0140), top: B:133:0x0138 }] */
    /* JADX WARN: Code duplicated, block: B:118:0x0149  */
    /* JADX WARN: Code duplicated, block: B:126:0x00f2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:128:0x010f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:149:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x00b4 A[Catch: IOException -> 0x00b8, TRY_LEAVE, TryCatch #1 {IOException -> 0x00b8, blocks: (B:47:0x00af, B:49:0x00b4), top: B:122:0x00af }] */
    /* JADX WARN: Code duplicated, block: B:54:0x00be  */
    /* JADX WARN: Code duplicated, block: B:79:0x00f8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:80:0x00fa A[Catch: IOException -> 0x00f6, TRY_LEAVE, TryCatch #3 {IOException -> 0x00f6, blocks: (B:76:0x00f2, B:80:0x00fa), top: B:126:0x00f2 }] */
    /* JADX WARN: Code duplicated, block: B:94:0x0115 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:95:0x0117 A[Catch: IOException -> 0x0113, TRY_LEAVE, TryCatch #4 {IOException -> 0x0113, blocks: (B:91:0x010f, B:95:0x0117), top: B:128:0x010f }] */
    /* JADX WARN: Code duplicated, block: B:99:0x0120 A[PHI: r2 r3 r9 r10
      0x0120: PHI (r2v5 ??) = (r2v3 ??), (r2v6 ??) binds: [B:83:0x0101, B:98:0x011e] A[DONT_GENERATE, DONT_INLINE]
      0x0120: PHI (r3v7 java.io.DataOutputStream) = (r3v5 java.io.DataOutputStream), (r3v8 java.io.DataOutputStream) binds: [B:83:0x0101, B:98:0x011e] A[DONT_GENERATE, DONT_INLINE]
      0x0120: PHI (r9v12 java.lang.StringBuilder) = (r9v10 java.lang.StringBuilder), (r9v13 java.lang.StringBuilder) binds: [B:83:0x0101, B:98:0x011e] A[DONT_GENERATE, DONT_INLINE]
      0x0120: PHI (r10v14 ??) = (r10v12 ??), (r10v15 ??) binds: [B:83:0x0101, B:98:0x011e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0, types: [boolean] */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v12 */
    /* JADX WARN: Type inference failed for: r10v13 */
    /* JADX WARN: Type inference failed for: r10v14, types: [java.lang.Process] */
    /* JADX WARN: Type inference failed for: r10v15 */
    /* JADX WARN: Type inference failed for: r10v16 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v23 */
    /* JADX WARN: Type inference failed for: r10v24 */
    /* JADX WARN: Type inference failed for: r10v27 */
    /* JADX WARN: Type inference failed for: r10v28 */
    /* JADX WARN: Type inference failed for: r10v3, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r10v34 */
    /* JADX WARN: Type inference failed for: r10v35 */
    /* JADX WARN: Type inference failed for: r10v36 */
    /* JADX WARN: Type inference failed for: r10v5 */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v10, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r1v11, types: [int] */
    /* JADX WARN: Type inference failed for: r1v16, types: [int] */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v25 */
    /* JADX WARN: Type inference failed for: r1v26 */
    /* JADX WARN: Type inference failed for: r1v27, types: [int] */
    /* JADX WARN: Type inference failed for: r1v28 */
    /* JADX WARN: Type inference failed for: r1v29 */
    /* JADX WARN: Type inference failed for: r1v30, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r1v9 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v5 */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v9 */
    /* JADX WARN: Type inference failed for: r9v1 */
    /* JADX WARN: Type inference failed for: r9v2, types: [java.lang.Process] */
    /* JADX WARN: Type inference failed for: r9v3 */
    /* JADX WARN: Type inference failed for: r9v31 */
    /* JADX WARN: Type inference failed for: r9v32 */
    public static CommandResult execCommand(String[] strArr, boolean z, boolean z2) throws Throwable {
        ?? r9;
        ?? r10;
        StringBuilder sb;
        Process process;
        DataOutputStream dataOutputStream;
        Process process2;
        DataOutputStream dataOutputStream2;
        DataOutputStream dataOutputStream3;
        DataOutputStream dataOutputStream4;
        Process process3;
        DataOutputStream dataOutputStream5;
        ?? r2;
        Process process4;
        DataOutputStream dataOutputStream6;
        DataOutputStream dataOutputStream7;
        ?? r1;
        ?? r3;
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2;
        BufferedReader bufferedReader3;
        BufferedReader bufferedReader4;
        DataOutputStream dataOutputStream8 = null;
        dataOutputStream8 = null;
        ?? WaitFor = -1;
        if (strArr != null) {
            try {
                if (strArr.length != 0) {
                    try {
                        Process processExec = Runtime.getRuntime().exec(z ? COMMAND_SU : COMMAND_SH);
                        try {
                            DataOutputStream dataOutputStream9 = new DataOutputStream(processExec.getOutputStream());
                            try {
                                try {
                                    for (String str : strArr) {
                                        if (str != null) {
                                            dataOutputStream9.write(str.getBytes());
                                            dataOutputStream9.writeBytes(COMMAND_LINE_END);
                                            dataOutputStream9.flush();
                                        }
                                    }
                                    dataOutputStream9.writeBytes(COMMAND_EXIT);
                                    dataOutputStream9.flush();
                                    WaitFor = processExec.waitFor();
                                    try {
                                        if (z2 != 0) {
                                            try {
                                                sb = new StringBuilder();
                                                try {
                                                    bufferedReader = new BufferedReader(new InputStreamReader(processExec.getInputStream()));
                                                    while (true) {
                                                        try {
                                                            String line = bufferedReader.readLine();
                                                            bufferedReader4 = bufferedReader;
                                                            if (line == null) {
                                                                break;
                                                            }
                                                            sb.append(line + COMMAND_LINE_END);
                                                        } catch (IOException e) {
                                                            e = e;
                                                            bufferedReader3 = bufferedReader;
                                                            z2 = processExec;
                                                            r3 = bufferedReader3;
                                                            r2 = WaitFor;
                                                            dataOutputStream7 = dataOutputStream9;
                                                            e.printStackTrace();
                                                            if (dataOutputStream7 != null) {
                                                                try {
                                                                    dataOutputStream7.close();
                                                                    if (r3 != 0) {
                                                                        r3.close();
                                                                    }
                                                                } catch (IOException e2) {
                                                                    e2.printStackTrace();
                                                                    if (z2 != 0) {
                                                                        z2.destroy();
                                                                    }
                                                                    sb = sb;
                                                                    WaitFor = r2;
                                                                    return new CommandResult(WaitFor, sb != null ? sb.toString() : null);
                                                                }
                                                            } else if (r3 != 0) {
                                                                r3.close();
                                                            }
                                                            if (z2 != 0) {
                                                                z2.destroy();
                                                            }
                                                            sb = sb;
                                                            WaitFor = r2;
                                                        } catch (Exception e3) {
                                                            e = e3;
                                                            bufferedReader2 = bufferedReader;
                                                            z2 = processExec;
                                                            r1 = bufferedReader2;
                                                            r2 = WaitFor;
                                                            dataOutputStream7 = dataOutputStream9;
                                                            e.printStackTrace();
                                                            if (dataOutputStream7 != null) {
                                                                try {
                                                                    dataOutputStream7.close();
                                                                    if (r1 != 0) {
                                                                        r1.close();
                                                                    }
                                                                } catch (IOException e4) {
                                                                    e4.printStackTrace();
                                                                    if (z2 != 0) {
                                                                        z2.destroy();
                                                                    }
                                                                    sb = sb;
                                                                    WaitFor = r2;
                                                                    return new CommandResult(WaitFor, sb != null ? sb.toString() : null);
                                                                }
                                                            } else if (r1 != 0) {
                                                                r1.close();
                                                            }
                                                            if (z2 != 0) {
                                                                z2.destroy();
                                                            }
                                                            sb = sb;
                                                            WaitFor = r2;
                                                        } catch (Throwable th) {
                                                            th = th;
                                                            dataOutputStream8 = dataOutputStream9;
                                                            r9 = processExec;
                                                            r10 = bufferedReader;
                                                            if (dataOutputStream8 != null) {
                                                                try {
                                                                    dataOutputStream8.close();
                                                                    if (r10 != 0) {
                                                                        r10.close();
                                                                    }
                                                                } catch (IOException e5) {
                                                                    e5.printStackTrace();
                                                                    if (r9 != 0) {
                                                                        throw th;
                                                                    }
                                                                    r9.destroy();
                                                                    throw th;
                                                                }
                                                            } else if (r10 != 0) {
                                                                r10.close();
                                                            }
                                                            if (r9 != 0) {
                                                                throw th;
                                                            }
                                                            r9.destroy();
                                                            throw th;
                                                        }
                                                    }
                                                    dataOutputStream9.close();
                                                    if (bufferedReader4 != null) {
                                                        bufferedReader4.close();
                                                    }
                                                    if (processExec != null) {
                                                        processExec.destroy();
                                                    }
                                                } catch (IOException e6) {
                                                    bufferedReader3 = null;
                                                    e = e6;
                                                } catch (Exception e7) {
                                                    bufferedReader2 = null;
                                                    e = e7;
                                                }
                                            } catch (IOException e8) {
                                                e = e8;
                                                z2 = processExec;
                                                sb = null;
                                                dataOutputStream7 = dataOutputStream9;
                                                r2 = WaitFor;
                                                r3 = 0;
                                            } catch (Exception e9) {
                                                e = e9;
                                                z2 = processExec;
                                                sb = null;
                                                dataOutputStream7 = dataOutputStream9;
                                                r2 = WaitFor;
                                                r1 = 0;
                                            }
                                            return new CommandResult(WaitFor, sb != null ? sb.toString() : null);
                                        }
                                        sb = null;
                                        bufferedReader4 = null;
                                        dataOutputStream9.close();
                                        if (bufferedReader4 != null) {
                                            bufferedReader4.close();
                                        }
                                    } catch (IOException e10) {
                                        e10.printStackTrace();
                                    }
                                    if (processExec != null) {
                                        processExec.destroy();
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    bufferedReader = null;
                                }
                            } catch (IOException e11) {
                                e = e11;
                                process4 = processExec;
                                sb = null;
                                dataOutputStream6 = null;
                                dataOutputStream4 = dataOutputStream9;
                                r2 = -1;
                                r3 = dataOutputStream6;
                                dataOutputStream7 = dataOutputStream4;
                                z2 = process4;
                                e.printStackTrace();
                                if (dataOutputStream7 != null) {
                                    dataOutputStream7.close();
                                    if (r3 != 0) {
                                        r3.close();
                                    }
                                } else if (r3 != 0) {
                                    r3.close();
                                }
                                if (z2 != 0) {
                                    z2.destroy();
                                }
                                sb = sb;
                                WaitFor = r2;
                                return new CommandResult(WaitFor, sb != null ? sb.toString() : null);
                            } catch (Exception e12) {
                                e = e12;
                                process3 = processExec;
                                sb = null;
                                dataOutputStream5 = null;
                                dataOutputStream3 = dataOutputStream9;
                                r2 = -1;
                                r1 = dataOutputStream5;
                                dataOutputStream7 = dataOutputStream3;
                                z2 = process3;
                                e.printStackTrace();
                                if (dataOutputStream7 != null) {
                                    dataOutputStream7.close();
                                    if (r1 != 0) {
                                        r1.close();
                                    }
                                } else if (r1 != 0) {
                                    r1.close();
                                }
                                if (z2 != 0) {
                                    z2.destroy();
                                }
                                sb = sb;
                                WaitFor = r2;
                                return new CommandResult(WaitFor, sb != null ? sb.toString() : null);
                            }
                        } catch (IOException e13) {
                            e = e13;
                            process2 = processExec;
                            sb = null;
                            dataOutputStream2 = null;
                            dataOutputStream4 = dataOutputStream2;
                            dataOutputStream6 = dataOutputStream2;
                            process4 = process2;
                            r2 = -1;
                            r3 = dataOutputStream6;
                            dataOutputStream7 = dataOutputStream4;
                            z2 = process4;
                            e.printStackTrace();
                            if (dataOutputStream7 != null) {
                                dataOutputStream7.close();
                                if (r3 != 0) {
                                    r3.close();
                                }
                            } else if (r3 != 0) {
                                r3.close();
                            }
                            if (z2 != 0) {
                                z2.destroy();
                            }
                            sb = sb;
                            WaitFor = r2;
                            return new CommandResult(WaitFor, sb != null ? sb.toString() : null);
                        } catch (Exception e14) {
                            e = e14;
                            process = processExec;
                            sb = null;
                            dataOutputStream = null;
                            dataOutputStream3 = dataOutputStream;
                            dataOutputStream5 = dataOutputStream;
                            process3 = process;
                            r2 = -1;
                            r1 = dataOutputStream5;
                            dataOutputStream7 = dataOutputStream3;
                            z2 = process3;
                            e.printStackTrace();
                            if (dataOutputStream7 != null) {
                                dataOutputStream7.close();
                                if (r1 != 0) {
                                    r1.close();
                                }
                            } else if (r1 != 0) {
                                r1.close();
                            }
                            if (z2 != 0) {
                                z2.destroy();
                            }
                            sb = sb;
                            WaitFor = r2;
                            return new CommandResult(WaitFor, sb != null ? sb.toString() : null);
                        } catch (Throwable th3) {
                            th = th3;
                            r10 = 0;
                            r9 = processExec;
                        }
                    } catch (IOException e15) {
                        e = e15;
                        sb = null;
                        process2 = null;
                        dataOutputStream2 = null;
                    } catch (Exception e16) {
                        e = e16;
                        sb = null;
                        process = null;
                        dataOutputStream = null;
                    } catch (Throwable th4) {
                        th = th4;
                        r9 = 0;
                        r10 = 0;
                    }
                    return new CommandResult(WaitFor, sb != null ? sb.toString() : null);
                }
            } catch (Throwable th5) {
                th = th5;
                r9 = z2;
                r10 = WaitFor;
                dataOutputStream8 = dataOutputStream7;
            }
        }
        return new CommandResult(-1, null);
    }

    public static class CommandResult {
        public int result;
        public String successMsg;

        public CommandResult(int i) {
            this.result = i;
        }

        public CommandResult(int i, String str) {
            this.result = i;
            this.successMsg = str;
        }
    }
}
