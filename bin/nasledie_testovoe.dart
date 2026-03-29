import 'package:nasledie_testovoe/islands.dart' as islands;

void main(List<String> arguments) {
  final island = [
    ["1","1","1","1","0"],
    ["1","1","0","1","0"],
    ["1","1","0","0","0"],
    ["0","0","0","0","0"]
  ];
  final numIslands = islands.Islands.numIslands(island);
  final maxIslandSize = islands.Islands.maxIslandSize(island);
  print("Number of islands: $numIslands");
  print("Max island size: $maxIslandSize");
}
