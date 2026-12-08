import 'package:flutter/material.dart';

void main() => runApp(const NexusApp());

const nexusGreen = Color(0xFF21C77A);

class NexusApp extends StatelessWidget {
  const NexusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NEXUS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: nexusGreen,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF101713),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final pages = const [ChatsPage(), CommunitiesPage(), CallsPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NEXUS', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
        ],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Чаты'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'Сообщества'),
          NavigationDestination(icon: Icon(Icons.call_outlined), label: 'Звонки'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Профиль'),
        ],
      ),
    );
  }
}

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('Сообщения', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      const ChatTile(name: 'NEXUS', message: 'Добро пожаловать! Здесь появятся твои чаты.', icon: Icons.bolt),
      const ChatTile(name: 'Пример чата', message: 'Это демонстрационный экран.', icon: Icons.person),
    ],
  );
}

class ChatTile extends StatelessWidget {
  final String name, message;
  final IconData icon;
  const ChatTile({super.key, required this.name, required this.message, required this.icon});
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(vertical: 5),
    leading: CircleAvatar(backgroundColor: nexusGreen.withOpacity(.18), child: Icon(icon, color: nexusGreen)),
    title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(message),
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatPage(name: name))),
  );
}

class ChatPage extends StatelessWidget {
  final String name;
  const ChatPage({super.key, required this.name});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(name)),
    body: const Center(child: Text('Экран переписки. Подключение сообщений добавим следующим этапом.')),
  );
}

class CommunitiesPage extends StatelessWidget {
  const CommunitiesPage({super.key});
  void create(BuildContext context, String type) {
    showDialog(context: context, builder: (ctx) {
      final controller = TextEditingController();
      return AlertDialog(
        title: Text('Создать $type'),
        content: TextField(controller: controller, decoration: const InputDecoration(labelText: 'Название')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Отмена')),
          FilledButton(onPressed: () {
            Navigator.pop(ctx);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Макет создания $type: ${controller.text.isEmpty ? "без названия" : controller.text}. Реальное сохранение добавим позже.')),
            );
          }, child: const Text('Создать')),
        ],
      );
    });
  }
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('Сообщества', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      FilledButton.icon(onPressed: () => create(context, 'группу'), icon: const Icon(Icons.group_add), label: const Text('Создать группу')),
      const SizedBox(height: 10),
      OutlinedButton.icon(onPressed: () => create(context, 'канал'), icon: const Icon(Icons.campaign_outlined), label: const Text('Создать канал')),
      const SizedBox(height: 20),
      const Text('Здесь будут отображаться твои группы и каналы.'),
    ]),
  );
}

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Звонки', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    const Text('Голосовые и видеозвонки, приглашение участников и история звонков будут добавлены после подключения серверной части.'),
    const SizedBox(height: 20),
    FilledButton.icon(onPressed: () => showDialog(context: context, builder: (_) => const AlertDialog(
      title: Text('Звонки NEXUS'),
      content: Text('Это пока макет. Реальные звонки появятся после настройки сервера и тестирования.'),
    )), icon: const Icon(Icons.call), label: const Text('Тестовый экран звонков')),
  ]);
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Center(child: CircleAvatar(radius: 42, backgroundColor: Color(0xFF204B37), child: Icon(Icons.person, size: 42, color: nexusGreen))),
    const SizedBox(height: 12),
    const Center(child: Text('Мой профиль', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
    const Center(child: Text('@username · В сети', style: TextStyle(color: nexusGreen))),
    const SizedBox(height: 24),
    const ListTile(leading: Icon(Icons.photo_camera_outlined), title: Text('Фото профиля'), subtitle: Text('Загрузка фото и готовые аватары — следующий этап')),
    const ListTile(leading: Icon(Icons.visibility_outlined), title: Text('Приватность'), subtitle: Text('Статус, аватар и сообщения доступны всем')),
    const ListTile(leading: Icon(Icons.done_all), title: Text('Прочтение сообщений'), subtitle: Text('Подтверждения включены для всех')),
    const ListTile(leading: Icon(Icons.palette_outlined), title: Text('Оформление'), subtitle: Text('Тёмная тема и зелёные акценты')),
  ]);
}
