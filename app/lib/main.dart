import 'dart:convert';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:image_picker/image_picker.dart';
import 'game.dart';

final db=FirebaseFirestore.instance;
String get uid=>FirebaseAuth.instance.currentUser!.uid;
DocumentReference<Map<String,dynamic>> profile(String id)=>db.collection('players').doc(id);
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options:kIsWeb?FirebaseOptions(apiKey:const String.fromEnvironment('WEB_API_KEY'),appId:const String.fromEnvironment('WEB_APP_ID'),messagingSenderId:const String.fromEnvironment('WEB_SENDER_ID'),projectId:const String.fromEnvironment('WEB_PROJECT_ID'),authDomain:const String.fromEnvironment('WEB_AUTH_DOMAIN')):null);
    if(!kIsWeb){FlutterError.onError=FirebaseCrashlytics.instance.recordFlutterFatalError; PlatformDispatcher.instance.onError=(e,s){FirebaseCrashlytics.instance.recordError(e,s,fatal:true);return true;};}
    if(FirebaseAuth.instance.currentUser==null) await FirebaseAuth.instance.signInAnonymously();
    final p=await profile(uid).get();
    if(!p.exists) await profile(uid).set({'name':'Jogador ${uid.substring(0,5)}','city':'','state':'','photo':'','wins':0});
    runApp(const Arena());
  } catch(e){runApp(MaterialApp(home:Scaffold(body:Center(child:SelectableText('Falha ao iniciar Firebase: $e')))));}
}
class Arena extends StatelessWidget {
  const Arena({super.key});
  @override Widget build(BuildContext context)=>MaterialApp(debugShowCheckedModeBanner:false,title:'Connect Arena',theme:ThemeData.dark(useMaterial3:true).copyWith(scaffoldBackgroundColor:const Color(0xff101827),colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff38bdf8),brightness:Brightness.dark)),home:const Home());
}
void message(BuildContext c,Object e){if(c.mounted) ScaffoldMessenger.of(c).showSnackBar(SnackBar(content:Text('$e')));}
class Home extends StatefulWidget {const Home({super.key}); @override State<Home> createState()=>_HomeState();}
class _HomeState extends State<Home>{
  bool busy=false;
  Future<void> room(bool create) async {
    int starter = 1;
    if (create) {
      final selected = await chooseStarter(context, online: true);
      if (!mounted || selected == null) return;
      starter = selected;
    }
    String? code;
    if(!create){final ctl=TextEditingController();code=await showDialog<String>(context:context,builder:(c)=>AlertDialog(title:const Text('Código da sala'),content:TextField(controller:ctl,textCapitalization:TextCapitalization.characters,maxLength:6),actions:[TextButton(onPressed:()=>Navigator.pop(c,ctl.text.trim().toUpperCase()),child:const Text('Entrar'))]));ctl.dispose();if(code==null||!RegExp(r'^[A-Z0-9]{6}$').hasMatch(code))return;}
    setState(()=>busy=true);
    try{
      if(create){const chars='ABCDEFGHJKLMNPQRSTUVWXYZ23456789';final rng=Random.secure();code=List.generate(6,(_)=>chars[rng.nextInt(chars.length)]).join();}
      final ref=db.collection('rooms').doc(code!);
      await db.runTransaction((tx) async {final snap=await tx.get(ref);if(create){if(snap.exists)throw Exception('Código ocupado. Tente novamente.');tx.set(ref,{'p1':uid,'p2':'','board':Game.empty(),'turn':starter,'starter':starter,'round':1,'ready1':false,'ready2':false,'result':0,'moves':0});}else{if(!snap.exists)throw Exception('Sala não encontrada');final d=snap.data()!;if(d['p1']==uid||d['p2']==uid)return;if(d['p2']!=''||d['result']!=0)throw Exception('Sala indisponível');tx.update(ref,{'p2':uid});}});
      if(mounted)await Navigator.push(context,MaterialPageRoute(builder:(_)=>Online(ref:ref)));
    }catch(e){if(mounted)message(context,e);}finally{if(mounted)setState(()=>busy=false);}
  }
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('CONNECT ARENA')),body:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:480),child:ListView(padding:const EdgeInsets.all(24),shrinkWrap:true,children:[const Icon(Icons.grid_on_rounded,size:90,color:Colors.lightBlueAccent),const Text('QUATRO EM LINHA',textAlign:TextAlign.center,style:TextStyle(fontSize:28,fontWeight:FontWeight.w900)),const Text('Conecte quatro peças antes do adversário.',textAlign:TextAlign.center),const SizedBox(height:32),FilledButton.icon(onPressed:busy?null:()=>room(true),icon:const Icon(Icons.add),label:const Text('Criar sala online')),OutlinedButton.icon(onPressed:busy?null:()=>room(false),icon:const Icon(Icons.login),label:const Text('Entrar com código')),OutlinedButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const LocalGame())),icon:const Icon(Icons.smart_toy),label:const Text('Jogar contra CPU')),OutlinedButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const Ranking())),icon:const Icon(Icons.emoji_events),label:const Text('Ranking')),OutlinedButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const ProfilePage())),icon:const Icon(Icons.person),label:const Text('Meu perfil')),if(!kIsWeb&&kDebugMode)TextButton(onPressed:()async{await FirebaseCrashlytics.instance.recordError(StateError('Teste controlado Connect Arena'),StackTrace.current,reason:'Demonstração acadêmica',fatal:false);if(context.mounted)message(context,'Erro não fatal registrado. Confira o console Firebase.');},child:const Text('Registrar erro de teste (desenvolvimento)'))]))));
}
class Board extends StatelessWidget {
  final List<int> board;final void Function(int)? play;const Board({super.key,required this.board,this.play});
  @override Widget build(BuildContext context)=>AspectRatio(aspectRatio:7/6,child:Container(padding:const EdgeInsets.all(6),decoration:BoxDecoration(color:const Color(0xff1e40af),borderRadius:BorderRadius.circular(18)),child:GridView.builder(physics:const NeverScrollableScrollPhysics(),gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:7),itemCount:42,itemBuilder:(_,i)=>Semantics(button:true,label:'Coluna ${i%7+1}, linha ${i~/7+1}',child:InkWell(onTap:play==null?null:()=>play!(i%7),child:Padding(padding:const EdgeInsets.all(4),child:AnimatedContainer(duration:const Duration(milliseconds:180),decoration:BoxDecoration(shape:BoxShape.circle,color:board[i]==1?const Color(0xfff43f5e):board[i]==2?const Color(0xfffacc15):const Color(0xff14254a),border:Border.all(color:Colors.white12,width:2)))))))));
}
Widget gameView(List<int> b,String status,void Function(int)? play,{Widget? extra})=>Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:520),child:ListView(shrinkWrap:true,padding:const EdgeInsets.all(18),children:[Text(status,textAlign:TextAlign.center,style:const TextStyle(fontSize:23,fontWeight:FontWeight.bold)),const SizedBox(height:20),const Text('🔴 Vermelho     🟡 Amarelo',textAlign:TextAlign.center),const SizedBox(height:12),Board(board:b,play:play),const SizedBox(height:16),if(extra!=null)extra])));
Future<int?> chooseStarter(BuildContext context, {bool online = false}) => showDialog<int>(
  context: context,
  builder: (c) => SimpleDialog(title: const Text('Quem começa?'), children: [
    SimpleDialogOption(onPressed: () => Navigator.pop(c, 1), child: const Text('Eu começo')),
    SimpleDialogOption(onPressed: () => Navigator.pop(c, 2), child: Text(online ? 'Adversário começa' : 'CPU começa')),
    SimpleDialogOption(onPressed: () => Navigator.pop(c, Random().nextInt(2)+1), child: const Text('Aleatório')),
  ]),
);
class LocalGame extends StatefulWidget {
  const LocalGame({super.key});
  @override State<LocalGame> createState() => _LocalGameState();
}
class _LocalGameState extends State<LocalGame> {
  List<int> b = Game.empty();
  bool thinking = false, started = false, configuring = false;
  int generation = 0;
  Difficulty difficulty = Difficulty.intermediate;
  @override void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) newGame(); });
  }
  Future<void> newGame() async {
    if (configuring) return;
    setState(() => configuring = true);
    final level = await showDialog<Difficulty>(context: context, builder: (c) => SimpleDialog(
      title: const Text('Nível de dificuldade'), children: [
        for (final d in Difficulty.values) SimpleDialogOption(onPressed: () => Navigator.pop(c, d), child: ListTile(title: Text(d.label), subtitle: Text(d.description))),
      ],
    ));
    if (!mounted) return;
    final first = level == null ? null : await chooseStarter(context);
    if (!mounted) return;
    setState(() {
      configuring = false;
      if (level != null && first != null) {
        generation++; b = Game.empty(); difficulty = level; started = true; thinking = first == 2;
      }
    });
    if (level != null && first == 2) await cpuMove();
  }
  Future<void> cpuMove() async {
    final g = generation;
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted || generation != g) return;
    final snapshot = List<int>.from(b);
    final level = difficulty;
    final column = await compute(cpuJob, (snapshot, level));
    if (!mounted || generation != g) return;
    setState(() { final i = Game.slot(b, column); if (i >= 0 && Game.result(b) == 0) b[i] = 2; thinking = false; });
  }
  Future<void> play(int c) async {
    if (!started || thinking || configuring || Game.result(b) != 0) return;
    final i = Game.slot(b,c); if (i < 0) return;
    setState(() { b[i] = 1; thinking = Game.result(b) == 0; });
    if (thinking) await cpuMove();
  }
  @override Widget build(BuildContext context) {
    final r = Game.result(b);
    return Scaffold(appBar: AppBar(title: Text('CPU • ${difficulty.label}')), body: gameView(b,
      !started ? 'Configure a partida' : r == 1 ? 'Você venceu!' : r == 2 ? 'CPU venceu!' : r == 3 ? 'Empate!' : thinking ? 'CPU pensando…' : 'Sua vez',
      !started || thinking || configuring || r != 0 ? null : play,
      extra: FilledButton.icon(onPressed: configuring ? null : newGame, icon: const Icon(Icons.refresh), label: const Text('Nova partida'))));
  }
}
class Online extends StatefulWidget{final DocumentReference<Map<String,dynamic>> ref;const Online({super.key,required this.ref});@override State<Online> createState()=>_OnlineState();}
class _OnlineState extends State<Online>{bool busy=false;
  Future<void> play(int c, int round)async{if(busy)return;setState(()=>busy=true);try{await db.runTransaction((tx)async{final d=(await tx.get(widget.ref)).data()!;final p=d['p1']==uid?1:d['p2']==uid?2:0;if((d['round']??1)!=round||p==0||d['p2']==''||d['result']!=0||d['turn']!=p)return;final b=List<int>.from(d['board']);final i=Game.slot(b,c);if(i<0)return;b[i]=p;final r=Game.result(b);DocumentSnapshot<Map<String,dynamic>>? winner;if(r==p)winner=await tx.get(profile(uid));tx.update(widget.ref,{'board':b,'turn':3-p,'result':r,'moves':(d['moves'] as int)+1});if(winner!=null){tx.update(profile(uid),{'wins':(winner.data()!['wins'] as int)+1,'lastWinRoom':widget.ref.id});}});}catch(e){if(mounted)message(context,e);}finally{if(mounted)setState(()=>busy=false);}}
  Future<void> rematch(int round) async {
    if (busy) return;
    setState(() => busy = true);
    try {
      await db.runTransaction((tx) async {
        final d = (await tx.get(widget.ref)).data()!;
        final p = d['p1'] == uid ? 1 : d['p2'] == uid ? 2 : 0;
        if (p == 0 || d['result'] == 0 || d['p2'] == '' || d['round'] != round) return;
        final mine = p == 1 ? 'ready1' : 'ready2';
        final other = p == 1 ? 'ready2' : 'ready1';
        if (d[mine] == true) return;
        if (d[other] == true) {
          final next = 3 - (d['starter'] as int);
          tx.update(widget.ref, {'board':Game.empty(), 'turn':next, 'starter':next, 'result':0, 'moves':0, 'round':round+1, 'ready1':false, 'ready2':false});
        } else { tx.update(widget.ref, {mine:true}); }
      });
    } catch(e) { if(mounted) message(context,e); }
    finally { if(mounted) setState(() => busy=false); }
  }
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text('Sala ${widget.ref.id}')),body:StreamBuilder<DocumentSnapshot<Map<String,dynamic>>>(stream:widget.ref.snapshots(),builder:(context,s){if(s.hasError)return Center(child:Text('${s.error}'));if(!s.hasData)return const Center(child:CircularProgressIndicator());final d=s.data!.data();if(d==null)return const Center(child:Text('Sala não existe'));final p=d['p1']==uid?1:d['p2']==uid?2:0;final r=d['result'];final waiting=d['p2']=='';final can=!waiting&&r==0&&d['turn']==p&&!busy;return gameView(List<int>.from(d['board']),waiting?'Aguardando adversário':r==3?'Empate':r!=0?(r==p?'Você venceu!':'Adversário venceu'):can?'Sua vez':'Vez do adversário',can?(c)=>play(c,(d['round']??1) as int):null,extra:Column(children:[Text('Partida ${d['round']??1}'),SelectableText('Código: ${widget.ref.id}',style:const TextStyle(fontSize:22)),Text('Você joga com ${p==1?'vermelho':'amarelo'}'),if(r!=0 && d['round'] != null && p != 0) FilledButton(onPressed:busy || d[p==1?'ready1':'ready2']==true ? null : ()=>rematch(d['round'] as int),child:Text(d[p==1?'ready1':'ready2']==true?'Aguardando revanche…':d[p==1?'ready2':'ready1']==true?'Aceitar revanche':'Jogar novamente')),if(r!=0)TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Voltar ao menu'))]));}));}
class ProfilePage extends StatefulWidget{const ProfilePage({super.key});@override State<ProfilePage> createState()=>_ProfilePageState();}
class _ProfilePageState extends State<ProfilePage>{final name=TextEditingController(),city=TextEditingController(),state=TextEditingController();String photo='';bool ready=false,consent=false;@override void initState(){super.initState();load();}Future<void>load()async{try{final d=(await profile(uid).get()).data()!;if(!mounted)return;setState((){name.text=d['name'];city.text=d['city'];state.text=d['state'];photo=d['photo'];ready=true;});}catch(e){if(mounted)message(context,e);}}@override void dispose(){name.dispose();city.dispose();state.dispose();super.dispose();}
Future<void>pick()async{try{final f=await ImagePicker().pickImage(source:ImageSource.gallery,maxWidth:160,maxHeight:160,imageQuality:65);if(f==null)return;final b=await f.readAsBytes();if(b.length>80000)throw Exception('Imagem muito grande; escolha outra.');if(mounted)setState(()=>photo=base64Encode(b));}catch(e){if(mounted)message(context,e);}}
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Perfil')),body:!ready?const Center(child:CircularProgressIndicator()):ListView(padding:const EdgeInsets.all(24),children:[avatar(photo,44),TextField(controller:name,maxLength:30,decoration:const InputDecoration(labelText:'Apelido')),TextField(controller:city,maxLength:40,decoration:const InputDecoration(labelText:'Cidade (opcional)')),TextField(controller:state,maxLength:2,decoration:const InputDecoration(labelText:'UF (opcional)')),CheckboxListTile(value:consent,onChanged:(v)=>setState(()=>consent=v??false),title:const Text('Autorizo exibir foto e região no ranking público.')),OutlinedButton(onPressed:consent?pick:null,child:const Text('Selecionar foto')),TextButton(onPressed:()=>setState(()=>photo=''),child:const Text('Remover foto')),FilledButton(onPressed:()async{if(name.text.trim().isEmpty)return;try{await profile(uid).update({'name':name.text.trim(),'city':consent?city.text.trim():'','state':consent?state.text.trim().toUpperCase():'','photo':consent?photo:''});if(context.mounted)Navigator.pop(context);}catch(e){if(context.mounted)message(context,e);}},child:const Text('Salvar perfil'))]));}
Widget avatar(String p,double radius){try{return CircleAvatar(radius:radius,backgroundImage:p.isEmpty?null:MemoryImage(base64Decode(p)),child:p.isEmpty?const Icon(Icons.person):null);}catch(_){return CircleAvatar(radius:radius,child:const Icon(Icons.person));}}
class Ranking extends StatefulWidget{const Ranking({super.key});@override State<Ranking> createState()=>_RankingState();}
class _RankingState extends State<Ranking>{String filter='Geral';final region=TextEditingController();@override void dispose(){region.dispose();super.dispose();}@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Ranking online')),body:Column(children:[DropdownButton<String>(value:filter,items:['Geral','Cidade','Estado'].map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(),onChanged:(v)=>setState(()=>filter=v!)),if(filter!='Geral')Padding(padding:const EdgeInsets.all(12),child:TextField(controller:region,onChanged:(_)=>setState((){}),decoration:InputDecoration(labelText:filter))),Expanded(child:StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(stream:db.collection('players').orderBy('wins',descending:true).snapshots(),builder:(_,s){if(s.hasError)return Center(child:Text('${s.error}'));if(!s.hasData)return const Center(child:CircularProgressIndicator());final list=s.data!.docs.where((d)=>filter=='Geral'||(d[filter=='Cidade'?'city':'state'] as String).toLowerCase()==region.text.trim().toLowerCase()).toList();if(list.isEmpty)return const Center(child:Text('Nenhum jogador nesta região'));return ListView.builder(itemCount:list.length,itemBuilder:(_,i){final d=list[i].data();return ListTile(leading:avatar(d['photo'],20),title:Text('${i+1}º • ${d['name']}'),subtitle:Text('${d['city']} ${d['state']}'),trailing:Text('${d['wins']} vitórias'));});}))]));}
