String getImageString(String color, String type) {
  final Map<String, String> imageMap = {
    'red|note': 'assets/images/rednote.png',
    'blue|note': 'assets/images/bluenote.png',
    'brown|note': 'assets/images/brownnote.png',
    'red|notebook': 'assets/images/redbook.png',
    'blue|notebook': 'assets/images/bluebook.png',
    'brown|notebook': 'assets/images/brownbook.png',
  };

  final key = '${color.toLowerCase()}|${type.toLowerCase()}';

  return imageMap[key] ?? 'assets/images/redbook.png';
}