void main() {
  final boldPattern = RegExp(r'(\*\*.*?\*\*)');
  final full = RegExp(r'(__\*\*.*?\*\*__)|(\*\*.*?\*\*)|(~~.*?~~)|(\[.*?\]\(.*?\))');

  void show(String label, String text, RegExp re) {
    print('--- $label: ${jsonish(text)}');
    for (final m in re.allMatches(text)) {
      print('   match ${m.start}..${m.end} = ${jsonish(m.group(0)!)}');
    }
  }

  const cases = [
    'Before **split emphasis** after',
    '**split emphasis**',
    'A **bold** and **more bold**',
    'Nested **a **b** c** d',
    'Unbalanced **start only',
    'Trailing **end**',
    'Three **a** b **c** d **e**',
    'Marker at end **bold**then',
  ];
  for (final c in cases) {
    show('BOLD', c, boldPattern);
    show('FULL', c, full);
  }
}

String jsonish(String s) => '"$s"';
