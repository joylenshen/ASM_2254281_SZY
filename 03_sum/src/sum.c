#include <stdio.h>
int main(void){
    int n, s=0;
    printf("N (1-100): "); fflush(stdout);
    if(scanf("%d",&n)!=1 || n<1 || n>100){ printf("Invalid input!\n"); return 1; }
    for(int i=1;i<=n;i++) s+=i;
    printf("SUM = %d\n", s);
    return 0;
}
