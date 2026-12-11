import 'dart:math';

import 'package:potato/models/game_player.dart';

import 'secret_word.dart';

class GameRound {
  final List<GamePlayer> players;
  final Set<String> impostorIds;
  final SecretWord secret;
  final int roundMinutes;

  GameRound._({
    required List<GamePlayer> players,
    required Set<String> impostorIds,
    required this.secret,
    required this.roundMinutes,
  }) : players = List.unmodifiable(players),
       impostorIds = Set.unmodifiable(impostorIds);

  factory GameRound.create({
    required List<GamePlayer> players,
    required List<SecretWord> words,
    required int roundMinutes,
    Random? random,
  }) {
    if (players.length < 3) {
      throw ArgumentError('At least three players are required.');
    }

    if (players.any((p) => p.id.trim().isEmpty || p.name.trim().isEmpty) ||
        players.map((p) => p.id).toSet().length != players.length) {
      throw ArgumentError('Players need unique non-empty IDs and names.');
    }

    if (words.isEmpty ||
        words.any((w) => w.id.trim().isEmpty || w.categoryId.trim().isEmpty)) {
      throw ArgumentError('Provide valid secret words.');
    }

    if (roundMinutes <= 0) {
      throw ArgumentError('Round duration must be positive.');
    }

    final rng = random ?? Random();

    final impostor = players[rng.nextInt(players.length)];
    final secret = words[rng.nextInt(words.length)];

    return GameRound._(
      players: players,
      impostorIds: {impostor.id},
      secret: secret,
      roundMinutes: roundMinutes,
    );
  }

  bool isImpostor(GamePlayer player) => impostorIds.contains(player.id);
}
