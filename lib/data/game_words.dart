// import '../l10n/app_localizations.dart';
// import '../models/Round_word.dart';

// // import '../screens/card_flip_screen.dart' show RoundWord;

// // Create localized words when starting a round, not a new round inside build().
// List<RoundWord> getGameWords(AppLocalizations l10n) => [
//   RoundWord(
//     word: l10n.gameWordWatermelon,
//     hint: l10n.gameHintWatermelon,
//     imageAsset: 'assets/images/words/watermelon.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordGrapes,
//     hint: l10n.gameHintGrapes,
//     imageAsset: 'assets/images/words/grapes.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordEgg,
//     hint: l10n.gameHintEgg,
//     imageAsset: 'assets/images/words/egg.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordSandwich,
//     hint: l10n.gameHintSandwich,
//     imageAsset: 'assets/images/words/sandwich.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordDonut,
//     hint: l10n.gameHintDonut,
//     imageAsset: 'assets/images/words/donut.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordCheese,
//     hint: l10n.gameHintCheese,
//     imageAsset: 'assets/images/words/cheese.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordBanana,
//     hint: l10n.gameHintBanana,
//     imageAsset: 'assets/images/words/banana.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordCarrot,
//     hint: l10n.gameHintCarrot,
//     imageAsset: 'assets/images/words/carrot.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordCake,
//     hint: l10n.gameHintCake,
//     imageAsset: 'assets/images/words/cake.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordBurger,
//     hint: l10n.gameHintBurger,
//     imageAsset: 'assets/images/words/burger.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordIceCream,
//     hint: l10n.gameHintIceCream,
//     imageAsset: 'assets/images/words/ice_cream.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPizza,
//     hint: l10n.gameHintPizza,
//     imageAsset: 'assets/images/words/pizza.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordBread,
//     hint: l10n.gameHintBread,
//     imageAsset: 'assets/images/words/bread.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordApple,
//     hint: l10n.gameHintApple,
//     imageAsset: 'assets/images/words/apple.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPotato,
//     hint: l10n.gameHintPotato,
//     imageAsset: 'assets/images/words/potato.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordZebra,
//     hint: l10n.gameHintZebra,
//     imageAsset: 'assets/images/words/zebra.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordTurtle,
//     hint: l10n.gameHintTurtle,
//     imageAsset: 'assets/images/words/turtle.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordMonkey,
//     hint: l10n.gameHintMonkey,
//     imageAsset: 'assets/images/words/monkey.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPenguin,
//     hint: l10n.gameHintPenguin,
//     imageAsset: 'assets/images/words/penguin.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordTiger,
//     hint: l10n.gameHintTiger,
//     imageAsset: 'assets/images/words/tiger.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordGiraffe,
//     hint: l10n.gameHintGiraffe,
//     imageAsset: 'assets/images/words/giraffe.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPanda,
//     hint: l10n.gameHintPanda,
//     imageAsset: 'assets/images/words/panda.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordFox,
//     hint: l10n.gameHintFox,
//     imageAsset: 'assets/images/words/fox.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordBear,
//     hint: l10n.gameHintBear,
//     imageAsset: 'assets/images/words/bear.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordDog,
//     hint: l10n.gameHintDog,
//     imageAsset: 'assets/images/words/dog.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordHorse,
//     hint: l10n.gameHintHorse,
//     imageAsset: 'assets/images/words/horse.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordRabbit,
//     hint: l10n.gameHintRabbit,
//     imageAsset: 'assets/images/words/rabbit.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordElephant,
//     hint: l10n.gameHintElephant,
//     imageAsset: 'assets/images/words/elephant.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordLion,
//     hint: l10n.gameHintLion,
//     imageAsset: 'assets/images/words/lion.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordCat,
//     hint: l10n.gameHintCat,
//     imageAsset: 'assets/images/words/cat.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordBakery,
//     hint: l10n.gameHintBakery,
//     imageAsset: 'assets/images/words/bakery.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordStadium,
//     hint: l10n.gameHintStadium,
//     imageAsset: 'assets/images/words/stadium.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordZoo,
//     hint: l10n.gameHintZoo,
//     imageAsset: 'assets/images/words/zoo.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordHotel,
//     hint: l10n.gameHintHotel,
//     imageAsset: 'assets/images/words/hotel.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordCinema,
//     hint: l10n.gameHintCinema,
//     imageAsset: 'assets/images/words/cinema.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordSupermarket,
//     hint: l10n.gameHintSupermarket,
//     imageAsset: 'assets/images/words/supermarket.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordTrainStation,
//     hint: l10n.gameHintTrainStation,
//     imageAsset: 'assets/images/words/train_station.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordLibrary,
//     hint: l10n.gameHintLibrary,
//     imageAsset: 'assets/images/words/library.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordMuseum,
//     hint: l10n.gameHintMuseum,
//     imageAsset: 'assets/images/words/museum.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPark,
//     hint: l10n.gameHintPark,
//     imageAsset: 'assets/images/words/park.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordRestaurant,
//     hint: l10n.gameHintRestaurant,
//     imageAsset: 'assets/images/words/restaurant.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordBeach,
//     hint: l10n.gameHintBeach,
//     imageAsset: 'assets/images/words/beach.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordAirport,
//     hint: l10n.gameHintAirport,
//     imageAsset: 'assets/images/words/airport.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordHospital,
//     hint: l10n.gameHintHospital,
//     imageAsset: 'assets/images/words/hospital.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordSchool,
//     hint: l10n.gameHintSchool,
//     imageAsset: 'assets/images/words/school.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordBaker,
//     hint: l10n.gameHintBaker,
//     imageAsset: 'assets/images/words/baker.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPhotographer,
//     hint: l10n.gameHintPhotographer,
//     imageAsset: 'assets/images/words/photographer.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPainter,
//     hint: l10n.gameHintPainter,
//     imageAsset: 'assets/images/words/painter.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordAstronaut,
//     hint: l10n.gameHintAstronaut,
//     imageAsset: 'assets/images/words/astronaut.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordDentist,
//     hint: l10n.gameHintDentist,
//     imageAsset: 'assets/images/words/dentist.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPoliceOfficer,
//     hint: l10n.gameHintPoliceOfficer,
//     imageAsset: 'assets/images/words/police_officer.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordScientist,
//     hint: l10n.gameHintScientist,
//     imageAsset: 'assets/images/words/scientist.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordFarmer,
//     hint: l10n.gameHintFarmer,
//     imageAsset: 'assets/images/words/farmer.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordMechanic,
//     hint: l10n.gameHintMechanic,
//     imageAsset: 'assets/images/words/mechanic.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordFirefighter,
//     hint: l10n.gameHintFirefighter,
//     imageAsset: 'assets/images/words/firefighter.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordChef,
//     hint: l10n.gameHintChef,
//     imageAsset: 'assets/images/words/chef.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordPilot,
//     hint: l10n.gameHintPilot,
//     imageAsset: 'assets/images/words/pilot.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordEngineer,
//     hint: l10n.gameHintEngineer,
//     imageAsset: 'assets/images/words/engineer.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordTeacher,
//     hint: l10n.gameHintTeacher,
//     imageAsset: 'assets/images/words/teacher.png',
//   ),
//   RoundWord(
//     word: l10n.gameWordDoctor,
//     hint: l10n.gameHintDoctor,
//     imageAsset: 'assets/images/words/doctor.png',
//   ),
// ];
