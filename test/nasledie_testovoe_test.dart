import 'package:nasledie_testovoe/islands.dart';
import 'package:test/test.dart';

void main() {
  group('Islands.numIslands', () {
    test('single island', () {
      final grid = [
        ["1","1","1","1","0"],
        ["1","1","0","1","0"],
        ["1","1","0","0","0"],
        ["0","0","0","0","0"]
      ];

      expect(Islands.numIslands(grid), 1);
    });

    test('multiple islands', () {
      final grid = [
        ["1","1","0","0","0"],
        ["1","1","0","0","0"],
        ["0","0","1","0","0"],
        ["0","0","0","1","1"]
      ];

      expect(Islands.numIslands(grid), 3);
    });

    test('edge cases', () {
      expect(Islands.numIslands([]), 0);
      expect(Islands.numIslands([[]]), 0);
      expect(Islands.numIslands([["0"]]), 0);
      expect(Islands.numIslands([["1"]]), 1);
    });
  });

  group('Islands.maxIslandSize', () {
    test('single island — размер всей компоненты', () {
      final grid = [
        ["1", "1", "1", "1", "0"],
        ["1", "1", "0", "1", "0"],
        ["1", "1", "0", "0", "0"],
        ["0", "0", "0", "0", "0"]
      ];

      expect(Islands.maxIslandSize(grid), 9);
    });

    test('несколько островов — максимум по площади', () {
      final grid = [
        ["1", "1", "0", "0", "0"],
        ["1", "1", "0", "0", "0"],
        ["0", "0", "1", "0", "0"],
        ["0", "0", "0", "1", "1"]
      ];

      expect(Islands.maxIslandSize(grid), 4);
    });

    test('граничные случаи', () {
      expect(Islands.maxIslandSize([]), 0);
      expect(Islands.maxIslandSize([[]]), 0);
      expect(Islands.maxIslandSize([["0"]]), 0);
      expect(Islands.maxIslandSize([["1"]]), 1);
    });

    test('входная сетка не меняется между numIslands и maxIslandSize', () {
      final grid = [
        ["1", "1", "0"],
        ["0", "0", "0"],
      ];
      expect(Islands.numIslands(grid), 1);
      expect(Islands.maxIslandSize(grid), 2);
      expect(grid[0][0], "1");
      expect(grid[0][1], "1");
    });
  });
}