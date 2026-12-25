// Count terms that a size-descent proof cannot settle: head redex, and no redex shrinks.
#include <cstdio>
#include <vector>
#include <cstdlib>
struct T{int k,i;const T*a,*b;int sz,occ,fv;}; // k:0 var 1 lam 2 app
static int ssz(const T*t,int k,const T*a){ if(t->k==0){int i=t->i; if(i<k) return i+2; if(i==k) return a->sz+k*a->occ; return i+1;}
 if(t->k==1) return 2+ssz(t->a,k+1,a); return 2+ssz(t->a,k,a)+ssz(t->b,k,a);}
static int occf(const T*t,int d){ if(t->k==0) return t->i>=d; if(t->k==1) return occf(t->a,d+1); return occf(t->a,d)+occf(t->b,d);}
int main(int c,char**v){int N=atoi(v[1]);
 // G[n][f]: good terms of size n whose free-variable bound is exactly f
 std::vector<std::vector<std::vector<const T*>>> G(N+1,std::vector<std::vector<const T*>>(N/2+2));
 auto mk=[&](T x){x.occ=occf(&x,0);return new T(x);};
 unsigned long long cum=0;
 for(int n=2;n<=N;n++){ unsigned long long hard=0,good=0;
  auto add=[&](T x,bool head){ if(x.sz+2*x.fv>N) return; G[n][x.fv].push_back(mk(x)); };
  int i=n-2; if(i>=0 && n+2*(i+1)<=N) add({0,i,0,0,n,0,i+1},false);
  if(n>=4) for(int f=0;f<=N/2;f++) for(const T*b:G[n-2][f]) add({1,0,b,0,n,0,f?f-1:0},false);
  for(int l=2;l<=n-4;l++){int r=n-2-l; for(int f=0;f<=N/2;f++) for(const T*p:G[l][f]) for(int g=0;g<=N/2;g++){int m=f>g?f:g; if(n+2*m>N) continue; for(const T*q:G[r][g]){
     if(p->k==1 && ssz(p->a,0,q) < n) continue;
     const T*h=p; while(h->k==2) h=h->a;
     T x={2,0,p,q,n,0,m}; if(h->k==1){ // head redex: kernel must check
        for(int d=m; n+2*d<=N; d++) {} hard++; }
     add(x,false);} }}
  for(auto&v:G[n]) good+=v.size();
  cum+=hard; if(n>=16) {printf("n=%d good=%llu head_redex_hard=%llu cumulative=%llu\n",n,good,hard,cum); fflush(stdout);}
 }}
