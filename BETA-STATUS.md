# GONAIM Studio 2.0 · BETA — إيه اللي جاهز وإيه اللي لسه

نسخة **2.0.0-beta.5**، بتاريخ 2026-12-14. ده Beta: ممكن تلاقي أخطاء. بلّغ عن أي حاجة غريبة، وبالأخص من جوه بريمير.

## الجديد في beta.5 (2026-12-14)
- **صفحة رئيسية لكل الأدوات:** زرار الشبكة أول الشريط بيفتح كل أدوات البانل في صفحة واحدة، كل أداة ببلاطة وعلامة، ولون لكل قسم، وعلامة على كل زرار جوه الأدوات.
- **واجهة جديدة:** ٨ أقسام بدل ١١ تاب (الصوت، اللون، الانتقالات، النصوص، المونتاج، الكليب، الميديا، المساعد)، وكل أداة في شاشة لوحدها، وصفحة رئيسية لأدوات المونتاج والكليب.
- **بحث عن أي أداة** بـ `Ctrl+K` بالعربي أو الإنجليزي، مع آخر استخدام.
- **عيلة أيقونات واحدة** (Tabler عن طريق `tools/build-icons.mjs`)، تولتيب، `Esc` يقفل الإعدادات، وعدّاد الكليبات المحددة في الشريط السفلي.
- **فتح أسرع:** اتشال التأخير المصطنع، والبحث عن Codex و Claude و ffmpeg بقى بره الواجهة وبيتحفظ مرة واحدة.
- **إصلاحات:** تعليق «قطع على الإيقاع» على كليب صامت أو قصير · الصورة كانت بتنزل ٥ ثواني مهما كان الطول المطلوب · «طبّق عند القطع» كان بياخد طرف تايتل بدل القطع الحقيقي · الدبل كليك على أزرار الصف كان بينزّل أو يطبّق · تعديل نص قوالب المكتبة كان بيغيّر كود القالب · رسالة `err.ff` الحرفية · التحذير كان بيظهر كأنه نجاح · التوست كان بيستخبى ورا الإعدادات · أرقام الدروب فريم في التايم كود.
- **ماسك الورق اتشال** من البلجن (2026-12-10) بقرار صاحب المشروع.
- **إصلاحات من التجربة الحية (2026-12-10):** انتقال اسمه مش موجود في بريمير كان بيتقال عليه «اتطبّق» من غير ما ينزل حاجة · نسخة GONAIM FX القديمة (من غير انتقالات Pro) بقت بتتعرف، والانتقال بيترندر كفيديو مع تنبيه · الصورة من «الميديا» كانت بتنزل ٥ ثواني وممكن تغطي كليب بعدها، ودلوقتي بتنزل بالطول المطلوب بالظبط.
- **اتجرّب حي في بريمير 26.5.2** على نسخة من سيكوانس مونتاج حقيقي (163 قطعة، 24 فريم، 4K) عن طريق البانل نفسه: البحث بالعربي عن الأصوات واللوكات والانتقالات، تنزيل صوت على تراك جديد بنقطة الضربة، انتقال حقيقي على القطع، لوك على الكليب المحدد (التبديل من غير تكرار)، ماركرز الإيقاع، فحص التايملاين، تنزيل صورة فوق القطع، الحدود الآمنة (حط / إخفاء / شيل)، وقراءة التحديد لمعمل الصوت والأبسكيل والبودكاست والمنحنيات. وقبلها على سيكوانس اختبار: الماركرز، القص على كل التراكات، والحذف مع السحب.
- **ما اتجرّبش لسه:** شكل الواجهة الجديدة جوه بريمير (محتاجة عينك)، الرندر الفعلي لمعمل الصوت والأبسكيل والرتوش والكابشن، التتبع، منحنى الحركة على كيفريمات، سبيد رامب، وانتقالات GONAIM Pro الأصلية (محتاجة تحديث بلجن GONAIM FX على الجهاز ده)، والدروب فريم على سيكوانس 29.97.

## الجديد في beta.4
- **معمل الصوت + فصل الصوت:** تنضيف الكلام بالذكاء، وفصل المزيكا عن الفويس أوفر، على الكليبات المحددة أو فولدر كامل. النتيجة على تراك فاضي والأصلي زي ما هو.
- **كارت الأبسكيل:** تكبير الكليبات المحددة ×1.5 أو ×2 أو HD أو UHD بطابور رندر ومقارنة قبل وبعد. الرندر على تراك فاضي فوق الكليب.
- **توليد الفيديو بالذكاء لسه متوقف** في النسخة دي (`GS.FEATURES.aiVideo`)، وتبويب الفيديو = «أدوات الفيديو».
- **بحث عربي أذكى:** اكتب زي ما بتتكلم («ووش سريع»، «خبطة قوية»)، عربي أو إنجليزي، والغلط في الكتابة بيتلقط.
- **ترانزيشن ماسك ورق على القطع (اتشال بعد beta.4):** نسخة من المادة الزيادة والماسك على تراكات فاضية فوق، معاينة ووجهة قبل التطبيق، وزرار يشيل اللي اتضاف بس.
- **نقطة الضربة في المؤثرات الصوتية:** دبوس على الموجة بيوقّع الضربة على فريم رأس التشغيل، وصوت الورق بيقعد على لحظة الكشف.

## الجديد في beta.3
- **توليد الفيديو بالذكاء متوقف في النسخة دي** (مش كل الأجهزة تشغّله). تبويب الفيديو بقى «أدوات الفيديو»: القص، رفع الدقة، السلو موشن، تنظيف الصوت، رتوش الوجه. المثبّت بيحمّل فئة «أدوات» بس (حوالي 6 جيجا موديلات، كرت 8 جيجا+). الكود كله موجود: `GS.FEATURES.aiVideo` في `js/app.js` و`$AI_VIDEO` في `setup/setup.ps1` يرجّعوه.
- **مميزات VOLT اتدمجت:** تبويب الكابشن، تبويب الميديا (أيقونات، بحث ستوك، تنزيل من لينك، شيل الخلفية)، منحنيات الحركة وتسريع الكليب، بودكاست بكاميرا أوتوماتيك، حدود أمان السوشيال وفحص التايم لاين وربط الملفات وفصول يوتيوب والـBins، رتوش الوجه، و5 قوالب هايبر جديدة (نص 3D، كاروسيل 3D، نص على مسار، خط يد، كتابة حرف حرف).
- المحرك ما بقاش يقفل نفسه في نص شغل طويل (مؤقت الخمول بيستنى الشغل يخلص).

## جاهز في الـBeta

| الجزء | الحالة |
|---|---|
| لوحة GONAIM Studio في بريمير (الصوت، الألوان، الموشن، المونتاج، الترسانة، HyperFrames، الفيديو) | جاهزة |
| بلجن GONAIM FX: 26 انتقال GONAIM Pro + إفكت GONAIM Look للـLUT | جاهز |
| المكتبة: 1671 مؤثر صوتي و1257 LUT ولوحات DAEDAL والترسانة (72 أداة، اختياري) | جاهزة، بتتحمّل من ملفات الإصدار |
| شاشة الألوان (LUT): المعاينة الحية أخف (الفريم بيتجاب صغير في الذاكرة، والقراءة أسرع مرتين، والمصغّرات على دفعات) | اتصلّحت في الإصدار ده |
| محرك الفيديو بالذكاء: تحويل المشهد، الفيديو، القص | جاهز (الفئة الكاملة 20 جيجا+، والخفيفة 8–16 جيجا) |
| أدوات اللقطة: رفع الدقة، سلو موشن، تمديد اللقطة، تعديل منطقة، تغيير المقاس، تنظيف الصوت | جاهزة |
| **Pika** (H3 Flex): نص ← فيديو، من أول فريم، من أول وآخر فريم، بالمراجع، وفيديو دليل (نقل الحركة / تنظيف وتحسين)، ومعاينة حية وهو بيولّد | جاهز، اتجرّبت الخمس طرق كلها |
| سرعات Pika: بيكا الرسمي (2 / 4 / 8 HD)، وعائلة DMD (pDMD 2 و4، HyperPDMD، SMD، DMD 8)، وتيربو 4 / 6 / 8 وHyperFlow. وستايلات: سينمائي، وواقعي، ووشوش قريبة، وحركة كاميرا. كل ملف ناقص بيتحمّل من الكارت نفسه | جاهزة، اتراجعت مع المحرك (158 تركيبة). لسه ما اتولّدش بكل سرعة |
| الكابشن عربي/إنجليزي (faster-whisper) | جاهز |
| التثبيت أونلاين بأمر واحد، وزر «حمّل كل شيء»، و16 اتصال مع بعض، والاستكمال لو النت قطع، والتحقق من بصمة sha256 لكل ملف | جاهز |
| جهاز جديد خالص: المثبّت بيجيب ffmpeg وNode.js وPython وPyTorch وComfyUI ومكتبات المحرك والموديلات من مصادرها الرسمية | جاهز |

## اتجرّب إزاي، وإيه اللي ما اتجرّبش
- **اتجرّب:** كل أداة من أدوات الذكاء بكود اللوحة نفسه، بمحرك منفصل وعلى مقاطع تجريبية محايدة. ومحرّك التنزيل على ملفات حقيقية من Hugging Face وpython.org وGitHub (بما فيها قطع التنزيل في النص واستكماله).
- **ما اتجرّبش لسه:**
  - أدوات اللقطة الستة جوه بريمير نفسه.
  - تخفيف شاشة LUT جوه بريمير (اتجرّب في المتصفح بس).
  - التثبيت الكامل على جهاز تاني نضيف (اتجرّب على مجلد تجربة معزول على نفس الجهاز).
  - رفع الدقة لـ1440p و4K.
  - التمديد وتعديل المنطقة وتغيير المقاس على لقطات فيها ناس ووشوش.

## لسه ما اتعملش (الخطة الجاية)
1. **الكور بتاعك جوه البلجن:** المهارات والذاكرة والستايلات وأسلوب GONAIM في المشاريع (الأبسكيل والجريد وحركات الشعار والانتقالات وغيرها)، وبتتحدث تلقائي مع كل تحديث للكور. ومعاها نحدد هل نربط Claude باللوحة وإزاي.
2. **تصحيح جملة مع الشفايف:** تغيّر كلمات في جملة والصوت وحركة الفم يتعملوا من جديد. لسه في مرحلة الاختبار ومستني تجربة الكلام العربي.
3. **فئة وسط لكروت 12 جيجا** (ملفات H3 الأخف). اتأجلت بقرار منك.
4. **مميزات LTX 2.5:** مسح وإضافة عناصر بالرسم على أول فريم، وإعادة الإضاءة.
5. **نص إلى فيديو** من غير كليب أصلي.
6. **المساعد الذكي** (تبويب الأوامر بالكلام). مخفي في الـBeta.
7. **سيرفر الترخيص والتحديثات:** محتاج حساباتك على Cloudflare وResend وGitHub. الـBeta شغّالة من غير تفعيل لحد ما يتنشر.
8. **حماية كود اللوحة** (تشفير JS + فحص الترخيص جوه البلجن الأصلي).

## حدود الـBeta
- ويندوز 10 (2004) أو أحدث، 64-bit. مفيش ماك.
- محرك الذكاء محتاج كرت NVIDIA بتعريف 580 أو أحدث. من غيره كل حاجة تانية شغّالة.
- بريمير 2022 (22.0) أو أحدث.

---

# GONAIM Studio 2.0 · BETA — status (English)

**New in 2.0.0-beta.5:** a front page with every tool as a tile with its sign, one light colour per section and a sign on every action button; new panel shell — 8 sections instead of 11 tabs, one tool per screen, a launcher page for the edit and clip tools, a tool finder (`Ctrl+K`), one icon family, tooltips, selection count in the status bar; faster start (no staged delay, tool lookups off the UI thread and cached); fixes for the beat-sync hang, still-image overlay length, the cut picked for transitions, double-click on row buttons, library template text edits, toast kinds and layering, drop-frame timecode. Checked live in Premiere 26.5.2 on a test sequence: markers, overlay placement, razor, ripple remove, a real transition. The paper matte transition was removed on 2026-12-10. A live run on a clone of a real cut then fixed three more things: a transition Premiere does not have was reported as applied, an older GONAIM FX build without the Pro styles was not recognised, and Media Lab stills landed at 5 s whatever was asked. Not checked yet: how the new shell looks inside Premiere, and the tools listed above in Arabic.

**New in 2.0.0-beta.4:** Voice Lab + separation (AI speech clean-up, music / voice-over split, on selected clips or a folder; results on a free track), the Upscale card (1.5×, 2×, HD, UHD with a render queue and before/after; render on a free track above), AI video still off in this build (`GS.FEATURES.aiVideo`), smarter Arabic search (type the way you talk, typos included), paper matte transitions on the cut (copy + matte on free tracks above, destination before applying, remove only what was added), SFX hit points (a pin on the waveform lands the hit on the playhead frame; the paper sound sits on the reveal).

**Ready:** Premiere panel (sound, colour, motion, edit, HyperFrames, AI video), GONAIM FX native plugin (26 GONAIM Pro transitions + GONAIM Look), library (1671 SFX, 1257 LUTs, DAEDAL panels), lighter live LUT preview, AI engine (scene change, video, cutout), clip tools (upscale, slow motion, extend, region edit, reshape, sound clean-up), Pika (text, start frame, start + end frame, references, guide video with motion transfer / restore, live preview; speeds: Pika official 2/4/8 HD, the DMD family, other turbos; looks: cinematic, realism, close-up faces, camera motion; every missing file downloads from the card), Arabic/English captions, one-line online install with a "download everything" button, 16-connection resumable sha256-checked downloads, clean-PC install (ffmpeg, Node.js, Python, PyTorch, ComfyUI, models from their official sources).

**Not verified yet:** the clip tools and the LUT preview change inside Premiere itself, a full install on a second clean PC, 1440p/4K upscale, extend/region/reshape on shots with people, a real generation with every Pika speed and look.

**Next:** GONAIM core (skills, memory, styles, motion/upscale/transition know-how) inside the plugin; line retake with lip sync; 12 GB mid tier; LTX 2.5 features; text-to-video; the assistant tab; licence/update server; code protection.
