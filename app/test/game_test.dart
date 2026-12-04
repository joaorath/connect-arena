import 'package:flutter_test/flutter_test.dart';
import 'package:connect_arena/game.dart';
import 'dart:math';
void main(){
 test('gravity and full column',(){final b=Game.empty();expect(Game.slot(b,0),35);for(var i=0;i<6;i++){b[Game.slot(b,0)]=1;}expect(Game.slot(b,0),-1);});
 test('horizontal',(){final b=Game.empty();for(var i=35;i<39;i++){b[i]=1;}expect(Game.result(b),1);});
 test('vertical',(){final b=Game.empty();for(final i in [35,28,21,14]){b[i]=2;}expect(Game.result(b),2);});
 test('diagonal',(){final b=Game.empty();for(final i in [35,29,23,17]){b[i]=1;}expect(Game.result(b),1);});
 test('CPU blocks',(){final b=Game.empty();for(final i in [35,36,37]){b[i]=1;}expect(Game.cpu(b),3);});
 test('beginner chooses legal column',(){final b=Game.empty();for(var i=0;i<6;i++){b[Game.slot(b,0)]=i%2+1;}for(var i=0;i<20;i++){expect(Game.cpu(b,difficulty:Difficulty.beginner,random:Random(i)),inInclusiveRange(1,6));}});
 test('professional wins immediately',(){final b=Game.empty();for(final i in [35,36,37]){b[i]=2;}expect(Game.cpu(b,difficulty:Difficulty.professional),3);});
 test('professional blocks and preserves board',(){final b=Game.empty();for(final i in [35,36,37]){b[i]=1;}final before=List<int>.from(b);expect(Game.cpu(b,difficulty:Difficulty.professional),3);expect(b,before);});
 test('CPU cannot move after win',(){final b=Game.empty();for(var i=35;i<39;i++){b[i]=1;}for(final level in Difficulty.values){expect(Game.cpu(b,difficulty:level),-1);}});
}
