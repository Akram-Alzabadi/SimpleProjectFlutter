<div align="center">

# Simple Student

<p dir="rtl" align="center">
مشروع <bdi dir="ltr">Flutter</bdi> بسيط للمبتدئين لإدارة بيانات الطلاب والتدرب على عرض الشاشات وإضافة البيانات وتعديلها باستخدام <bdi dir="ltr">Provider</bdi>.
</p>

p align="center">
  <img src="assets/screenshots/splash.jpg" width="140" />
  <img src="assets/screenshots/onboarding_1.jpg" width="140" />
  <img src="assets/screenshots/onboarding_2.jpg" width="140" />
  
</p>

</div>

<h2 dir="rtl" align="right">🎓 مناسب للمبتدئين</h2>

<p dir="rtl" align="right">
صُمم <bdi dir="ltr">Simple Student</bdi> خصيصًا للمبتدئين في تطوير تطبيقات <bdi dir="ltr">Flutter</bdi>. يستخدم المشروع مفاهيم واضحة وسهلة الفهم، مثل بناء واجهات المستخدم، والتنقل بين الشاشات، وإدارة البيانات داخل التطبيق.
</p>

<p dir="rtl" align="right">
يمكن للمبتدئين البدء بتشغيل المشروع، ثم قراءة ملفات مجلد <bdi dir="ltr">lib</bdi> بالترتيب التالي:
</p>

<ol dir="rtl" align="right">
  <li><bdi dir="ltr">main.dart</bdi> — تشغيل التطبيق وتوفير <bdi dir="ltr">Provider</bdi>.</li>
  <li><bdi dir="ltr">student_model.dart</bdi> — معرفة شكل بيانات الطالب.</li>
  <li><bdi dir="ltr">student_provider.dart</bdi> — فهم إضافة وتعديل البيانات.</li>
  <li><bdi dir="ltr">home_screen.dart</bdi> — عرض الطلاب داخل قائمة.</li>
  <li><bdi dir="ltr">edit_student_screen.dart</bdi> — فهم الإضافة والتعديل والتنقل.</li>
</ol>

<h2 dir="rtl" align="right">📖 نبذة عن التطبيق</h2>

<p dir="rtl" align="right">
يتيح <bdi dir="ltr">Simple Student</bdi> عرض قائمة الطلاب وإضافة طالب جديد وتعديل بيانات طالب موجود. صُمم التطبيق كمثال تدريبي مبسط لفهم إدارة الحالة والتنقل بين الشاشات في <bdi dir="ltr">Flutter</bdi>.
</p>

<h2 dir="rtl" align="right">📸 لقطات من التطبيق</h2>

<p align="center">
  <img src="screenshots/home.png" width="280" alt="قائمة الطلاب">
  &nbsp;&nbsp;
  <img src="screenshots/add_student.png" width="280" alt="إضافة طالب">
  &nbsp;&nbsp;
  <img src="screenshots/edit_student.png" width="280" alt="تعديل بيانات الطالب">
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
تعرض الشاشة قائمة الطلاب باستخدام <bdi dir="ltr">ListView.builder</bdi>. عند الضغط على طالب ينتقل التطبيق إلى شاشة تعديل بياناته.
</p>

<h3 dir="rtl" align="right">إضافة وتعديل طالب</h3>

<p dir="rtl" align="right">
تحتوي الشاشة على حقول إدخال للاسم الأول واسم العائلة والعمر، مع زر لحفظ الطالب الجديد أو تحديث بيانات الطالب الموجود.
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

<h2 dir="rtl" align="right">🔮 أفكار للتطوير للمبتدئين</h2>

<ul dir="rtl" align="right">
  <li>التحقق من حقول الإدخال وعرض رسائل الخطأ.</li>
  <li>إضافة زر حذف مع تأكيد عملية الحذف.</li>
  <li>إضافة حقل التخصص إلى شاشة الإضافة والتعديل.</li>
  <li>حفظ البيانات باستخدام <bdi dir="ltr">SQLite</bdi> أو <bdi dir="ltr">Shared Preferences</bdi>.</li>
  <li>كتابة اختبارات واجهة لحالات الإضافة والتعديل والحذف.</li>
</ul>

<hr>

<p dir="rtl" align="center">
مشروع بسيط ومناسب للمبتدئين للتعلم والاستكشاف والتطوير باستخدام <bdi dir="ltr">Flutter</bdi>.
</p>