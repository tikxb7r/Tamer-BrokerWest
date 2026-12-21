# خطوات التشغيل

1. اعمل مشروع جديد على supabase.com. من SQL Editor الصق محتوى setup.sql واضغط Run.
2. من Authentication > Users اضغط Add user وأنشئ حساب الأدمن (إيميل وكلمة سر، وفعّل Auto Confirm).
3. من Authentication > Sign In / Providers اقفل خيار Allow new users to sign up عشان محدش يسجل بنفسه.
4. في SQL Editor شغّل السطر ده بإيميل الأدمن:
   insert into public.admins select id from auth.users where email='EMAIL@example.com';
   (كرر لكل أدمن.)
5. من Project Settings > API انسخ Project URL و anon public key وحطهم في config.js.
6. على جيت هاب: اعمل Repository، ارفع الملفات الثلاثة (index.html و admin.html و config.js). ملف setup.sql مش بيترفع، بيتشغّل في Supabase بس، ثم Settings > Pages واختار Deploy from a branch ثم main.
7. الموقع على رابط Pages، ولوحة الأدمن على /admin.html.

ملاحظة: الـ anon key مفتاح عام ومحمي بسياسات setup.sql، فمش مشكلة يتحط في config.js. لا تنشر مفتاح service_role أبدًا.
