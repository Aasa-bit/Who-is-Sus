// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Guess the Imposter';

  @override
  String get startGame => 'START GAME';

  @override
  String get youAreThe => 'YOU ARE THE';

  @override
  String get imposter => 'IMPOSTER';

  @override
  String get youAreTheImposter => 'YOU ARE THE IMPOSTER!';

  @override
  String get vote => 'Vote Now';

  @override
  String get talking => 'Talking ...';

  @override
  String get gotIt => 'Got it!';

  @override
  String get confirm => 'Confirm';

  @override
  String get players => 'Players';

  @override
  String get roundTime => 'Round Time (minutes)';

  @override
  String get imposters => 'Imposters';

  @override
  String get categories => 'Categories';

  @override
  String get setUpYourGame => 'Set Up Your Game';

  @override
  String get nextPlayer => 'Next Player';

  @override
  String get howToPlay => 'HOW TO PLAY?';

  @override
  String get getYourRole => 'GET YOUR ROLE';

  @override
  String get getYourRoleDescription =>
      'Receive your card and secretly discover your role. Everyone gets the same word — except the Imposter.';

  @override
  String get giveAClue => 'GIVE A CLUE';

  @override
  String get giveAClueDescription =>
      'Take turns saying one word that describes the hidden word. Imposter: Blend in and try to discover the word.';

  @override
  String get finalGuess => 'FINAL GUESS!';

  @override
  String get surviveOrEliminate => 'SURVIVE OR ELIMINATE!';

  @override
  String get votingInstructions =>
      'When it\'s time to vote, choose the player you suspect is the Imposter. The player with the most votes is caught.';

  @override
  String get impostorLastChance =>
      'The caught Imposter gets one chance to guess the hidden word.';

  @override
  String get correctGuessRule =>
      'Correct guess? The Imposter stays. Wrong guess? The Imposter is eliminated.';

  @override
  String get dontLetThemCatchYou => 'Don\'t Let Them Catch You!';

  @override
  String playerNumber(int number) {
    return 'Player $number';
  }

  @override
  String get addPlayerList => 'Add player names';

  @override
  String get deletePlayerTooltip => 'Delete player';

  @override
  String get addPlayerButton => 'Add Player';

  @override
  String get minPlayersWarning => 'Add at least 3 players';

  @override
  String get savePlayersButton => 'Save Players';

  @override
  String get dialogTitleAdd => 'Add Player';

  @override
  String get dialogTitleEdit => 'Edit Name';

  @override
  String get playerNameLabel => 'Player Name';

  @override
  String get validationRequired => 'Enter player name';

  @override
  String get validationDuplicate => 'This name is already in use';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get saveButton => 'Save';

  @override
  String get tapToFlip => 'Tap To Flip';

  @override
  String get gameOver => 'Game Over!';

  @override
  String get categoryAnimals => 'Animals';

  @override
  String get categoryFood => 'Food';

  @override
  String get categoryPlaces => 'Places';

  @override
  String get categoryJobs => 'Jobs';

  @override
  String get gameWordWatermelon => 'Watermelon';

  @override
  String get gameHintWatermelon => 'Summer';

  @override
  String get gameWordGrapes => 'Grapes';

  @override
  String get gameHintGrapes => 'Bunch';

  @override
  String get gameWordEgg => 'Fried egg';

  @override
  String get gameHintEgg => 'Breakfast';

  @override
  String get gameWordSandwich => 'Sandwich';

  @override
  String get gameHintSandwich => 'Quick meal';

  @override
  String get gameWordDonut => 'Donut';

  @override
  String get gameHintDonut => 'Sweets';

  @override
  String get gameWordCheese => 'Cheese';

  @override
  String get gameHintCheese => 'Milk';

  @override
  String get gameWordBanana => 'Banana';

  @override
  String get gameHintBanana => 'Tropical fruit';

  @override
  String get gameWordCarrot => 'Carrot';

  @override
  String get gameHintCarrot => 'Vegetables';

  @override
  String get gameWordCake => 'Cake';

  @override
  String get gameHintCake => 'Celebration';

  @override
  String get gameWordBurger => 'Burger';

  @override
  String get gameHintBurger => 'Quick meal';

  @override
  String get gameWordIceCream => 'Ice cream';

  @override
  String get gameHintIceCream => 'Summer';

  @override
  String get gameWordPizza => 'Pizza';

  @override
  String get gameHintPizza => 'Italy';

  @override
  String get gameWordBread => 'Bread';

  @override
  String get gameHintBread => 'Oven';

  @override
  String get gameWordApple => 'Apple';

  @override
  String get gameHintApple => 'Orchard';

  @override
  String get gameWordPotato => 'Potato';

  @override
  String get gameHintPotato => 'Underground';

  @override
  String get gameWordZebra => 'Zebra';

  @override
  String get gameHintZebra => 'Savanna';

  @override
  String get gameWordTurtle => 'Turtle';

  @override
  String get gameHintTurtle => 'Reptiles';

  @override
  String get gameWordMonkey => 'Monkey';

  @override
  String get gameHintMonkey => 'Trees';

  @override
  String get gameWordPenguin => 'Penguin';

  @override
  String get gameHintPenguin => 'Cold';

  @override
  String get gameWordTiger => 'Tiger';

  @override
  String get gameHintTiger => 'Predator';

  @override
  String get gameWordGiraffe => 'Giraffe';

  @override
  String get gameHintGiraffe => 'Savanna';

  @override
  String get gameWordPanda => 'Panda';

  @override
  String get gameHintPanda => 'Asia';

  @override
  String get gameWordFox => 'Fox';

  @override
  String get gameHintFox => 'Wild animal';

  @override
  String get gameWordBear => 'Bear';

  @override
  String get gameHintBear => 'Forest';

  @override
  String get gameWordDog => 'Dog';

  @override
  String get gameHintDog => 'Pet';

  @override
  String get gameWordHorse => 'Horse';

  @override
  String get gameHintHorse => 'Racing';

  @override
  String get gameWordRabbit => 'Rabbit';

  @override
  String get gameHintRabbit => 'Burrows';

  @override
  String get gameWordElephant => 'Elephant';

  @override
  String get gameHintElephant => 'Huge';

  @override
  String get gameWordLion => 'Lion';

  @override
  String get gameHintLion => 'Predator';

  @override
  String get gameWordCat => 'Cat';

  @override
  String get gameHintCat => 'Pet';

  @override
  String get gameWordBakery => 'Bakery';

  @override
  String get gameHintBakery => 'Morning';

  @override
  String get gameWordStadium => 'Stadium';

  @override
  String get gameHintStadium => 'Crowd';

  @override
  String get gameWordZoo => 'Zoo';

  @override
  String get gameHintZoo => 'Family outing';

  @override
  String get gameWordHotel => 'Hotel';

  @override
  String get gameHintHotel => 'Travel';

  @override
  String get gameWordCinema => 'Cinema';

  @override
  String get gameHintCinema => 'Entertainment';

  @override
  String get gameWordSupermarket => 'Supermarket';

  @override
  String get gameHintSupermarket => 'Shopping';

  @override
  String get gameWordTrainStation => 'Train station';

  @override
  String get gameHintTrainStation => 'Journeys';

  @override
  String get gameWordLibrary => 'Library';

  @override
  String get gameHintLibrary => 'Quiet';

  @override
  String get gameWordMuseum => 'Museum';

  @override
  String get gameHintMuseum => 'The past';

  @override
  String get gameWordPark => 'Park';

  @override
  String get gameHintPark => 'Outdoors';

  @override
  String get gameWordRestaurant => 'Restaurant';

  @override
  String get gameHintRestaurant => 'Menu';

  @override
  String get gameWordBeach => 'Beach';

  @override
  String get gameHintBeach => 'Vacation';

  @override
  String get gameWordAirport => 'Airport';

  @override
  String get gameHintAirport => 'Travel';

  @override
  String get gameWordHospital => 'Hospital';

  @override
  String get gameHintHospital => 'Care';

  @override
  String get gameWordSchool => 'School';

  @override
  String get gameHintSchool => 'Morning';

  @override
  String get gameWordBaker => 'Baker';

  @override
  String get gameHintBaker => 'Dough';

  @override
  String get gameWordPhotographer => 'Photographer';

  @override
  String get gameHintPhotographer => 'Memories';

  @override
  String get gameWordPainter => 'Painter';

  @override
  String get gameHintPainter => 'Creativity';

  @override
  String get gameWordAstronaut => 'Astronaut';

  @override
  String get gameHintAstronaut => 'Exploration';

  @override
  String get gameWordDentist => 'Dentist';

  @override
  String get gameHintDentist => 'Smile';

  @override
  String get gameWordPoliceOfficer => 'Police officer';

  @override
  String get gameHintPoliceOfficer => 'Order';

  @override
  String get gameWordScientist => 'Scientist';

  @override
  String get gameHintScientist => 'Experiments';

  @override
  String get gameWordFarmer => 'Farmer';

  @override
  String get gameHintFarmer => 'Land';

  @override
  String get gameWordMechanic => 'Mechanic';

  @override
  String get gameHintMechanic => 'Repairs';

  @override
  String get gameWordFirefighter => 'Firefighter';

  @override
  String get gameHintFirefighter => 'Rescue';

  @override
  String get gameWordChef => 'Chef';

  @override
  String get gameHintChef => 'Flavors';

  @override
  String get gameWordPilot => 'Pilot';

  @override
  String get gameHintPilot => 'Journeys';

  @override
  String get gameWordEngineer => 'Engineer';

  @override
  String get gameHintEngineer => 'Design';

  @override
  String get gameWordTeacher => 'Teacher';

  @override
  String get gameHintTeacher => 'Explanation';

  @override
  String get gameWordDoctor => 'Doctor';

  @override
  String get gameHintDoctor => 'Care';

  @override
  String hintLabel(String hint) {
    return 'Hint: $hint';
  }

  @override
  String get passPhoneToNextPlayer => 'Pass phone to the next player';

  @override
  String get rememberUrCard =>
      'Remember your card, then hide it using the button';

  @override
  String get flipToRevealSecretWord => 'Flip to reveal your secret word';

  @override
  String get getReady => 'GET READY!!';

  @override
  String roundTimer(int number) {
    return 'Round $number Timer';
  }

  @override
  String get roundTimerLabel => 'Round Timer';

  @override
  String get discussion => 'Discussion!';

  @override
  String get discussionInstructions =>
      'Each person takes turns saying exactly one word related to the secret word.';

  @override
  String get timeOver => 'Time Over!';

  @override
  String get whoIsTheImposter => 'Who do you think is the IMPOSTER?';

  @override
  String get theImposterIs => 'The Imposter is: ';

  @override
  String get reveal => 'REVEAL';

  @override
  String get submit => 'SUBMIT';

  @override
  String get youCaughtTheImposter => 'You caught the Imposter!';

  @override
  String get theActualImposterIs => 'The Actual Imposter is :';

  @override
  String oneChanceToGuess(int number) {
    return 'Player $number, you have one chance! Can you guess the secret word?';
  }

  @override
  String get itIsATie => 'IT IS A TIE!';

  @override
  String get caught => 'CAUGHT!';

  @override
  String get votedForImposter => 'You voted for the imposter!';

  @override
  String get votedForWrongPerson => 'You voted for the wrong person!';

  @override
  String get writeItDown => 'Write it down ...';

  @override
  String get continueAction => 'CONTINUE';

  @override
  String get wrongVoteMessage =>
      'You voted for the wrong player. The Imposter is still in the game!';

  @override
  String get imposterEscaped => 'THE Imposter ESCAPED!';

  @override
  String get scratchToReveal => 'Scratch to reveal';

  @override
  String correctSecretWordGuessMessage(int number) {
    return 'Player $number, you guessed the secret word! You are still in the game!';
  }

  @override
  String get playAgain => 'PLAY AGAIN';

  @override
  String secretWordWithValue(String word) {
    return 'Secret word: “$word”';
  }

  @override
  String get congratulations => 'Congratulations';

  @override
  String get weHaveAWinner => 'We have a Winner!';

  @override
  String get yourSecretWordIs => 'Your secret word is:';

  @override
  String get revealWord => 'Reveal word';

  @override
  String secretWordLabel(String word) {
    return 'Secret word: $word';
  }
}
