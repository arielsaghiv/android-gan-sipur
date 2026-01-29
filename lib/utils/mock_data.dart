import '../models/menu_item.dart';

class MockData {
  static List<MenuItem> getMenuItems() {
    return [
      // Salads
      MenuItem(
        id: '1',
        name: 'סלט ירוק',
        description: 'סלט עלים טריים עם עגבניות שרי, מלפפון ובצל סגול',
        price: 32.0,
        category: 'סלטים',
        imageUrl: null,
        allergens: [],
      ),
      MenuItem(
        id: '2',
        name: 'סלט יווני',
        description: 'עגבניות, מלפפון, בצל, גבינת פטה, זיתים ושמן זית',
        price: 38.0,
        category: 'סלטים',
        imageUrl: null,
        allergens: ['חלב'],
      ),
      MenuItem(
        id: '3',
        name: 'סלט קיסר',
        description: 'חסה, עוף צלוי, קרוטונים, פרמזן ורטוב קיסר',
        price: 45.0,
        category: 'סלטים',
        imageUrl: null,
        allergens: ['גלוטן', 'חלב', 'ביצים'],
      ),

      // Main Courses
      MenuItem(
        id: '4',
        name: 'שניצל ברוטב פטריות',
        description: 'שניצל עוף פריך עם רוטב פטריות קרמי',
        price: 52.0,
        category: 'מנות עיקריות',
        imageUrl: null,
        allergens: ['גלוטן', 'חלב', 'ביצים'],
      ),
      MenuItem(
        id: '5',
        name: 'סטייק בקר',
        description: 'סטייק בקר רך במשקל 300 גרם עם תוספות',
        price: 89.0,
        category: 'מנות עיקריות',
        imageUrl: null,
        allergens: [],
      ),
      MenuItem(
        id: '6',
        name: 'פסטה ארביאטה',
        description: 'פסטה ברוטב עגבניות חריף עם בזיליקום',
        price: 42.0,
        category: 'מנות עיקריות',
        imageUrl: null,
        allergens: ['גלוטן'],
      ),
      MenuItem(
        id: '7',
        name: 'דג סלמון',
        description: 'פילה סלמון טרי על מצע ירקות',
        price: 68.0,
        category: 'מנות עיקריות',
        imageUrl: null,
        allergens: ['דגים'],
      ),

      // Desserts
      MenuItem(
        id: '8',
        name: 'עוגת שוקולד',
        description: 'עוגת שוקולד עשירה עם גנאש',
        price: 28.0,
        category: 'קינוחים',
        imageUrl: null,
        allergens: ['גלוטן', 'חלב', 'ביצים'],
      ),
      MenuItem(
        id: '9',
        name: 'טירמיסו',
        description: 'קינוח איטלקי מסורתי עם קפה ומסקרפונה',
        price: 32.0,
        category: 'קינוחים',
        imageUrl: null,
        allergens: ['גלוטן', 'חלב', 'ביצים'],
      ),
      MenuItem(
        id: '10',
        name: 'פנקייק',
        description: 'פנקייק אמריקאי עם סירופ מייפל',
        price: 24.0,
        category: 'קינוחים',
        imageUrl: null,
        allergens: ['גלוטן', 'חלב', 'ביצים'],
      ),

      // Drinks
      MenuItem(
        id: '11',
        name: 'לימונענע',
        description: 'לימון טרי עם נענע וסוכר קנים',
        price: 18.0,
        category: 'משקאות',
        imageUrl: null,
        allergens: [],
      ),
      MenuItem(
        id: '12',
        name: 'קפה',
        description: 'קפה טורקי/אספרסו/קפוצ\'ינו',
        price: 12.0,
        category: 'משקאות',
        imageUrl: null,
        allergens: [],
      ),
      MenuItem(
        id: '13',
        name: 'מיץ טבעי',
        description: 'מיץ תפוזים/רימונים טרי',
        price: 16.0,
        category: 'משקאות',
        imageUrl: null,
        allergens: [],
      ),
    ];
  }

  static List<String> getCategories() {
    return [
      'הכל',
      'סלטים',
      'מנות עיקריות',
      'קינוחים',
      'משקאות',
    ];
  }
}
