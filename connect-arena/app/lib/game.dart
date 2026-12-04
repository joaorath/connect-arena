class Game {
  static List<int> empty() => List.filled(42, 0);
  static int slot(List<int> b, int c) {
    if (c < 0 || c > 6) return -1;
    for (var r = 5; r >= 0; r--) { if (b[r*7+c] == 0) return r*7+c; }
    return -1;
  }
  static int result(List<int> b) {
    for (var r=0;r<6;r++) { for(var c=0;c<7;c++) {
      final p=b[r*7+c]; if(p==0) continue;
      for(final d in [[0,1],[1,0],[1,1],[1,-1]]) {
        final er=r+3*d[0], ec=c+3*d[1];
        if(er<0||er>=6||ec<0||ec>=7) continue;
        if(List.generate(4,(i)=>b[(r+i*d[0])*7+c+i*d[1]]).every((v)=>v==p)) return p;
      }
    }}
    return b.contains(0)?0:3;
  }
  static int cpu(List<int> b) {
    const order=[3,2,4,1,5,0,6];
    for(final p in [2,1]) { for(final c in order) {
      final i=slot(b,c); if(i<0) continue;
      final copy=List<int>.from(b)..[i]=p;
      if(result(copy)==p) return c;
    }}
    return order.firstWhere((c)=>slot(b,c)>=0,orElse:()=>-1);
  }
}
