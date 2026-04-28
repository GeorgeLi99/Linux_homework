# 课后作业：综合运用GCC、Makefile、GDB和函数库制作

编写一个简单的C语言程序，计算圆的面积，要求：

1. **模块化设计**：将程序拆分为以下文件：
   - `circle.h`：声明计算距离、面积和圆面积的函数。
   - `distance.c`：实现两点间距离函数 `double distance(double x1, double y1, double x2, double y2)`。
   - `area.c`：实现根据半径计算面积的函数 `double area(double radius)`。
   - `circle_area.c`：实现根据两点坐标计算圆面积的函数 `double area_point(double x1, double y1, double x2, double y2)`，并调用 `distance` 和 `area`。
   - `main.c`：调用 `area_point` 计算并输出圆面积。

2. **静态库与动态库制作**：
   - 将 `distance.c`、`area.c` 和 `circle_area.c` 编译成目标文件。
   - 制作静态库 `libcircle.a` 和动态库 `libcircle.so`。

3. **Makefile编写**：
   - 编写 Makefile，支持以下目标：
     - `all`：编译生成使用静态库的可执行文件 `main_static` 和使用动态库的可执行文件 `main_dynamic`。
     - `clean`：删除所有目标文件、库文件和可执行文件。
     - `run`：运行 `main_dynamic`。

4. **调试与测试**：
   - 使用 `gdb` 调试 `main_dynamic`，在 `area_point` 函数入口处设置断点，观察半径计算结果是否正确。
   - 使用 `printf` 输出中间变量（如 `dx`、`dy`、`dsquared`、`radius`）验证计算过程。

5. **符号分析与反汇编**：
   - 使用 `nm` 命令查看 `libcircle.a` 和 `libcircle.so` 中的符号列表。
   - 使用 `objdump -d` 反汇编 `main_static`，观察代码段中是否包含了 `distance`、`area`、`area_point` 的实现。

6. **提交内容**：
   - 所有源代码文件（`.c` 和 `.h`）。
   - Makefile。
   - 一个简要的实验报告（PDF 或 TXT），包含：
     - 编译和运行过程的截图或文字记录。
     - `gdb` 调试过程的关键步骤。
     - `nm` 和 `objdump` 的输出分析。

**提示：**  
- 编译动态库时需要使用 `-fPIC` 和 `-shared` 选项。
- 运行时若找不到动态库，需设置 `LD_LIBRARY_PATH` 环境变量。
- 参考课件中的“增量式实现函数”和“制作函数库”章节。