/* hello.c —— 你的第一个 C 程序
 * 在 VS Code 里按 Ctrl+Shift+B 可以直接编译并运行
 */
#include <stdio.h>

int main(void) {
    int year = 0;

    printf("你好！这是你的第一个 C 程序。\n");
    printf("请输入你的出生年份，然后按回车：");

    if (scanf("%d", &year) != 1)
     {
        printf("输入的不是一个整数，程序结束。\n");
        return 1;
    }

    printf("你今年大约 %d 岁。\n", 2026 - year);
    return 0;
}
