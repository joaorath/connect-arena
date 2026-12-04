import 'dart:math';

enum Difficulty { beginner, intermediate, professional }
extension DifficultyText on Difficulty {
 String get label => switch(this) { Difficulty.beginner => 'Iniciante', Difficulty.intermediate => 'Intermediário', Difficulty.professional => 'Profissional' };
 String get description => switch(this) { Difficulty.beginner => 'Jogadas aleatórias', Difficulty.intermediate => 'Ataque e defesa imediatos', Difficulty.professional => 'Busca estratégica de até 5 jogadas' };
}
int cpuJob((List<int>, Difficulty) job) => Game.cpu(job.$1, difficulty: job.$2);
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
  static int cpu(List<int> b, {Difficulty difficulty = Difficulty.intermediate, Random? random}) {
    if (result(b) != 0) return -1;
    final legal = [for (var c=0;c<7;c++) if(slot(b,c)>=0) c];
    if (legal.isEmpty) return -1;
    if (difficulty == Difficulty.beginner) return legal[(random??Random()).nextInt(legal.length)];
    if (difficulty == Difficulty.professional) {
      final copy = List<int>.from(b);
      var best = -1000000, choice = legal.first;
      for (final c in [3,2,4,1,5,0,6]) {
        final i=slot(copy,c); if(i<0) continue;
        copy[i]=2;
        final score=_search(copy,4,1,best,1000000);
        copy[i]=0;
        if(score>best){best=score;choice=c;}
      }
      return choice;
    }
    const order=[3,2,4,1,5,0,6];
    for(final p in [2,1]) { for(final c in order) {
      final i=slot(b,c); if(i<0) continue;
      final copy=List<int>.from(b)..[i]=p;
      if(result(copy)==p) return c;
    }}
    return order.firstWhere((c)=>slot(b,c)>=0,orElse:()=>-1);
  }
  static int _search(List<int> b,int depth,int player,int alpha,int beta) {
    final r=result(b);
    if(r==2)return 100000+depth;
    if(r==1)return -100000-depth;
    if(r==3)return 0;
    if(depth==0)return _evaluate(b);
    var best=player==2?-1000000:1000000;
    for(final c in [3,2,4,1,5,0,6]) {
      final i=slot(b,c);if(i<0)continue;
      b[i]=player;
      final score=_search(b,depth-1,3-player,alpha,beta);
      b[i]=0;
      if(player==2){best=max(best,score);alpha=max(alpha,best);}
      else{best=min(best,score);beta=min(beta,best);}
      if(alpha>=beta)break;
    }
    return best;
  }
  static int _evaluate(List<int> b) {
    var score=0;
    for(var r=0;r<6;r++) {if(b[r*7+3]==2)score+=6; if(b[r*7+3]==1)score-=6;}
    const weights=[0,1,12,90,10000];
    for(var r=0;r<6;r++) {for(var c=0;c<7;c++) {for(final d in [[0,1],[1,0],[1,1],[1,-1]]) {
      final er=r+3*d[0],ec=c+3*d[1];if(er<0||er>=6||ec<0||ec>=7)continue;
      var human=0,cpu=0;
      for(var k=0;k<4;k++){final v=b[(r+k*d[0])*7+c+k*d[1]];if(v==1)human++;if(v==2)cpu++;}
      if(human==0)score+=weights[cpu];if(cpu==0)score-=weights[human];
    }}}
    return score;
  }
}
