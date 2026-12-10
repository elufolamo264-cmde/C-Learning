/* 练习2.c —— 输入两个整数，输出它们的和
 * 用来演示：改代码 → 编译运行 → 提交 → 推送到 GitHub 的完整流程
 */
#include <stdio.h>

int main(void) {
    int a = 0;
    int b = 0;

    printf("请输入两个整数（用空格隔开）：");

    if (scanf("%d %d", &a, &b) != 2) {
        printf("输入格式不对，程序结束。\n");
        return 1;
    }

    printf("%d + %d = %d\n", a, b, a + b);
    return 0;
}
