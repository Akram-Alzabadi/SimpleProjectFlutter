<div align="center">

# 📱 Simple Student

<p dir="rtl" align="center">
مشروع <bdi dir="ltr">Flutter</bdi> بسيط ومناسب للمبتدئين لتعلم بناء الواجهات وإدارة الحالة والتدرب على إضافة وتعديل بيانات الطلاب باستخدام <bdi dir="ltr">Provider</bdi>.
</p>

[![Flutter](https://img.shields.io/badge/Flutter-Mobile%20Development-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![Beginner Friendly](https://img.shields.io/badge/Level-Beginner-22C55E)]()
[![Provider](https://img.shields.io/badge/Provider-State%20Management-42A5F5)](https://pub.dev/packages/provider)

</div>

<h2 dir="rtl" align="right">🎓 مناسب للمبتدئين</h2>

<p dir="rtl" align="right">
صُمم مشروع <bdi dir="ltr">Simple Student</bdi> كمثال تعليمي مبسط للمبتدئين في تطوير تطبيقات <bdi dir="ltr">Flutter</bdi>. يساعد المشروع على فهم بناء واجهات المستخدم، والتنقل بين الشاشات، وتعريف نماذج البيانات، وإدارة تحديثات القائمة باستخدام حزمة <bdi dir="ltr">Provider</bdi>.
</p>

<p dir="rtl" align="right">
للفهم بشكل تدريجي، يُفضل قراءة الملفات بهذا الترتيب:
</p>

<ol dir="rtl" align="right">
  <li><bdi dir="ltr">main.dart</bdi> — تشغيل التطبيق وتوفير <bdi dir="ltr">StudentProvider</bdi>.</li>
  <li><bdi dir="ltr">student_model.dart</bdi> — تعريف نموذج بيانات الطالب.</li>
  <li><bdi dir="ltr">student_provider.dart</bdi> — إدارة قائمة الطلاب وإشعار الواجهة بالتغييرات.</li>
  <li><bdi dir="ltr">home_screen.dart</bdi> — عرض قائمة الطلاب والتنقل إلى شاشة الإضافة والتعديل.</li>
  <li><bdi dir="ltr">edit_student_screen.dart</bdi> — إدخال بيانات الطالب وحفظها.</li>
</ol>

<h2 dir="rtl" align="right">📖 نبذة عن التطبيق</h2>

<p dir="rtl" align="right">
تطبيق بسيط يعرض قائمة طلاب ويسمح بإضافة طالب جديد أو تعديل بيانات طالب موجود. يستخدم <bdi dir="ltr">ChangeNotifier</bdi> و<bdi dir="ltr">Provider</bdi> لإشعار واجهة المستخدم عند تغيير بيانات القائمة.
</p>

<h2 dir="rtl" align="right">📸 لقطات التطبيق</h2>

<p dir="rtl" align="right">
يمكنك إنشاء مجلد باسم <bdi dir="ltr">screenshots</bdi> داخل مشروع <bdi dir="ltr">simple_student</bdi> وإضافة صور لتطبيقك، ثم إدراجها بهذا الشكل:
</p>

<div align="center">

<img src="screenshots/home.png" width="280" alt="قائمة الطلاب">
&nbsp;&nbsp;
<img src="screenshots/add_student.png" width="280" alt="إضافة طالب">
&nbsp;&nbsp;
<img src="screenshots/edit_student.png" width="280" alt="تعديل بيانات الطالب">

</div>

<h2 dir="rtl" align="right">✨ المميزات الحالية</h2>

<ul dir="rtl" align="right">
  <li>عرض الطلاب في قائمة باستخدام <bdi dir="ltr">ListView.builder</bdi>.</li>
  <li>إضافة طالب جديد بالاسم الأول واسم العائلة والعمر.</li>
  <li>تعيين رقم معرف فريد عند إنشاء طالب جديد.</li>
  <li>فتح شاشة التعديل عند الضغط على الطالب.</li>
  <li>تحديث بيانات الطالب الموجود عند الحفظ.</li>
  <li>إدارة الطلاب داخل الذاكرة باستخدام <bdi dir="ltr">StudentProvider</bdi>.</li>
</ul>

<p dir="rtl" align="right">
<strong>ملاحظة:</strong> تُحفظ بيانات الطلاب مؤقتًا داخل الذاكرة، ولا تستخدم قاعدة بيانات أو تخزينًا دائمًا حاليًا. ستفقد البيانات عند إغلاق التطبيق وإعادة تشغيله.
</p>

<h2 dir="rtl" align="right">🛠️ التقنيات والمفاهيم المستخدمة</h2>

<ul dir="rtl" align="right">
  <li><bdi dir="ltr">Flutter</bdi> و<bdi dir="ltr">Dart</bdi>.</li>
  <li><bdi dir="ltr">Provider</bdi> لإدارة الحالة.</li>
  <li><bdi dir="ltr">ChangeNotifier</bdi> لإشعار الواجهة بالتغييرات.</li>
  <li><bdi dir="ltr">Consumer</bdi> و<bdi dir="ltr">ChangeNotifierProvider</bdi> لقراءة الحالة وتحديثها.</li>
  <li><bdi dir="ltr">Navigator</bdi> و<bdi dir="ltr">MaterialPageRoute</bdi> للتنقل بين الشاشات.</li>
  <li><bdi dir="ltr">ListView.builder</bdi> و<bdi dir="ltr">ListTile</bdi> لعرض بيانات الطلاب.</li>
  <li><bdi dir="ltr">TextEditingController</bdi> لإدارة حقول الإدخال.</li>
  <li><bdi dir="ltr">TextField</bdi> و<bdi dir="ltr">ElevatedButton</bdi> و<bdi dir="ltr">FloatingActionButton</bdi>.</li>
  <li>تحويل بيانات الطالب إلى <bdi dir="ltr">Map</bdi> والعكس باستخدام <bdi dir="ltr">toMap()</bdi> و<bdi dir="ltr">fromMap()</bdi>.</li>
</ul>

<h2 dir="rtl" align="right">📱 شاشات التطبيق</h2>

<h3 dir="rtl" align="right">شاشة قائمة الطلاب</h3>

<p dir="rtl" align="right">
تعرض الشاشة الطلاب المسجلين حاليًا، ويظهر في كل عنصر الاسم الكامل والعمر والتخصص. عند الضغط على الطالب تنتقل الشاشة إلى وضع التعديل، وعند الضغط على الزر العائم تنتقل إلى شاشة إضافة طالب جديد.
</p>

<h3 dir="rtl" align="right">شاشة الإضافة والتعديل</h3>

<p dir="rtl" align="right">
تستخدم الشاشة حقولًا للاسم الأول واسم العائلة والعمر. عند إضافة طالب جديد تُنشئ البيانات برقم معرف مبني على الوقت، وعند تعديل طالب موجود تُحدث الشاشة بيانات الطالب الذي يحمل نفس رقم التعريف.
</p>

<h2 dir="rtl" align="right">🧰 المتطلبات</h2>

<ul dir="rtl" align="right">
  <li>تثبيت <bdi dir="ltr">Flutter SDK</bdi>.</li>
  <li>محرر برمجي مثل <bdi dir="ltr">VS Code</bdi> أو <bdi dir="ltr">Android Studio</bdi>.</li>
  <li>محاكي أو جهاز فعلي لتشغيل التطبيق.</li>
  <li>معرفة بسيطة بأساسيات لغة <bdi dir="ltr">Dart</bdi>.</li>
</ul>

<h2 dir="rtl" align="right">▶️ تشغيل المشروع للمبتدئين</h2>

<p dir="rtl" align="right">انتقل إلى مجلد المشروع:</p>

```bash
cd simple_student
```

<p dir="rtl" align="right">حمّل الاعتماديات:</p>

```bash
flutter pub get
```

<p dir="rtl" align="right">شغّل التطبيق:</p>

```bash
flutter run
```

<h2 dir="rtl" align="right">🧪 الاختبارات والتحليل</h2>

<p dir="rtl" align="right">شغّل فحص الأكواد:</p>

```bash
flutter analyze
```

<p dir="rtl" align="right">شغّل الاختبارات:</p>

```bash
flutter test
```

<h2 dir="rtl" align="right">📂 هيكل المشروع</h2>

```text
simple_student/
├── android/
├── ios/
├── lib/
│   ├── main.dart
│   ├── home_screen.dart
│   ├── edit_student_screen.dart
│   ├── student_model.dart
│   └── student_provider.dart
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
├── pubspec.yaml
└── pubspec.lock
```

<h2 dir="rtl" align="right">📦 الاعتماديات الموجودة</h2>

<ul dir="rtl" align="right">
  <li><bdi dir="ltr">provider: ^6.1.2</bdi>.</li>
  <li><bdi dir="ltr">cupertino_icons: ^1.0.8</bdi>.</li>
  <li><bdi dir="ltr">flutter_lints: ^5.0.0</bdi> للتحليل.</li>
  <li><bdi dir="ltr">flutter_test</bdi> لكتابة الاختبارات.</li>
</ul>

<h2 dir="rtl" align="right">🔮 أفكار للتطوير للمبتدئين</h2>

<ul dir="rtl" align="right">
  <li>التحقق من حقول الإدخال قبل الحفظ وعرض رسائل الخطأ.</li>
  <li>منع حفظ بيانات الطالب إذا كانت حقول الاسم أو العمر فارغة.</li>
  <li>إضافة زر حذف باستخدام دالة <bdi dir="ltr">deleteStudent()</bdi> الموجودة في <bdi dir="ltr">StudentProvider</bdi>.</li>
  <li>إضافة حقل التخصص إلى شاشة الإدخال وقائمة العرض.</li>
  <li>حفظ البيانات باستخدام <bdi dir="ltr">SQLite</bdi> أو <bdi dir="ltr">Shared Preferences</bdi>.</li>
  <li>كتابة اختبارات واجهة لحالات الإضافة والتعديل والتحقق من البيانات.</li>
  <li>إضافة استجابة واضحة للحالات الفارغة عند عدم وجود طلاب.</li>
</ul>

<h2 dir="rtl" align="right">🤝 المساهمة</h2>

<p dir="rtl" align="right">
المساهمات مرحب بها، خصوصًا الإضافات البسيطة التي تساعد المبتدئين على التعلم. أنشئ فرعًا جديدًا، نفّذ التحسينات، وشغّل التحليل والاختبارات قبل فتح <bdi dir="ltr">Pull Request</bdi>.
</p>

<hr>

<p dir="rtl" align="center">
مشروع بسيط ومناسب للمبتدئين للتعلم والتدريب على تطوير التطبيقات باستخدام <bdi dir="ltr">Flutter</bdi>.
</p><div align="center">

# 📱 Simple Student

<p dir="rtl" align="center">
مشروع <bdi dir="ltr">Flutter</bdi> بسيط ومناسب للمبتدئين لتعلم بناء الواجهات وإدارة الحالة والتدرب على إضافة وتعديل بيانات الطلاب باستخدام <bdi dir="ltr">Provider</bdi>.
</p>

[![Flutter](https://img.shields.io/badge/Flutter-Mobile%20Development-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![Beginner Friendly](https://img.shields.io/badge/Level-Beginner-22C55E)]()
[![Provider](https://img.shields.io/badge/Provider-State%20Management-42A5F5)](https://pub.dev/packages/provider)

</div>

<h2 dir="rtl" align="right">🎓 مناسب للمبتدئين</h2>

<p dir="rtl" align="right">
صُمم مشروع <bdi dir="ltr">Simple Student</bdi> كمثال تعليمي مبسط للمبتدئين في تطوير تطبيقات <bdi dir="ltr">Flutter</bdi>. يساعد المشروع على فهم بناء واجهات المستخدم، والتنقل بين الشاشات، وتعريف نماذج البيانات، وإدارة تحديثات القائمة باستخدام حزمة <bdi dir="ltr">Provider</bdi>.
</p>

<p dir="rtl" align="right">
للفهم بشكل تدريجي، يُفضل قراءة الملفات بهذا الترتيب:
</p>

<ol dir="rtl" align="right">
  <li><bdi dir="ltr">main.dart</bdi> — تشغيل التطبيق وتوفير <bdi dir="ltr">StudentProvider</bdi>.</li>
  <li><bdi dir="ltr">student_model.dart</bdi> — تعريف نموذج بيانات الطالب.</li>
  <li><bdi dir="ltr">student_provider.dart</bdi> — إدارة قائمة الطلاب وإشعار الواجهة بالتغييرات.</li>
  <li><bdi dir="ltr">home_screen.dart</bdi> — عرض قائمة الطلاب والتنقل إلى شاشة الإضافة والتعديل.</li>
  <li><bdi dir="ltr">edit_student_screen.dart</bdi> — إدخال بيانات الطالب وحفظها.</li>
</ol>

<h2 dir="rtl" align="right">📖 نبذة عن التطبيق</h2>

<p dir="rtl" align="right">
تطبيق بسيط يعرض قائمة طلاب ويسمح بإضافة طالب جديد أو تعديل بيانات طالب موجود. يستخدم <bdi dir="ltr">ChangeNotifier</bdi> و<bdi dir="ltr">Provider</bdi> لإشعار واجهة المستخدم عند تغيير بيانات القائمة.
</p>

<h2 dir="rtl" align="right">📸 لقطات التطبيق</h2>

<p dir="rtl" align="right">
يمكنك إنشاء مجلد باسم <bdi dir="ltr">screenshots</bdi> داخل مشروع <bdi dir="ltr">simple_student</bdi> وإضافة صور لتطبيقك، ثم إدراجها بهذا الشكل:
</p>

<div align="center">

<img src="screenshots/home.png" width="280" alt="قائمة الطلاب">
&nbsp;&nbsp;
<img src="screenshots/add_student.png" width="280" alt="إضافة طالب">
&nbsp;&nbsp;
<img src="screenshots/edit_student.png" width="280" alt="تعديل بيانات الطالب">

</div>

<h2 dir="rtl" align="right">✨ المميزات الحالية</h2>

<ul dir="rtl" align="right">
  <li>عرض الطلاب في قائمة باستخدام <bdi dir="ltr">ListView.builder</bdi>.</li>
  <li>إضافة طالب جديد بالاسم الأول واسم العائلة والعمر.</li>
  <li>تعيين رقم معرف فريد عند إنشاء طالب جديد.</li>
  <li>فتح شاشة التعديل عند الضغط على الطالب.</li>
  <li>تحديث بيانات الطالب الموجود عند الحفظ.</li>
  <li>إدارة الطلاب داخل الذاكرة باستخدام <bdi dir="ltr">StudentProvider</bdi>.</li>
</ul>

<p dir="rtl" align="right">
<strong>ملاحظة:</strong> تُحفظ بيانات الطلاب مؤقتًا داخل الذاكرة، ولا تستخدم قاعدة بيانات أو تخزينًا دائمًا حاليًا. ستفقد البيانات عند إغلاق التطبيق وإعادة تشغيله.
</p>

<h2 dir="rtl" align="right">🛠️ التقنيات والمفاهيم المستخدمة</h2>

<ul dir="rtl" align="right">
  <li><bdi dir="ltr">Flutter</bdi> و<bdi dir="ltr">Dart</bdi>.</li>
  <li><bdi dir="ltr">Provider</bdi> لإدارة الحالة.</li>
  <li><bdi dir="ltr">ChangeNotifier</bdi> لإشعار الواجهة بالتغييرات.</li>
  <li><bdi dir="ltr">Consumer</bdi> و<bdi dir="ltr">ChangeNotifierProvider</bdi> لقراءة الحالة وتحديثها.</li>
  <li><bdi dir="ltr">Navigator</bdi> و<bdi dir="ltr">MaterialPageRoute</bdi> للتنقل بين الشاشات.</li>
  <li><bdi dir="ltr">ListView.builder</bdi> و<bdi dir="ltr">ListTile</bdi> لعرض بيانات الطلاب.</li>
  <li><bdi dir="ltr">TextEditingController</bdi> لإدارة حقول الإدخال.</li>
  <li><bdi dir="ltr">TextField</bdi> و<bdi dir="ltr">ElevatedButton</bdi> و<bdi dir="ltr">FloatingActionButton</bdi>.</li>
  <li>تحويل بيانات الطالب إلى <bdi dir="ltr">Map</bdi> والعكس باستخدام <bdi dir="ltr">toMap()</bdi> و<bdi dir="ltr">fromMap()</bdi>.</li>
</ul>

<h2 dir="rtl" align="right">📱 شاشات التطبيق</h2>

<h3 dir="rtl" align="right">شاشة قائمة الطلاب</h3>

<p dir="rtl" align="right">
تعرض الشاشة الطلاب المسجلين حاليًا، ويظهر في كل عنصر الاسم الكامل والعمر والتخصص. عند الضغط على الطالب تنتقل الشاشة إلى وضع التعديل، وعند الضغط على الزر العائم تنتقل إلى شاشة إضافة طالب جديد.
</p>

<h3 dir="rtl" align="right">شاشة الإضافة والتعديل</h3>

<p dir="rtl" align="right">
تستخدم الشاشة حقولًا للاسم الأول واسم العائلة والعمر. عند إضافة طالب جديد تُنشئ البيانات برقم معرف مبني على الوقت، وعند تعديل طالب موجود تُحدث الشاشة بيانات الطالب الذي يحمل نفس رقم التعريف.
</p>

<h2 dir="rtl" align="right">🧰 المتطلبات</h2>

<ul dir="rtl" align="right">
  <li>تثبيت <bdi dir="ltr">Flutter SDK</bdi>.</li>
  <li>محرر برمجي مثل <bdi dir="ltr">VS Code</bdi> أو <bdi dir="ltr">Android Studio</bdi>.</li>
  <li>محاكي أو جهاز فعلي لتشغيل التطبيق.</li>
  <li>معرفة بسيطة بأساسيات لغة <bdi dir="ltr">Dart</bdi>.</li>
</ul>

<h2 dir="rtl" align="right">▶️ تشغيل المشروع للمبتدئين</h2>

<p dir="rtl" align="right">انتقل إلى مجلد المشروع:</p>

```bash
cd simple_student
```

<p dir="rtl" align="right">حمّل الاعتماديات:</p>

```bash
flutter pub get
```

<p dir="rtl" align="right">شغّل التطبيق:</p>

```bash
flutter run
```

<h2 dir="rtl" align="right">🧪 الاختبارات والتحليل</h2>

<p dir="rtl" align="right">شغّل فحص الأكواد:</p>

```bash
flutter analyze
```

<p dir="rtl" align="right">شغّل الاختبارات:</p>

```bash
flutter test
```

<h2 dir="rtl" align="right">📂 هيكل المشروع</h2>

```text
simple_student/
├── android/
├── ios/
├── lib/
│   ├── main.dart
│   ├── home_screen.dart
│   ├── edit_student_screen.dart
│   ├── student_model.dart
│   └── student_provider.dart
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
├── pubspec.yaml
└── pubspec.lock
```

<h2 dir="rtl" align="right">📦 الاعتماديات الموجودة</h2>

<ul dir="rtl" align="right">
  <li><bdi dir="ltr">provider: ^6.1.2</bdi>.</li>
  <li><bdi dir="ltr">cupertino_icons: ^1.0.8</bdi>.</li>
  <li><bdi dir="ltr">flutter_lints: ^5.0.0</bdi> للتحليل.</li>
  <li><bdi dir="ltr">flutter_test</bdi> لكتابة الاختبارات.</li>
</ul>

<h2 dir="rtl" align="right">🔮 أفكار للتطوير للمبتدئين</h2>

<ul dir="rtl" align="right">
  <li>التحقق من حقول الإدخال قبل الحفظ وعرض رسائل الخطأ.</li>
  <li>منع حفظ بيانات الطالب إذا كانت حقول الاسم أو العمر فارغة.</li>
  <li>إضافة زر حذف باستخدام دالة <bdi dir="ltr">deleteStudent()</bdi> الموجودة في <bdi dir="ltr">StudentProvider</bdi>.</li>
  <li>إضافة حقل التخصص إلى شاشة الإدخال وقائمة العرض.</li>
  <li>حفظ البيانات باستخدام <bdi dir="ltr">SQLite</bdi> أو <bdi dir="ltr">Shared Preferences</bdi>.</li>
  <li>كتابة اختبارات واجهة لحالات الإضافة والتعديل والتحقق من البيانات.</li>
  <li>إضافة استجابة واضحة للحالات الفارغة عند عدم وجود طلاب.</li>
</ul>

<h2 dir="rtl" align="right">🤝 المساهمة</h2>

<p dir="rtl" align="right">
المساهمات مرحب بها، خصوصًا الإضافات البسيطة التي تساعد المبتدئين على التعلم. أنشئ فرعًا جديدًا، نفّذ التحسينات، وشغّل التحليل والاختبارات قبل فتح <bdi dir="ltr">Pull Request</bdi>.
</p>

<hr>

<p dir="rtl" align="center">
مشروع بسيط ومناسب للمبتدئين للتعلم والتدريب على تطوير التطبيقات باستخدام <bdi dir="ltr">Flutter</bdi>.
</p>