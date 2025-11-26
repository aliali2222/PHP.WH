الطالب : إسماعيل عمار المخلافي
الجامعه :الوطنية


1. الدوال الأساسية

```php
<?php
// array() - إنشاء مصفوفة
$colors = array("red", "green", "blue");

// count() - عدد العناصر
echo count($colors); // 3

// is_array() - التحقق إذا كان متغير مصفوفة
var_dump(is_array($colors)); // bool(true)

// in_array() - البحث عن قيمة في المصفوفة
if (in_array("green", $colors)) {
    echo "تم العثور على اللون الأخضر";
}
?>
```

2. إضافة وحذف العناصر

```php
<?php
$fruits = ["apple", "banana"];

// array_push() - إضافة عنصر في النهاية
array_push($fruits, "orange", "grape");

// array_pop() - إزالة آخر عنصر
$last = array_pop($fruits);

// array_unshift() - إضافة عنصر في البداية
array_unshift($fruits, "mango");

// array_shift() - إزالة أول عنصر
$first = array_shift($fruits);
?>
```

3. دمج وتقسيم المصفوفات

```php
<?php
$array1 = [1, 2, 3];
$array2 = [4, 5, 6];

// array_merge() - دمج مصفوفات
$merged = array_merge($array1, $array2);

// array_slice() - استخراج جزء من المصفوفة
$part = array_slice($merged, 2, 3);

// array_splice() - إزالة واستبدال جزء
array_splice($merged, 1, 2, [10, 11]);

// array_chunk() - تقسيم المصفوفة إلى أجزاء
$chunks = array_chunk($merged, 2);
?>
```

4. البحث والترتيب

```php
<?php
$numbers = [3, 1, 4, 1, 5, 9, 2];

// sort() - ترتيب تصاعدي
sort($numbers);

// rsort() - ترتيب تنازلي
rsort($numbers);

// array_search() - البحث عن قيمة وإرجاع المفتاح
$key = array_search(5, $numbers);

// array_reverse() - عكس ترتيب المصفوفة
$reversed = array_reverse($numbers);

// array_unique() - إزالة التكرار
$unique = array_unique($numbers);
?>
```

5. دوال المفاتيح والقيم

```php
<?php
$user = [
    "name" => "أحمد",
    "age" => 25,
    "city" => "الرياض"
];

// array_keys() - الحصول على المفاتيح فقط
$keys = array_keys($user);

// array_values() - الحصول على القيم فقط
$values = array_values($user);

// array_key_exists() - التحقق من وجود مفتاح
if (array_key_exists("name", $user)) {
    echo "المفتاح موجود";
}

// array_flip() - تبديل المفاتيح بالقيم
$flipped = array_flip($user);
?>
```

دوال النصوص (String Functions)

1. الدوال الأساسية

```php
<?php
$text = "مرحبا بالعالم";

// strlen() - طول النص
echo strlen($text); // 21

// str_replace() - استبدال النص
$newText = str_replace("العالم", "PHP", $text);

// strpos() - البحث عن موضع النص
$position = strpos($text, "بالعالم");

// substr() - استخراج جزء من النص
$part = substr($text, 7, 6);
?>
```

2. التحويل والتعديل

```php
<?php
$text = "hello world";

// strtoupper() - تحويل إلى أحرف كبيرة
echo strtoupper($text); // HELLO WORLD

// strtolower() - تحويل إلى أحرف صغيرة
echo strtolower("HELLO"); // hello

// ucfirst() - أول حرف كبير
echo ucfirst($text); // Hello world

// ucwords() - أول حرف من كل كلمة كبير
echo ucwords($text); // Hello World

// strrev() - عكس النص
echo strrev($text); // dlrow olleh
?>
```

3. التقسيم والدمج

```php
<?php
$text = "apple,banana,orange";

// explode() - تقسيم النص إلى مصفوفة
$fruits = explode(",", $text);

// implode() - دمج مصفوفة إلى نص
$newText = implode(" - ", $fruits);

// str_split() - تقسيم النص إلى أحرف
$chars = str_split("hello");

// chunk_split() - تقسيم النص إلى أجزاء
$chunked = chunk_split("1234567890", 3, "-");
?>
```

4. التنظيف والمقارنة

```php
<?php
$dirtyText = "   Hello World!   ";

// trim() - إزالة المسافات من الطرفين
$cleanText = trim($dirtyText);

// ltrim() - إزالة المسافات من اليسار
$leftClean = ltrim($dirtyText);

// rtrim() - إزالة المسافات من اليمين
$rightClean = rtrim($dirtyText);

// strcmp() - مقارنة نصوص
$result = strcmp("hello", "hello"); // 0 (متساويين)

// strcasecmp() - مقارنة نصوص بدون مراعاة الحالة
$caseResult = strcasecmp("Hello", "hello"); // 0
?>
```

5. النصوص متعددة البايت (Multibyte)

```php
<?php
$arabicText = "مرحبا بالعالم";

// mb_strlen() - طول النص مع دعم Unicode
echo mb_strlen($arabicText); // 12

// mb_substr() - استخراج جزء مع دعم Unicode
echo mb_substr($arabicText, 0, 5); // مرحبا

// mb_strpos() - البحث مع دعم Unicode
$pos = mb_strpos($arabicText, "بالعالم");

// mb_strtolower() - تحويل إلى صغير مع دعم Unicode
echo mb_strtolower("HELLO");
?>
```

6. التنسيق والتحويل

```php
<?php
// sprintf() - تنسيق النص
$name = "أحمد";
$age = 25;
$message = sprintf("اسمي %s وعمري %d سنة", $name, $age);

// number_format() - تنسيق الأرقام
$number = 1234567.89;
echo number_format($number, 2); // 1,234,567.89

// htmlspecialchars() - تحويل الأحرف الخاصة
$userInput = "<script>alert('test')</script>";
$safeInput = htmlspecialchars($userInput);

// nl2br() - تحويل الأسطر الجديدة إلى <br>
$textWithLines = "سطر أول\nسطر ثاني";
echo nl2br($textWithLines);
?>
```

مثال تطبيقي شامل:

```php
<?php
// معالجة بيانات المستخدم
function processUserData($data) {
    // تنظيف المدخلات
    $cleanData = array_map('trim', $data);
    $cleanData = array_map('htmlspecialchars', $cleanData);
    
    // التحقق من الحقول المطلوبة
    $required = ['name', 'email'];
    foreach ($required as $field) {
        if (empty($cleanData[$field])) {
            return "حقل $field مطلوب";
        }
    }
    
    // تنسيق البيانات
    $formattedData = [
        'name' => ucwords(strtolower($cleanData['name'])),
        'email' => strtolower($cleanData['email']),
        'message' => nl2br($cleanData['message'])
    ];
    
    return $formattedData;
}

// استخدام الدالة
$userInput = [
    'name' => '  aHmEd AlI  ',
    'email' => 'AHMED@EXAMPLE.COM',
    'message' => "مرحبا\nكيف الحال؟"
];

$result = processUserData($userInput);
print_r($result);
?>
```

هذه الدوال تمثل الأساسيات الأكثر استخداماً في PHP للتعامل مع المصفوفات والنصوص، ويمكنك بناء وظائف أكثر تعقيداً باستخدام هذه اللبنات الأساسية.
