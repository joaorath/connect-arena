import 'package:flutter_test/flutter_test.dart';
import '../lib/game.dart';
void main(){
 test('gravity and full column',(){final b=Game.empty();expect(Game.slot(b,0),35);for(var i=0;i<6;i++){b[Game.slot(b,0)]=1;}expect(Game.slot(b,0),-1);});
 test('horizontal',(){final b=Game.empty();for(var i=35;i<39;i++){b[i]=1;}expect(Game.result(b),1);});
 test('vertical',(){final b=Game.empty();for(final i in [35,28,21,14]){b[i]=2;}expect(Game.result(b),2);});
 test('diagonal',(){final b=Game.empty();for(final i in [35,29,23,17]){b[i]=1;}expect(Game.result(b),1);});
 test('CPU blocks',(){final b=Game.empty();for(final i in [35,36,37]){b[i]=1;}expect(Game.cpu(b),3);});
}
