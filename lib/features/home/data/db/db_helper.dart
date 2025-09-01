import 'package:food_app/features/home/data/models/meal_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper();
 
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'food_app.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE meals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        description TEXT,
        imageUrl TEXT,
        rate REAL,
        cookTime TEXT
      )
    ''');
  }

  Future<int> insertMeal(Meal meal) async {
    Map<String, dynamic> mealMap = meal.toMap();
    final db = await database;
    return await db.insert(
      'meals', //name of the table we created in line 26
      mealMap,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Meal>> getAllMeals() async {
    final db = await database;
    final fetcheAllMeals = await db.query('meals');
    List<Meal> mealsList = fetcheAllMeals.map((mealMap){
      //بيحول الجدول كله لعنصر وجبة واحدة وهيعملها from map
      //ويلف على كل عنصر في الجدول
      return Meal.fromMap(mealMap);
    }).toList();

    return mealsList;
  }

  Future<void> deletAllMeals() async {
    final db = await database;
    await db.delete('meals');
  }
 

}
