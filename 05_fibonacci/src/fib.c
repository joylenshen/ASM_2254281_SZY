#include <stdio.h>
#include <stdint.h>
#include <string.h>
typedef struct { uint32_t w[4]; } u128;
static u128 memo[101]; static unsigned char done[101];
static u128 add128(u128 a,u128 b){ u128 r; uint64_t c=0; for(int i=0;i<4;i++){ uint64_t s=(uint64_t)a.w[i]+b.w[i]+c; r.w[i]=(uint32_t)s; c=s>>32;} return r;}
static u128 fib(int n){
 if(done[n]) return memo[n];
 u128 r;
 if(n==0){ memset(&r,0,sizeof r); }
 else if(n==1){ memset(&r,0,sizeof r); r.w[0]=1; }
 else r=add128(fib(n-1),fib(n-2));
 memo[n]=r; done[n]=1; return r;
}
static void print128(u128 a){
 char buf[40]; int i=0;
 if(!a.w[0]&&!a.w[1]&&!a.w[2]&&!a.w[3]){ putchar('0'); return; }
 while(a.w[0]||a.w[1]||a.w[2]||a.w[3]){
   uint64_t rem=0;
   for(int k=3;k>=0;k--){ uint64_t cur=(rem<<32)|a.w[k]; a.w[k]=(uint32_t)(cur/10); rem=cur%10; }
   buf[i++]='0'+(char)rem;
 }
 while(i--) putchar(buf[i]);
}
int main(void){
 int n; printf("Input n (1-100): "); fflush(stdout);
 if(scanf("%d",&n)!=1||n<1||n>100){ printf("Invalid input!\n"); return 1; }
 printf("F(n) = "); print128(fib(n)); printf("\n"); return 0;
}
