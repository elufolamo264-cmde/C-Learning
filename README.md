# C 语言学习环境（已为你装好）

## 一、装了什么

| 组件 | 版本 | 位置 |
|---|---|---|
| GCC (C 编译器) | 16.2.0 | `C:\Users\Lenovo\msys64\ucrt64\bin\gcc.exe` |
| G++ (C++ 编译器) | 16.2.0 | 同上 `g++.exe` |
| GDB (调试器) | 18.1 | 同上 `gdb.exe` |
| GNU Make | 4.4 | 同上 `mingw32-make.exe` |
| VS Code | 1.99.3 | 已装好，含 C/C++ 扩展 |
| build.ps1 | — | 本目录，一键编译脚本（自动结束上次运行的程序） |

编译器目录已加入**用户 PATH**，新开的终端里直接输入 `gcc` 就能用（已经开着的程序要重启才生效）。

**记住一个快捷键：`Ctrl+Shift+B` = 编译并运行当前文件（备用 `Ctrl+Alt+B`）。**

---

## 二、三种运行方式

### 方式 1：VS Code 一键编译并运行（最常用）

1. 打开 VS Code，`文件 → 打开文件夹`，选 `C:\Users\Lenovo\Documents\C-Learning`
2. 打开任意 `.c` 文件
3. 按 **Ctrl+Shift+B** → 编译并在终端里直接运行

> 备用快捷键：**Ctrl+Alt+B**，效果完全一样（万一哪天又被输入法抢了键）。
>
> 也可以走菜单：`终端 → 运行任务 → run`。
>
> 📌 之前 Ctrl+Shift+B 一直没反应，是因为**搜狗输入法把这个组合键占用成了「颜文字面板」**。
> 该输入法已卸载，快捷键已经拿回来。

### 方式 2：VS Code 调试（F5，单步执行、看变量）

打开 `.c` 文件后按 **F5**，会自动编译并启动 gdb 调试。
- F9 打断点，F10 单步跳过，F11 单步进入
- 左侧「变量」面板看当前所有变量的值

### 方式 3：纯命令行

在文件夹里按住 Shift + 右键 →「在终端中打开」，或直接开 PowerShell：

```powershell
cd C:\Users\Lenovo\Documents\C-Learning
gcc hello.c -o hello.exe     # 编译
.\hello.exe                  # 运行
```

写错了想看清楚警告，加上这几个参数（推荐一直带着）：

```powershell
gcc -g -Wall -Wextra -std=c17 hello.c -o hello.exe
```

---

## 三、常见问题

**Q：终端里 `gcc` 提示「不是内部或外部命令」**
新开的窗口才会读到新的 PATH。把 VS Code 完全退出（不是最小化）再打开；还不行就注销/重启一次。

**Q：中文输出变成「浣犲ソ锛佽繖鏄」这种乱码**

原因：GCC 默认让程序输出 **UTF-8** 字节，而中文版 Windows 的控制台按 **GBK(936)** 来解码。
两边不一致，中文就变成了「浣犲ソ」。字符本身没坏，是解码错了。

现在**已经统一成 GBK**：编译任务里加了 `-fexec-charset=GBK`，程序直接吐 GBK 字节，
和中文 Windows 控制台的默认编码对上了。所以你只要用 `Ctrl+Shift+B` 重新编译，就不会乱码。

手动在命令行编译时，记得也带上这个参数：

```powershell
gcc -g -Wall -std=c17 -fexec-charset=GBK hello.c -o hello.exe
```

如果你之前在这个终端里执行过 `chcp 65001`，把它切回来：

```powershell
chcp 936
```

（判断当前编码：输入 `chcp`，显示 936 才是对的状态。）

**Q：编译报 `cannot open output file hello.exe: Permission denied`**

上一次的程序**还在运行**（比如它停在「请输入年份」那里等你输入），Windows 锁住了 exe 文件，
新的编译结果就写不进去。

用 `Ctrl+Shift+B` 时不会遇到这个问题——`build.ps1` 会先自动结束上一次的 `hello.exe` 再编译。
但如果你是手动敲 `gcc` 命令，就要先按 `Ctrl+C` 结束正在运行的程序。

**Q：程序好像「卡住了」，然后提示输入的不是整数**

它在等你从键盘输入。直接输入内容再按回车即可。
不要在这时把命令又粘贴一遍——那会被当成输入内容。想中断程序按 `Ctrl+C`。

**Q：编译报 `undefined reference to 'xxx'`**
函数名拼错，或者用了某个库却没链接（比如数学库要加 `-lm`，虽然 MinGW 通常不需要）。

**Q：老师的课件用 Dev-C++ / VC++ 6.0 怎么办**
你现在的 GCC 支持 C17/C23 标准，教材里 99% 的代码都能直接编译。少数老代码用到 `getch()`、`conio.h` 这种 Windows 特有函数，GCC 也有对应的 `conio.h` 兼容头，一般能过。

**Q：想装更多工具（比如 git、cmake）**
在开始菜单搜「MSYS2 UCRT64」，打开那个终端，用 `pacman -S 包名` 安装。
