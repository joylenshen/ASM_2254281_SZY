# 日常作业

汇编语言课程 9 次作业。每题一文件夹，含题目图片、`src/` 源码、`build/` 产物与 `实验报告.md`，输入输出写入报告。

| 文件夹 | 内容 |
|---|---|
| `01_hello-world` | Hello World；DEBUG 查看反汇编与手写内存 |
| `02_ascii-table` | 输出 a～z；`LOOP` 版、条件跳转版、C 版 |
| `03_sum` | 1～100 累加和；输入 n 求和，含输入校验 |
| `04_mul9-table` | 九九乘法表，过程调用打印乘积 |
| `05_fibonacci` | 递归斐波那契，128 位结果，备忘表 |
| `06_calendar` | 输出日历，双代码段、远调用 |
| `07_calendar-modules` | 日历多模块拆分 |
| `08_salary-table` | 工资表，32 位除法与打印 |
| `09_overflow` | 接管 4 号中断，`INTO` 触发溢出 |

## 环境

- DOSBox 0.74-3：运行 DOS 程序。
- MASM 5.00、LINK 3.60：位于 `tools/dos/`，单文件与多模块均可汇编链接。
- JWasm：单文件直编 DOS MZ 程序。
- Visual Studio：C 对照程序与反汇编分析。
- 尚缺：原版 `DEBUG.EXE`、Turbo C++ 3.0（仅第九次 C 内联汇编需要，汇编版已完成）。

DOSBox 挂载对中文路径支持较差，运行异常时将目录复制至纯英文路径（如 `C:\asmwork`）再挂载。

检查环境与启动：

```powershell
.\scripts\check-env.ps1
.\scripts\run-dosbox.ps1 01_hello-world
```

另见 [环境说明.md](环境说明.md)、[执行计划.md](执行计划.md)、[汇编教程.md](汇编教程.md)。
