#include <stdio.h>
static int leap(int y){ return (y%400==0)||(y%100!=0&&y%4==0); }
static int days(int y,int m){ static const int d[]={31,28,31,30,31,30,31,31,30,31,30,31}; if(m==2) return d[m-1]+leap(y); return d[m-1]; }
static int firstwd(int y,int m){ int yy=y,mm=m; if(mm<3){mm+=12;yy--;} int Y=yy/100, y2=yy%100; int h=(1+(mm+1)*13/5+y2+y2/4+Y/4+5*Y)%7; return (h+6)%7; }
int main(void){
 int y,m; printf("Please input year (1900-2099): "); fflush(stdout); if(scanf("%d",&y)!=1){return 1;}
 printf("Please input month (1-12): "); fflush(stdout); if(scanf("%d",&m)!=1){return 1;}
 if(y<1900||y>2099||m<1||m>12){printf("Invalid input!\n");return 1;}
 printf("%d %d\nSu Mo Tu We Th Fr Sa\n",y,m);
 int f=firstwd(y,m), d=days(y,m), col=f;
 for(int i=0;i<f;i++) printf("   ");
 for(int day=1;day<=d;day++){ printf("%-3d",day); if(++col==7){printf("\n");col=0;} }
 if(col) printf("\n"); return 0;
}
