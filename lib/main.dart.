import 'package:flutter/material.dart';

void main() => runApp(const TagsApp());

const ink = Color(0xFF111827);
const violet = Color(0xFF7657E8);

class TagsApp extends StatelessWidget {
  const TagsApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'TAGS',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF7F7FB),
          colorScheme: ColorScheme.fromSeed(seedColor: violet),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFF7F7FB),
            foregroundColor: ink,
            elevation: 0,
            centerTitle: false,
          ),
        ),
        home: const WorldsPage(),
      );
}

class World {
  const World(this.name, this.subtitle, this.emoji, this.color, this.members);
  final String name, subtitle, emoji;
  final Color color;
  final List<String> members;
}

const worlds = <World>[
  World('Harry Potter', 'O mundo bruxo', '⚡', Color(0xFF47336F), ['Harry Potter', 'Hermione Granger', 'Draco Malfoy', 'Luna Lovegood']),
  World('The 100', 'A vida depois da Terra', '🌌', Color(0xFF315B58), ['Clarke Griffin', 'Octavia Blake', 'Raven Reyes', 'Lexa']),
];

class Post {
  Post(this.author, this.handle, this.text, this.time, this.likes, {this.replies = 0});
  final String author, handle, text, time;
  int likes;
  final int replies;
  bool liked = false;
}

final Map<String, List<Post>> demoPosts = {
  'Harry Potter': [
    Post('Hermione Granger', '@brightestwitch', 'Alguém poderia explicar por que metade das pessoas nesta escola acha que estudar é opcional?', '12 min', 128, replies: 18),
    Post('Draco Malfoy', '@dracomalfoy', 'Não é arrogância se você realmente é melhor preparado.', '28 min', 76, replies: 31),
    Post('Luna Lovegood', '@loonylovegood', 'Vi algo brilhando perto da floresta. Acho que não era uma estrela. ✨', '1 h', 204, replies: 12),
  ],
  'The 100': [
    Post('Raven Reyes', '@raven', 'Consertei uma coisa que ninguém pediu para eu consertar. De nada.', '4 min', 93, replies: 14),
    Post('Octavia Blake', '@blodreina', 'Algumas pessoas só entendem quando você para de explicar.', '19 min', 156, replies: 27),
    Post('Clarke Griffin', '@wanheda', 'Liderar significa tomar decisões que ninguém mais quer tomar.', '43 min', 211, replies: 39),
  ],
};

class WorldsPage extends StatelessWidget {
  const WorldsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('tags', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 28, letterSpacing: -1.5)), actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded))]),
        body: ListView(padding: const EdgeInsets.fromLTRB(18, 8, 18, 24), children: [
          const Text('Seus mundos', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: ink)),
          const SizedBox(height: 6),
          const Text('Escolha um universo para entrar na comunidade.', style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 22),
          ...worlds.map((world) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FeedPage(world: world))),
                  child: Ink(
                    decoration: BoxDecoration(color: world.color, borderRadius: BorderRadius.circular(22)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(children: [
                        Container(width: 58, height: 58, alignment: Alignment.center, decoration: BoxDecoration(color: Colors.white.withValues(alpha: .15), borderRadius: BorderRadius.circular(18)), child: Text(world.emoji, style: const TextStyle(fontSize: 30))),
                        const SizedBox(width: 15),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(world.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 19)), const SizedBox(height: 3), Text(world.subtitle, style: TextStyle(color: Colors.white.withValues(alpha: .78))), const SizedBox(height: 8), Text('${world.members.length} personagens na demonstração', style: TextStyle(color: Colors.white.withValues(alpha: .7), fontSize: 11))]),),
                        const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 18),
                      ]),
                    ),
                  ),
                ),
              )),
          const SizedBox(height: 8),
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFEAEAF0))), child: const Row(children: [Icon(Icons.lock_outline_rounded, color: violet), SizedBox(width: 10), Expanded(child: Text('Os universos são independentes. Publicações e conversas não atravessam mundos.', style: TextStyle(fontSize: 13, color: Colors.black54))) ])),
        ]),
        bottomNavigationBar: const _BottomBar(selected: 0),
      );
}

class FeedPage extends StatefulWidget {
  const FeedPage({super.key, required this.world});
  final World world;
  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  late final List<Post> posts = demoPosts[widget.world.name]!;

  void compose() async {
    final controller = TextEditingController();
    final text = await showDialog<String>(context: context, builder: (context) => AlertDialog(
      title: const Text('Nova publicação'),
      content: TextField(controller: controller, maxLines: 4, autofocus: true, decoration: const InputDecoration(hintText: 'O que está acontecendo?', border: OutlineInputBorder())),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')), FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: const Text('Publicar'))],
    ));
    if (text != null && text.isNotEmpty && mounted) setState(() => posts.insert(0, Post('Você', '@voce', text, 'agora', 0)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.world.name, style: const TextStyle(fontWeight: FontWeight.w800)), const Text('Feed do universo', style: TextStyle(fontSize: 11, color: Colors.black45))]), actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))]),
        body: ListView(children: [
          Container(color: widget.world.color, padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13), child: const Row(children: [Icon(Icons.public, color: Colors.white70, size: 17), SizedBox(width: 8), Text('Comunidade independente', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600))])),
          ...posts.map((post) => _PostCard(post: post, onChanged: () => setState(() {}))),
        ]),
        floatingActionButton: FloatingActionButton(backgroundColor: violet, foregroundColor: Colors.white, onPressed: compose, child: const Icon(Icons.add)),
        bottomNavigationBar: const _BottomBar(selected: 0),
      );
}

class _PostCard extends StatelessWidget {
  const _PostCard({required this.post, required this.onChanged});
  final Post post;
  final VoidCallback onChanged;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(17, 17, 17, 12),
        decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: Color(0xFFECECF1)))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [CircleAvatar(backgroundColor: const Color(0xFFECE8FC), child: Text(post.author.characters.first, style: const TextStyle(color: violet, fontWeight: FontWeight.bold))), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(post.author, style: const TextStyle(fontWeight: FontWeight.w800)), Text('${post.handle} · ${post.time}', style: const TextStyle(color: Colors.black45, fontSize: 12))])), const Icon(Icons.more_horiz, color: Colors.black38)]),
          const SizedBox(height: 12),
          Text(post.text, style: const TextStyle(fontSize: 15, height: 1.4, color: ink)),
          const SizedBox(height: 13),
          Row(children: [ _Action(icon: Icons.chat_bubble_outline, label: '${post.replies}', onTap: () {}), const SizedBox(width: 30), _Action(icon: Icons.repeat_rounded, label: 'Repostar', onTap: () {}), const SizedBox(width: 30), _Action(icon: post.liked ? Icons.favorite : Icons.favorite_border, color: post.liked ? Colors.pink : Colors.black45, label: '${post.likes}', onTap: () { post.liked = !post.liked; post.likes += post.liked ? 1 : -1; onChanged(); }), const Spacer(), const Icon(Icons.share_outlined, size: 19, color: Colors.black38)]),
        ]),
      );
}

class _Action extends StatelessWidget {
  const _Action({required this.icon, required this.label, required this.onTap, this.color = Colors.black45});
  final IconData icon; final String label; final VoidCallback onTap; final Color color;
  @override
  Widget build(BuildContext context) => InkWell(onTap: onTap, child: Row(children: [Icon(icon, size: 18, color: color), const SizedBox(width: 5), Text(label, style: TextStyle(fontSize: 11, color: color))]));
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.selected});
  final int selected;
  @override
  Widget build(BuildContext context) => NavigationBar(height: 64, selectedIndex: selected, destinations: const [NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Início'), NavigationDestination(icon: Icon(Icons.search), label: 'Explorar'), NavigationDestination(icon: Icon(Icons.public_outlined), label: 'Mundos'), NavigationDestination(icon: Icon(Icons.mail_outline), label: 'Mensagens'), NavigationDestination(icon: Icon(Icons.person_outline), label: 'Perfil')]);
}
