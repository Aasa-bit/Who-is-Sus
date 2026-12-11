import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:potato/l10n/app_localizations.dart';
import 'package:potato/models/game_player.dart';
import 'package:potato/widgets/game_button.dart';
import 'package:potato/widgets/settings_navigation_tile.dart';
import 'package:potato/widgets/stepper_tile.dart';

import '../data/game_categories.dart';
import '../models/secret_word.dart';
import '../models/word_category.dart';
import '../models/game_round.dart';
import '../utils/game_colors.dart';
import '../widgets/language_btn.dart';

class SetupGameScreen extends StatefulWidget {
  final List<GamePlayer>? initialPlayers;

  const SetupGameScreen({super.key, this.initialPlayers});

  @override
  State<SetupGameScreen> createState() => _SetupGameScreenState();
}

class _SetupGameScreenState extends State<SetupGameScreen> {
  // int impostersCount = 1;
  int roundMinutes = 3;
  // int playersCount = 3;
  late List<GamePlayer> players =
      widget.initialPlayers ??
      [
        const GamePlayer(id: '1', name: 'player 1'),
        const GamePlayer(id: '2', name: 'player 2'),
        const GamePlayer(id: '3', name: 'player 3'),
      ];
  Future<void> openPlayersScreen() async {
    final result = await context.push<List<GamePlayer>>(
      '/players',
      extra: players,
    );

    if (!mounted || result == null) return;

    setState(() {
      players = result;

      // if (impostersCount >= players.length) {
      //   impostersCount = (players.length + 1) ~/ 2 - 1;
      // }
    });
  }

  void openCategoriesDialog() {
    final l10n = AppLocalizations.of(context)!;
    final tempSelected = Set<String>.from(selectedCategoryIds);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: GameColors.background,
              surfaceTintColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(
                  color: GameColors.primary.withOpacity(0.5),
                  width: 2,
                ),
              ),

              title: Text(
                l10n.categories,
                textAlign: TextAlign.center,
                style: GoogleFonts.lalezar(
                  color: GameColors.textPrimary,
                  fontSize: 25,
                ),
              ),

              content: SingleChildScrollView(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 12,
                  children: categories.map((category) {
                    final isSelected = tempSelected.contains(category.id);

                    return FilterChip(
                      label: Text(
                        category.label(l10n),
                        style: GoogleFonts.poppins(
                          color: isSelected
                              ? GameColors.background
                              : GameColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      selected: isSelected,
                      showCheckmark: false,
                      backgroundColor: GameColors.primaryDark,
                      selectedColor: GameColors.primary,
                      side: BorderSide(
                        color: isSelected
                            ? GameColors.primary
                            : GameColors.textPrimary.withOpacity(0.2),
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      onSelected: (selected) {
                        setDialogState(() {
                          if (selected) {
                            tempSelected.add(category.id);
                          } else {
                            tempSelected.remove(category.id);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),

              actionsAlignment: MainAxisAlignment.spaceEvenly,
              actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),

              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(
                    l10n.cancelButton,
                    style: GoogleFonts.poppins(
                      color: GameColors.textPrimary.withOpacity(0.7),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: GameColors.primary,
                    foregroundColor: GameColors.background,
                    disabledBackgroundColor: GameColors.primary.withOpacity(
                      0.3,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 12,
                    ),
                    elevation: 0,
                  ),
                  onPressed: tempSelected.isEmpty
                      ? null
                      : () {
                          setState(() {
                            selectedCategoryIds = Set<String>.from(
                              tempSelected,
                            );
                          });
                          Navigator.pop(dialogContext);
                        },
                  child: Text(
                    l10n.confirm,
                    style: GoogleFonts.lalezar(fontSize: 18),
                  ),
                ),
                // GameButton(label:  l10n.confirm, onPressed: (){})
              ],
            );
          },
        );
      },
    );
  }

  late final List<WordCategory> categories = getGameCategories();

  late Set<String> selectedCategoryIds = categories
      .map((category) => category.id)
      .toSet();

  // void changeImpostersCount(int change) {
  //   final nextValue = impostersCount + change;

  //   if (nextValue < 1 || nextValue >= (players.length + 1) ~/ 2) {
  //     return;
  //   }

  //   setState(() {
  //     impostersCount = nextValue;
  //   });
  // }

  void changeRoundMinutes(int change) {
    final nextValue = roundMinutes + change;

    if (nextValue < 3 || nextValue > 10) return;

    setState(() {
      roundMinutes = nextValue;
    });
  }

  List<SecretWord> getSelectedWords() {
    return categories
        .where((category) => selectedCategoryIds.contains(category.id))
        .expand((category) => category.words)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: GameColors.background,
      appBar: AppBar(
        toolbarHeight: 70,
        // title: Text(
        //   l10n.setUpYourGame,
        //   style: GoogleFonts.lalezar(
        //     fontSize: 24,
        //     fontWeight: FontWeight.w500,
        //     color: GameColors.textPrimary,
        //     letterSpacing: 1.5,
        //   ),
        // ),
        // centerTitle: true,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: LanguageButton(),
        ),

        actionsPadding: const EdgeInsets.symmetric(horizontal: 16.0),

        actions: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: GameColors.textPrimary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: IconButton(
                color: GameColors.textPrimary,
                alignment: Alignment.center,
                icon: Icon(
                  Icons.question_mark_rounded,
                  size: 16,
                  color: Colors.white,
                ),
                onPressed: () => context.push('/how-to-play'),
              ),
            ),
          ),

          // IconButton(
          //   onPressed: () {
          //     context.pop();
          //   },
          //   iconSize: 24,
          //   style: ButtonStyle(
          //     backgroundColor: WidgetStateProperty.all(GameColors.textPrimary),
          //     shape: WidgetStateProperty.all(
          //       RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
          //     ),
          //   ),
          //   icon: const Icon(
          //     Icons.question_mark_rounded,
          //     color: GameColors.white,
          //   ),
          // ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),

            // Setup Cards
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Text(
                            l10n.setUpYourGame,
                            style: GoogleFonts.lalezar(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: GameColors.textPrimary,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 16),

                          SettingsNavigationTile(
                            title: '${l10n.players} (${players.length})',
                            icon: Icons.group_rounded,
                            onTap: openPlayersScreen,
                          ),
                          const SizedBox(height: 16),

                          // StepperTile(
                          //   title: l10n.impostors,
                          //   icon: Icons.person_search_rounded,
                          //   value: impostersCount,
                          //   onMinus: () => changeImpostersCount(-1),
                          //   onPlus: () => changeImpostersCount(1),
                          // ),
                          // const SizedBox(height: 16),
                          SettingsNavigationTile(
                            title: l10n.categories,
                            icon: Icons.category,
                            onTap: openCategoriesDialog,
                          ),
                          const SizedBox(height: 16),
                          StepperTile(
                            title: l10n.roundTime,
                            icon: Icons.timer_outlined,
                            value: roundMinutes,
                            onMinus: () => changeRoundMinutes(-1),
                            onPlus: () => changeRoundMinutes(1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // const SizedBox(height: 16),
                // // Spacer(),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //   child:
                // ),
                // const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 120,
        color: GameColors.background,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 12.0,
            ),
            child: GameButton(
              label: l10n.startGame,
              enabled: true,
              onPressed: () {
                if (selectedCategoryIds.isEmpty || players.length < 3) return;

                final selectedWords = getSelectedWords();

                if (selectedWords.isEmpty) return;

                final round = GameRound.create(
                  players: players,
                  words: selectedWords,
                  roundMinutes: roundMinutes,
                );

                context.push('/get-roles', extra: round);
              },
            ),
          ),
        ),
      ),
    );
  }
}
