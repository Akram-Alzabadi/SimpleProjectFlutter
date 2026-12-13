<div align="center">

# Simple Student

<p dir="rtl" align="center">
تطبيق تدريبي مبني باستخدام <bdi dir="ltr">Flutter</bdi> و<bdi dir="ltr">Dart</bdi> لإدارة بيانات الطلاب بسهولة ووضوح.
</p>

[![Flutter](https://img.shields.io/badge/Flutter-Mobile%20Development-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![Provider](https://img.shields.io/badge/Provider-State%20Management-42A5F5)](https://pub.dev/packages/provider)

</div>

<h2 dir="rtl" align="right">📖 نبذة عن التطبيق</h2>

<p dir="rtl" align="right">
يتيح <bdi dir="ltr">Simple Student</bdi> عرض قائمة الطلاب وإضافة طالب جديد وتعديل بيانات طالب موجود. صُمم المشروع كمثال مبسط لفهم <bdi dir="ltr">Provider</bdi> والتنقل بين الشاشات في تطبيقات <bdi dir="ltr">Flutter</bdi>.
</p>

<h2 dir="rtl" align="right">📸 لقطات من التطبيق</h2>

<p align="center">
  <img src="screenshots/home.png" width="280" alt="Student List">
  &nbsp;&nbsp;
  <img src="screenshots/add_student.png" width="280" alt="Add Student">
  &nbsp;&nbsp;
  <img src="screenshots/edit_student.png" width="280" alt="Edit Student">
</p>

<h2 dir="rtl" align="right">✨ المميزات</h2>

<ul dir="rtl" align="right">
  <li>عرض قائمة الطلاب.</li>
  <li>إضافة طالب جديد بالاسم الأول واسم العائلة والعمر.</li>
  <li>فتح شاشة التعديل عند الضغط على الطالب.</li>
  <li>تحديث بيانات الطالب وحفظ التغييرات في القائمة.</li>
  <li>تحديث واجهة المستخدم باستخدام <bdi dir="ltr">Provider</bdi>.</li>
</ul>

<p dir="rtl" align="right">
<strong>ملاحظة:</strong> تُحفظ البيانات حاليًا داخل الذاكرة فقط، لذلك تُفقد عند إعادة تشغيل التطبيق.
</p>

<h2 dir="rtl" align="right">🛠️ التقنيات المستخدمة</h2>

<ul dir="rtl" align="right">
  <li><bdi dir="ltr">Flutter</bdi></li>
  <li><bdi dir="ltr">Dart</bdi></li>
  <li><bdi dir="ltr">Provider</bdi></li>
  <li><bdi dir="ltr">Material</bdi></li>
  <li><bdi dir="ltr">Navigator</bdi></li>
</ul>

<h2 dir="rtl" align="right">📱 شاشات التطبيق</h2>

<h3 dir="rtl" align="right">قائمة الطلاب</h3>

<p dir="rtl" align="right">
تعرض هذه الشاشة الطلاب باستخدام <bdi dir="ltr">ListView.builder</bdi>. عند الضغط على طالب، ينتقل التطبيق إلى شاشة تعديل بياناته.
</p>

<h3 dir="rtl" align="right">إضافة طالب</h3>

<p dir="rtl" align="right">
تتيح هذه الشاشة إدخال الاسم الأول واسم العائلة والعمر، ثم حفظ الطالب وإضافته إلى القائمة.
</p>

<h3 dir="rtl" align="right">تعديل الطالب</h3>

<p dir="rtl" align="right">
تظهر بيانات الطالب المحدد داخل حقول الإدخال، ويمكن تعديلها وحفظ التغييرات مباشرة.
</p>

<h2 dir="rtl" align="right">🧰 المتطلبات</h2>

<ul dir="rtl" align="right">
  <li>تثبيت <bdi dir="ltr">Flutter SDK</bdi>.</li>
  <li>محرر برمجي مثل <bdi dir="ltr">VS Code</bdi> أو <bdi dir="ltr">Android Studio</bdi>.</li>
  <li>محاكي أو جهاز لتشغيل التطبيق.</li>
</ul>

<h2 dir="rtl" align="right">▶️ تشغيل المشروع</h2>

<p dir="rtl" align="right">انتقل إلى مجلد المشروع:</p>

```bash
cd simple_student
```

<p dir="rtl" align="right">حمّل الاعتماديات وشغّل التطبيق:</p>

```bash
flutter pub get
flutter run
```

<h2 dir="rtl" align="right">🧪 الاختبارات والتحليل</h2>

```bash
flutter analyze
flutter test
```

<h2 dir="rtl" align="right">📂 هيكل المشروع</h2>

```text
lib/
├── main.dart                  # تشغيل التطبيق وتهيئة Provider
├── home_screen.dart           # عرض قائمة الطلاب
├── edit_student_screen.dart   # إضافة وتعديل بيانات الطالب
├── student_model.dart         # نموذج بيانات الطالب
└── student_provider.dart      # إدارة قائمة الطلاب
```

<h2 dir="rtl" align="right">🔮 أفكار للتطوير</h2>

<ul dir="rtl" align="right">
  <li>التحقق من حقول الإدخال وعرض رسائل الخطأ.</li>
  <li>إضافة زر حذف وطريقة لتأكيد الحذف.</li>
  <li>إضافة حقل التخصص إلى واجهة الإدخال والتعديل.</li>
  <li>حفظ البيانات باستخدام <bdi dir="ltr">SQLite</bdi> أو <bdi dir="ltr">Shared Preferences</bdi>.</li>
  <li>كتابة اختبارات واجهة لحالات الإضافة والتعديل والحذف.</li>
</ul>

<hr>

<p dir="rtl" align="center">
مشروع بسيط ومناسب للتعلم والاستكشاف والتطوير باستخدام <bdi dir="ltr">Flutter</bdi>.
</p>