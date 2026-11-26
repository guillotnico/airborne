enum AppRoute {
  home(path: '/', name: 'home');

  const AppRoute({required this.path, required this.name});

  final String path;
  final String name;
}
