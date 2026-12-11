import '../../../shared/models/models.dart';

/// A common gym exercise the program editor can add. [name] is the English
/// name, which is what gets stored in programs (it doubles as the exercise
/// image lookup key and, through [exerciseIdFor], as the history key);
/// [localNames] are shown to users in other languages.
class LibraryExercise {
  final String name;
  final MuscleGroup muscleGroup;
  final List<Equipment> equipment;

  /// Names in tr, de, es, fr.
  final Map<String, String> localNames;

  /// Held for time rather than counted (planks): reps mean seconds.
  final bool isTimed;

  const LibraryExercise(this.name, this.muscleGroup, this.equipment, this.localNames, {this.isTimed = false});

  String nameFor(String languageCode) => localNames[languageCode] ?? name;

  bool get isBodyweight => equipment.length == 1 && equipment.first == Equipment.bodyweight;

  /// A planned exercise with [sets] × [reps] at [weightKg].
  Exercise toExercise({int sets = 3, int reps = 10, double weightKg = 0, int restSeconds = 90}) => Exercise(
        id: exerciseIdFor(name),
        name: name,
        muscleGroup: muscleGroup,
        equipment: equipment,
        instructions: '',
        sets: [
          for (var i = 1; i <= sets; i++)
            ExerciseSet(setNumber: i, targetReps: isTimed ? 45 : reps, targetWeightKg: isBodyweight ? 0 : weightKg),
        ],
        restDuration: Duration(seconds: restSeconds),
      );
}

const _bb = Equipment.barbell;
const _db = Equipment.dumbbell;
const _bench = Equipment.bench;
const _cable = Equipment.cable;
const _machine = Equipment.machine;
const _bw = Equipment.bodyweight;
const _kb = Equipment.kettlebell;

const List<LibraryExercise> exerciseLibrary = [
  // Chest
  LibraryExercise('Bench Press (Barbell)', MuscleGroup.chest, [
    _bb,
    _bench
  ], {
    'tr': 'Bench press (halter)',
    'de': 'Bankdrücken (Langhantel)',
    'es': 'Press de banca con barra',
    'fr': 'Développé couché (barre)'
  }),
  LibraryExercise('Incline Bench Press', MuscleGroup.chest, [
    _bb,
    _bench
  ], {
    'tr': 'Eğik bench press',
    'de': 'Schrägbankdrücken',
    'es': 'Press inclinado con barra',
    'fr': 'Développé incliné (barre)'
  }),
  LibraryExercise('Incline Dumbbell Press', MuscleGroup.chest, [
    _db,
    _bench
  ], {
    'tr': 'Eğik dumbbell press',
    'de': 'Schrägbankdrücken mit Kurzhanteln',
    'es': 'Press inclinado con mancuernas',
    'fr': 'Développé incliné haltères'
  }),
  LibraryExercise('Dumbbell Bench Press', MuscleGroup.chest, [
    _db,
    _bench
  ], {
    'tr': 'Dumbbell bench press',
    'de': 'Kurzhantel-Bankdrücken',
    'es': 'Press de banca con mancuernas',
    'fr': 'Développé couché haltères'
  }),
  LibraryExercise('Machine Chest Press', MuscleGroup.chest, [_machine],
      {'tr': 'Makinede göğüs press', 'de': 'Brustpresse', 'es': 'Press de pecho en máquina', 'fr': 'Presse pectorale'}),
  LibraryExercise('Dumbbell Fly', MuscleGroup.chest, [_db, _bench],
      {'tr': 'Dumbbell fly', 'de': 'Kurzhantel-Fliegende', 'es': 'Aperturas con mancuernas', 'fr': 'Écarté haltères'}),
  LibraryExercise('Cable Crossover', MuscleGroup.chest, [_cable],
      {'tr': 'Cable crossover', 'de': 'Kabelzug-Crossover', 'es': 'Cruce de poleas', 'fr': 'Écarté à la poulie'}),
  LibraryExercise('Pec Deck', MuscleGroup.chest, [_machine],
      {'tr': 'Pec deck', 'de': 'Butterfly-Maschine', 'es': 'Contractor de pecho', 'fr': 'Pec deck'}),
  LibraryExercise('Chest Dip', MuscleGroup.chest, [_bw],
      {'tr': 'Paralel bar dips', 'de': 'Dips', 'es': 'Fondos en paralelas', 'fr': 'Dips'}),
  LibraryExercise(
      'Push-Up', MuscleGroup.chest, [_bw], {'tr': 'Şınav', 'de': 'Liegestütz', 'es': 'Flexiones', 'fr': 'Pompes'}),

  // Back
  LibraryExercise('Deadlift', MuscleGroup.back, [_bb],
      {'tr': 'Deadlift', 'de': 'Kreuzheben', 'es': 'Peso muerto', 'fr': 'Soulevé de terre'}),
  LibraryExercise(
      'Pull-Up', MuscleGroup.back, [_bw], {'tr': 'Barfiks', 'de': 'Klimmzug', 'es': 'Dominadas', 'fr': 'Tractions'}),
  LibraryExercise('Chin-Up', MuscleGroup.back, [
    _bw
  ], {
    'tr': 'Ters tutuş barfiks',
    'de': 'Klimmzug im Untergriff',
    'es': 'Dominadas supinas',
    'fr': 'Tractions supination'
  }),
  LibraryExercise('Lat Pulldown', MuscleGroup.back, [_cable],
      {'tr': 'Lat pulldown', 'de': 'Latziehen', 'es': 'Jalón al pecho', 'fr': 'Tirage vertical'}),
  LibraryExercise('Barbell Row', MuscleGroup.back, [_bb],
      {'tr': 'Barbell row', 'de': 'Langhantelrudern', 'es': 'Remo con barra', 'fr': 'Rowing barre'}),
  LibraryExercise('Dumbbell Row', MuscleGroup.back, [
    _db,
    _bench
  ], {
    'tr': 'Tek kol dumbbell row',
    'de': 'Einarmiges Kurzhantelrudern',
    'es': 'Remo con mancuerna',
    'fr': 'Rowing haltère'
  }),
  LibraryExercise('Seated Cable Row', MuscleGroup.back, [_cable],
      {'tr': 'Oturarak kablo row', 'de': 'Rudern am Kabelzug', 'es': 'Remo en polea baja', 'fr': 'Tirage horizontal'}),
  LibraryExercise('T-Bar Row', MuscleGroup.back, [_bb],
      {'tr': 'T-bar row', 'de': 'T-Bar-Rudern', 'es': 'Remo en T', 'fr': 'Rowing T-bar'}),
  LibraryExercise('Straight-Arm Pulldown', MuscleGroup.back, [_cable],
      {'tr': 'Düz kol pulldown', 'de': 'Überzüge am Kabel', 'es': 'Pullover en polea', 'fr': 'Pullover à la poulie'}),
  LibraryExercise('Back Extension', MuscleGroup.back, [_bw],
      {'tr': 'Hiperekstansiyon', 'de': 'Rückenstrecker', 'es': 'Hiperextensiones', 'fr': 'Extensions lombaires'}),

  // Shoulders
  LibraryExercise('Overhead Press', MuscleGroup.shoulders, [_bb],
      {'tr': 'Overhead press', 'de': 'Schulterdrücken', 'es': 'Press militar', 'fr': 'Développé militaire'}),
  LibraryExercise('Dumbbell Shoulder Press', MuscleGroup.shoulders, [
    _db,
    _bench
  ], {
    'tr': 'Dumbbell omuz press',
    'de': 'Kurzhantel-Schulterdrücken',
    'es': 'Press de hombros con mancuernas',
    'fr': 'Développé épaules haltères'
  }),
  LibraryExercise('Arnold Press', MuscleGroup.shoulders, [_db],
      {'tr': 'Arnold press', 'de': 'Arnold-Press', 'es': 'Press Arnold', 'fr': 'Développé Arnold'}),
  LibraryExercise('Lateral Raise', MuscleGroup.shoulders, [_db],
      {'tr': 'Yana açış', 'de': 'Seitheben', 'es': 'Elevaciones laterales', 'fr': 'Élévations latérales'}),
  LibraryExercise('Cable Lateral Raise', MuscleGroup.shoulders, [
    _cable
  ], {
    'tr': 'Kablo ile yana açış',
    'de': 'Seitheben am Kabel',
    'es': 'Elevación lateral en polea',
    'fr': 'Élévation latérale à la poulie'
  }),
  LibraryExercise('Rear Delt Fly', MuscleGroup.shoulders, [_db],
      {'tr': 'Arka omuz açış', 'de': 'Reverse Flys', 'es': 'Pájaros', 'fr': 'Oiseau'}),
  LibraryExercise('Face Pull', MuscleGroup.shoulders, [_cable],
      {'tr': 'Face pull', 'de': 'Face Pull', 'es': 'Face pull', 'fr': 'Face pull'}),
  LibraryExercise('Dumbbell Shrug', MuscleGroup.shoulders, [
    _db
  ], {
    'tr': 'Dumbbell shrug',
    'de': 'Kurzhantel-Shrugs',
    'es': 'Encogimientos con mancuernas',
    'fr': 'Shrugs haltères'
  }),

  // Biceps
  LibraryExercise('Bicep Curl', MuscleGroup.biceps, [_db],
      {'tr': 'Biceps curl', 'de': 'Bizepscurl', 'es': 'Curl de bíceps', 'fr': 'Curl biceps'}),
  LibraryExercise('Barbell Curl', MuscleGroup.biceps, [_bb],
      {'tr': 'Barbell curl', 'de': 'Langhantelcurl', 'es': 'Curl con barra', 'fr': 'Curl barre'}),
  LibraryExercise('Hammer Curl', MuscleGroup.biceps, [_db],
      {'tr': 'Hammer curl', 'de': 'Hammercurl', 'es': 'Curl martillo', 'fr': 'Curl marteau'}),
  LibraryExercise('Preacher Curl', MuscleGroup.biceps, [_bb, _bench],
      {'tr': 'Preacher curl', 'de': 'Scottcurl', 'es': 'Curl predicador', 'fr': 'Curl pupitre'}),
  LibraryExercise('Cable Curl', MuscleGroup.biceps, [_cable],
      {'tr': 'Kablo curl', 'de': 'Kabelcurl', 'es': 'Curl en polea', 'fr': 'Curl à la poulie'}),
  LibraryExercise('Incline Dumbbell Curl', MuscleGroup.biceps, [
    _db,
    _bench
  ], {
    'tr': 'Eğik dumbbell curl',
    'de': 'Schrägbank-Kurzhantelcurl',
    'es': 'Curl inclinado con mancuernas',
    'fr': 'Curl incliné haltères'
  }),

  // Triceps
  LibraryExercise('Triceps Pushdown', MuscleGroup.triceps, [
    _cable
  ], {
    'tr': 'Triceps pushdown',
    'de': 'Trizepsdrücken am Kabel',
    'es': 'Extensión de tríceps en polea',
    'fr': 'Extension triceps à la poulie'
  }),
  LibraryExercise('Overhead Triceps Extension', MuscleGroup.triceps, [
    _db
  ], {
    'tr': 'Baş üstü triceps extension',
    'de': 'Trizepsdrücken über Kopf',
    'es': 'Extensión de tríceps sobre la cabeza',
    'fr': 'Extension triceps au-dessus de la tête'
  }),
  LibraryExercise('Skull Crusher', MuscleGroup.triceps, [_bb, _bench],
      {'tr': 'Skull crusher', 'de': 'French Press', 'es': 'Press francés', 'fr': 'Barre au front'}),
  LibraryExercise('Close-Grip Bench Press', MuscleGroup.triceps, [
    _bb,
    _bench
  ], {
    'tr': 'Dar tutuş bench press',
    'de': 'Enges Bankdrücken',
    'es': 'Press de banca agarre cerrado',
    'fr': 'Développé couché prise serrée'
  }),
  LibraryExercise('Bench Dip', MuscleGroup.triceps, [_bw],
      {'tr': 'Bench dips', 'de': 'Dips an der Bank', 'es': 'Fondos en banco', 'fr': 'Dips sur banc'}),

  // Legs
  LibraryExercise('Back Squat', MuscleGroup.legs, [_bb],
      {'tr': 'Squat', 'de': 'Kniebeuge', 'es': 'Sentadilla con barra', 'fr': 'Squat barre'}),
  LibraryExercise('Front Squat', MuscleGroup.legs, [_bb],
      {'tr': 'Front squat', 'de': 'Frontkniebeuge', 'es': 'Sentadilla frontal', 'fr': 'Squat avant'}),
  LibraryExercise('Goblet Squat', MuscleGroup.legs, [_db],
      {'tr': 'Goblet squat', 'de': 'Goblet Squat', 'es': 'Sentadilla goblet', 'fr': 'Squat goblet'}),
  LibraryExercise('Hack Squat', MuscleGroup.legs, [_machine],
      {'tr': 'Hack squat', 'de': 'Hackenschmidt-Kniebeuge', 'es': 'Sentadilla hack', 'fr': 'Hack squat'}),
  LibraryExercise('Leg Press', MuscleGroup.legs, [_machine],
      {'tr': 'Leg press', 'de': 'Beinpresse', 'es': 'Prensa de piernas', 'fr': 'Presse à cuisses'}),
  LibraryExercise('Romanian Deadlift', MuscleGroup.legs, [
    _bb
  ], {
    'tr': 'Romanian deadlift',
    'de': 'Rumänisches Kreuzheben',
    'es': 'Peso muerto rumano',
    'fr': 'Soulevé de terre roumain'
  }),
  LibraryExercise('Bulgarian Split Squat', MuscleGroup.legs, [
    _db,
    _bench
  ], {
    'tr': 'Bulgarian split squat',
    'de': 'Bulgarische Kniebeuge',
    'es': 'Sentadilla búlgara',
    'fr': 'Squat bulgare'
  }),
  LibraryExercise('Walking Lunge', MuscleGroup.legs, [_db],
      {'tr': 'Yürüyüş lunge', 'de': 'Ausfallschritte im Gehen', 'es': 'Zancadas caminando', 'fr': 'Fentes marchées'}),
  LibraryExercise('Leg Extension', MuscleGroup.legs, [_machine],
      {'tr': 'Leg extension', 'de': 'Beinstrecker', 'es': 'Extensión de cuádriceps', 'fr': 'Leg extension'}),
  LibraryExercise('Lying Leg Curl', MuscleGroup.legs, [_machine],
      {'tr': 'Leg curl', 'de': 'Beinbeuger', 'es': 'Curl femoral', 'fr': 'Leg curl'}),
  LibraryExercise('Standing Calf Raise', MuscleGroup.legs, [
    _machine
  ], {
    'tr': 'Ayakta calf raise',
    'de': 'Wadenheben stehend',
    'es': 'Elevación de talones de pie',
    'fr': 'Mollets debout'
  }),
  LibraryExercise('Seated Calf Raise', MuscleGroup.legs, [
    _machine
  ], {
    'tr': 'Oturarak calf raise',
    'de': 'Wadenheben sitzend',
    'es': 'Elevación de talones sentado',
    'fr': 'Mollets assis'
  }),

  // Glutes
  LibraryExercise('Hip Thrust', MuscleGroup.glutes, [_bb, _bench],
      {'tr': 'Hip thrust', 'de': 'Hip Thrust', 'es': 'Hip thrust', 'fr': 'Hip thrust'}),
  LibraryExercise('Glute Bridge', MuscleGroup.glutes, [_bw],
      {'tr': 'Glute bridge', 'de': 'Glute Bridge', 'es': 'Puente de glúteos', 'fr': 'Pont fessier'}),
  LibraryExercise('Cable Kickback', MuscleGroup.glutes, [
    _cable
  ], {
    'tr': 'Kablo kickback',
    'de': 'Kickbacks am Kabel',
    'es': 'Patada de glúteo en polea',
    'fr': 'Kickback à la poulie'
  }),
  LibraryExercise('Hip Abduction Machine', MuscleGroup.glutes, [
    _machine
  ], {
    'tr': 'Abduction makinesi',
    'de': 'Abduktorenmaschine',
    'es': 'Máquina de abductores',
    'fr': 'Machine à abducteurs'
  }),

  // Core
  LibraryExercise(
      'Plank', MuscleGroup.core, [_bw], {'tr': 'Plank', 'de': 'Unterarmstütz', 'es': 'Plancha', 'fr': 'Gainage'},
      isTimed: true),
  LibraryExercise('Hanging Leg Raise', MuscleGroup.core, [
    _bw
  ], {
    'tr': 'Asılı bacak kaldırma',
    'de': 'Hängendes Beinheben',
    'es': 'Elevación de piernas colgado',
    'fr': 'Relevé de jambes suspendu'
  }),
  LibraryExercise('Cable Crunch', MuscleGroup.core, [_cable],
      {'tr': 'Kablo crunch', 'de': 'Kabel-Crunch', 'es': 'Crunch en polea', 'fr': 'Crunch à la poulie'}),
  LibraryExercise('Russian Twist', MuscleGroup.core, [_bw],
      {'tr': 'Russian twist', 'de': 'Russian Twist', 'es': 'Giro ruso', 'fr': 'Russian twist'}),
  LibraryExercise('Ab Wheel Rollout', MuscleGroup.core, [_bw],
      {'tr': 'Ab wheel', 'de': 'Bauchroller', 'es': 'Rueda abdominal', 'fr': 'Roue abdominale'}),
  LibraryExercise(
      'Crunch', MuscleGroup.core, [_bw], {'tr': 'Mekik', 'de': 'Crunch', 'es': 'Abdominales', 'fr': 'Crunch'}),

  // Full body
  LibraryExercise('Kettlebell Swing', MuscleGroup.fullBody, [_kb],
      {'tr': 'Kettlebell swing', 'de': 'Kettlebell Swing', 'es': 'Swing con kettlebell', 'fr': 'Swing kettlebell'}),
  LibraryExercise("Farmer's Walk", MuscleGroup.fullBody, [_db],
      {'tr': "Farmer's walk", 'de': "Farmer's Walk", 'es': 'Paseo del granjero', 'fr': 'Marche du fermier'}),
  LibraryExercise(
      'Burpee', MuscleGroup.fullBody, [_bw], {'tr': 'Burpee', 'de': 'Burpee', 'es': 'Burpees', 'fr': 'Burpees'}),
];

final Map<String, LibraryExercise> _byName = {for (final e in exerciseLibrary) e.name: e};

LibraryExercise? libraryExercise(String name) => _byName[name];

/// How many exercises a training day of [minutes] should hold: roughly
/// three working sets each plus rest. Shared with the AI coach prompt so
/// starter and AI programs agree.
int exercisesForDuration(int minutes) {
  if (minutes <= 35) return 5;
  if (minutes <= 50) return 6;
  if (minutes <= 65) return 7;
  return 8;
}
