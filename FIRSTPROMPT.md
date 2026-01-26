Bir uygulama istiyorum, dediklerim tamamen dikkate alınacak ve böyle mobil uygulama yapılacak. Süreçte soru sorma direkt yapmaya başla, sen uygulamayı oluştur baştan sona production seviyesine kadar en sonda birlikte kontrol ederiz. Bana soru sormanı şu şöyle mi olsun demeni istemiyorum en başta.

IDEA.md ve AGENTS.md de istediğin her şey var zaten.

İsim: ISG Master AI
Database olarak PostgreSQL 17 kullanacak.
Native Splash: flutter_native_splash paketi kullanılarak işletim sistemi seviyesinde logo gösterimi sağlanmalıdır (Yapay bir bekleme süresi veya loading ekranı olmamalıdır).

Logic: Uygulama ayağa kalkarken (main.dart) asenkron olarak yerel veritabanından JWT Token okunur.

Routing: Token geçerliyse direkt Dashboard sayfasına, yoksa Login sayfasına "fade" animasyonu ile geçiş yapılır.

Projenin tüm sayfalarında Liquid Pull to Refresh kullanılmalı.

Login & Authentication (login_view)
Giriş Yöntemleri: E-posta/Şifre girişi ve Biyometrik Giriş (FaceID/TouchID - local_auth paketi).

Güvenlik: CAPTCHA yoktur. Bunun yerine arka planda cihaz ID'si (Device Info) loglanır ve Rate Limiting API tarafında yönetilir.

Klavye Yönetimi: Klavye açıldığında UI taşmalarını önleyen SingleChildScrollView yapısı kurulmalıdır.

Main Dashboard (dashboard_view)
Layout: SliverAppBar kullanılarak kaybolan/küçülen üst başlık yapısı.

İçerik:

Özet Kartlar: Kaza Oranı, Açık Görevler (API'den çekilir, cache'den sunulur).

Quick Actions: "Hızlı Bildirim Yap" butonu (Floating Action Button).

4. Inspection Menu (inspection_select_view)
Grid Yapısı: İş kollarına (İnşaat, Elektrik vb.) göre ikonlu butonlar.

Hero Animation: İkona tıklandığında, ikonun büyüyerek bir sonraki sayfaya geçmesi efekti.

5. Dynamic Inspection Form (inspection_form_view)
Form Yapısı: Backend-Driven UI. Form elemanları (Checkbox, Radio, Input) backend'den gelen JSON'a göre dinamik oluşturulur.

Azure OpenAI Vision:

Input alanının yanında "AI ile Analiz Et" butonu bulunur.

Kamera açılır, fotoğraf çekilir ve Azure'a gönderilir.

Dönen JSON yanıtı, formdaki ilgili alanları (Örn: "Baret eksik", "Korkuluk yok") otomatik doldurur (TextController update).

6. Inspection Preview (inspection_preview_view)
Özet: Girilen verilerin salt okunur listesi.

İmza: signature paketi ile dokunmatik imza alanı.

Export: Cihaz üzerinde PDF oluşturma (pdf paketi) ve paylaşma (share_plus).

7. Risk Assessment List (risk_list_view)
Infinite Scroll: Sayfa aşağı indikçe verilerin parça parça yüklenmesi (Pagination).

Search Delegate: Flutter'ın native showSearch özelliği ile hızlı arama.

8. Matrix Risk Calculation (risk_matrix_view)
Etkileşim: Kullanıcı "Şiddet" ve "Olasılık" slider'larını veya butonlarını değiştirdiğinde, Risk Puanı (Renk ve Sayı) anlık olarak (setState/Bloc emit) güncellenir.

Görsel: 5x5 Matrisin renkli ızgara (grid) görselleştirmesi.

9. Accident Reporting (accident_report_view)
Stepper Widget: Kullanıcıyı 3 adımda (Yer -> Kişi -> Olay) yönlendiren yapı.

Speech-to-Text: Azure OpenAI Whisper veya native speech API kullanılarak kullanıcının konuşarak olayı yazdırması.

10. Near Miss Reporting (near_miss_view)
Hız Odaklı: Form elemanları minimize edilmiştir.

Medya: image_picker ile çoklu fotoğraf veya kısa video seçimi. Arka planda sıkıştırma (compression) işlemi yapılmalıdır.

11. Root Cause Analysis (root_cause_view)
Drag & Drop: Balık Kılçığı diyagramı için sürükle-bırak arayüzü veya genişletilebilir liste (ExpansionTile).

AI Suggestion: "AI Önerileri" butonu tıklandığında Azure OpenAI'dan gelen olası kök nedenler "Chip" (etiket) olarak listelenir, tıklanarak seçilir.

12. Permit to Work System (permit_view)
Harita: google_maps_flutter veya flutter_map paketi. Harita üzerinde çalışma alanı işaretlenir (Marker).

Tarih Seçimi: Platforma özgü (Cupertino/Material) tarih ve saat seçiciler.

13. Permit Approval Dashboard (permit_approval_view)
Dismissible Widget: Liste elemanını sağa kaydırarak "Onayla", sola kaydırarak "Reddet" aksiyonu.

Socket.IO/WebSocket: Yeni izin talebi düştüğünde sayfa yenilenmeden listenin güncellenmesi.

14. QR Asset Scanner (qr_scanner_view)
Paket: mobile_scanner.

Overlay: Kamera üzerinde sadece QR kodun okunacağı alanı gösteren yarı saydam katman.

Haptic Feedback: Okuma başarılı olduğunda titreşim geri bildirimi.

15. Asset Detail (asset_detail_view)
Tab View: "Bilgiler", "Bakım Geçmişi", "Dokümanlar" sekmeleri.

Offline Access: Daha önce görüntülenen ekipman bilgileri cache'den sunulmalıdır.

16. PPE Assignment (ppe_assignment_view)
Barkod Okuma: Ekipman üzerindeki barkodu okutarak listeye ekleme.

Dijital Teslim: Personel imzasını attıktan sonra backend'e işlem kaydı ve zimmet PDF'i oluşturulması.

17. Health Surveillance (health_records_view)
Secure Storage: Bu sayfadaki veriler cihazda şifreli saklanmalıdır.

Timeline: Muayene geçmişini gösteren dikey zaman çizelgesi widget'ı.

18. Training Video Player (training_view)
Video Player: chewie veya better_player paketi.

Kontroller: İleri sarmayı engelleyen (seek disable) özel kontroller.

Fullscreen: Cihaz yan çevrildiğinde otomatik tam ekran olma.

19. Exam Interface (exam_view)
PageViewer: Sorular arası geçiş sağlayan yapı.

Timer: Ekranın köşesinde geri sayım sayacı. Süre bitince otomatik submit.

20. Toolbox Talks (toolbox_view)
Multi-Select: Katılımcı listesinde çoklu seçim özelliği.

NFC Opsiyonu: Eğer cihaz destekliyorsa, personel kartını telefona dokundurarak katılım teyidi alma.

21. Emergency SOS (sos_view)
Widget: Uzun basmayı (Long Press) algılayan "GestureDetector" ile sarılmış dev buton.

Background Service: Uygulama kapalıyken bile ivmeölçer verisini dinleyen "Background Fetch/Workmanager" servisi (Düşme algılama için).

22. Settings & Profile (settings_view)
Theme Mode: ThemeData yönetimi ile Sistem/Aydınlık/Karanlık mod geçişi.

Language: flutter_localizations ile dil değişimi.

Cache Manager: "Önbelleği Temizle" butonu ile yerel resim ve veri tabanını sıfırlama seçeneği. 

Ekstra fikirler: 

5. "Fit-to-Work" (İşe Uygunluk) Testi (fit_to_work_view)
Amaç: Vardiya öncesi yorgunluk, uykusuzluk veya madde etkisi altındaki personeli tespit etmek (Özellikle şoförler ve operatörler için).

Yöntem:

Psikomotor Test: Ekranda rastgele beliren şekillere dokunma hızını ölçen 30 saniyelik refleks testi.

Göz Takibi (Opsiyonel): Ön kameradan göz bebeklerini tarayarak yorgunluk analizi (Azure Face API veya ML Kit).

Aksiyon: Testten geçemeyen personelin turnike geçişini veya iş emrini bloke etme. 

26. Digital Visitor/Subcontractor Pass (visitor_pass_view)
Amaç: Şantiyeye/Fabrikaya giren geçici ziyaretçi ve taşeronların İSG kaydını tutmak.

Akış:

Ziyaretçi uygulamayı indirmez; bir tabletteki "Kiosk Modu"nu kullanır.

Hızlı Taahhüt: Ekranda İSG kuralları videosunu izler ve dijital imza atar.

QR Bilet: Uygulama, ziyaretçinin telefonuna veya e-postasına o gün geçerli bir QR geçiş kodu üretir.

27. Evacuation & Muster Roll Call (assembly_point_view)
Amaç: Acil durum anında toplanma alanındaki sayımı dijitalleştirmek.

Teknoloji:

BLE Beacon / NFC: Toplanma alanına yerleştirilen Beacon cihazlarını telefon algıladığında "Güvendeyim" işaretler.

Manuel Liste: Yöneticinin ekranına "Alanda Olanlar" ve "Eksikler" listesi düşer. Tek tuşla eksik personeli arama özelliği.

28. Suggestion & Feedback Wall (feedback_wall_view)
Amaç: Çalışanların yönetime anonim veya açık öneri sunması.

Format: Sosyal medya akışı (Feed) benzeri yapı.

Özellik:

"İyi Uygulama Örnekleri" paylaşımı (Sadece hataları değil, doğruları da paylaşmak için).

Diğer çalışanların önerilere "Oy Ver" (Upvote) yapabilmesi.

29. Safety Chat / Assistant (ai_chat_view)
Amaç: İSG Uzmanını aramadan mevzuat veya prosedür sormak.

Azure OpenAI Entegrasyonu (RAG):

Şirketin tüm İSG prosedürleri ve 6331 sayılı kanun vektör veritabanına yüklenir.

Kullanıcı: "3 metrelik iskelede emniyet kemeri şart mı?" diye sorar.

Bot: "Evet, prosedür madde 4.2'ye göre şarttır. Ayrıca yaşam hattı kurulmalıdır." cevabını verir.

31. Shift Handover (Vardiya Teslim) Log (shift_handover_view)
Amaç: Vardiya değişimlerinde bilgi kaybını önlemek (Özellikle 7/24 çalışan tesisler için).

İçerik:

Devam eden riskli işler.

Arızalı olduğu için kilitlenen (LOTO) makineler.

Sesli not bırakma özelliği (Bir sonraki vardiya amiri için).

32. Noise Meter (Gürültü Ölçer) (noise_meter_view)
Amaç: Ortam gürültüsünü hızlıca analiz etmek (Resmi ölçüm değildir, ön fikirdir).

Teknik: Telefon mikrofonunu kullanarak desibel (dB) seviyesini ölçen basit bir gösterge.

Uyarı: 85 dB üzeri ses algılandığında "Kulaklık Tak" uyarısı veren görsel animasyon.

Dikkat: UI/UX & Navigation Architecture (UI_UX.md)
Önemli Not: Bu yapı Material Design 3 prensiplerine sadık kalacaktır. Ekran kalabalığını önlemek için "Progressive Disclosure" (Aşamalı ifşa) yöntemi izlenecektir.

1. Global Navigation (Bottom Navigation Bar)
Uygulama 5 sekmeli (4 Tab + 1 Floating Action Button) bir yapıya sahip olmalıdır.

Tab 1: Ana Sayfa (Home)

İkon: Icons.dashboard_outlined (Seçili: Icons.dashboard)

Hedef: dashboard_view

Tab 2: Saha (Field Ops)

Amacı: Denetimler, İzinler ve Risk yönetimi gibi teknik saha işlerinin toplandığı yer.

İkon: Icons.construction_outlined

Hedef: field_operations_view (Bu sayfa bir "Hub" görevi görecek, aşağıda detaylandırıldı).

Center FAB (Floating Action Button): Hızlı Eylem

Konum: Bottom Bar'ın ortasında, hafif yukarı taşmış (Docked).

İkon: Icons.add veya Icons.qr_code_scanner

Aksiyon: Tıklandığında "Modal Bottom Sheet" açılır.

Modal İçeriği:

Hızlı Ramak Kala Bildir (Tek tıkla kamera açar).

Hızlı QR Tara (Ekipman/Personel için).

Acil SOS (Kırmızı buton).

Tab 3: Akademi (LMS)

Amacı: Eğitimler, sınavlar ve Toolbox konuşmaları.

İkon: Icons.school_outlined

Hedef: training_list_view

Tab 4: Profil & Menü (More)

Amacı: Ayarlar ve daha az kullanılan "Utility" araçlar.

İkon: Icons.person_outline

Hedef: profile_menu_view

2. Top App Bar (Global Header)
Tüm ana sayfalarda (Scaffold body) standart bir üst bar kullanılmalıdır.

Sol Taraf (Leading):

Kullanıcı Avatarı (Küçük daire). Tıklandığında profile_view'a gider.

Hemen yanında: "Merhaba, [İsim]" metni.

Orta Alan (Title):

Lokasyon Seçici: Dropdown menü şeklinde mevcut şantiye/fabrika adı (Örn: "A Blok Şantiyesi"). Değiştirildiğinde dashboard verisi yenilenir.

Sağ Taraf (Actions):

AI Chat Asistanı: Icons.smart_toy (Tıklandığında ai_chat_view açılır).

Bildirimler: Icons.notifications_none (Üzerinde okunmamış sayısı rozeti ile).

3. Sayfa İçerik Yerleşimleri (Detailed Layouts)
A. Main Dashboard (dashboard_view)
Bu sayfa "Scroll" edilebilir tek bir sütundur. Yukarıdan aşağıya sıralama:

Hava & Durum Widget'ı:

Sol: Hava durumu ikonu ve derecesi (API'den).

Sağ: "Fit-to-Work" durumu (Eğer test yapılmadıysa "Testi Başlat" butonu).

Scorecards (Yatay Kaydırılabilir Liste):

Kart 1: Kazasızlık Gün Sayısı.

Kart 2: Bekleyen Görevlerim (Sayısı).

Kart 3: Açık Düzeltici Faaliyetler.

"Akıllı Özet" (AI Insight):

Azure OpenAI'den gelen günlük özet metni. (Örn: "Bugün rüzgar hızı yüksek, vinç çalışmalarına dikkat edin.")

Yaklaşan Görevler Listesi:

Bugün yapılması gereken Toolbox, Eğitim veya Denetimlerin listesi.

B. Saha Hub (field_operations_view)
Burası bir "Grid Menu" yapısındadır. Fonksiyonlar kategorize edilmiştir.

Grup 1: Denetim & Kontrol

Denetim Başlat (inspection_select_view)

Risk Analizleri (risk_list_view)

Grup 2: İzinler

İş İzni Oluştur (permit_view)

Onay Bekleyenler (permit_approval_view)

Grup 3: Varlık Yönetimi

Ekipman Listesi (asset_detail_view)

KKD Zimmet (ppe_assignment_view)

C. Profil & Menü (profile_menu_view)
Bu sayfa "List View" (Ayarlar menüsü) yapısındadır. En altta settings_view'a giden bir satır bulunur. Diğer araçlar burada listelenir.

Bölüm: Araçlar (Utilities)

Gürültü Ölçer (noise_meter_view)

Ziyaretçi Kartı (visitor_pass_view)

Vardiya Defteri (shift_handover_view)

Bölüm: Acil Durum

Toplanma Alanı Yoklaması (assembly_point_view)

Acil Durum Planları (Statik PDF Görüntüleyici)

Bölüm: İletişim

Öneri Duvarı (feedback_wall_view)

Kişiler & Rehber

D. Ayarlar (settings_view)
Standart bir liste yapısıdır.

Hesap Ayarları: Şifre Değiştir, Biyometrik Girişi Aktif Et (Switch).

Uygulama Ayarları:

Tema: Sistem / Aydınlık / Karanlık.

Dil: TR / EN.

Bildirim İzinleri.

Veri Yönetimi:

"Verileri Senkronize Et" (Manuel Sync Butonu).

"Önbelleği Temizle" (Resimleri ve geçici dosyaları siler).

Hakkında: Uygulama Sürümü (v1.0.0).

Çıkış Yap: En altta, kırmızı metinli buton.

4. Modal Bottom Sheet (FAB Menüsü)
Ortadaki "+" butonuna basıldığında ekranın altından %40 oranında yükselen menü.

Başlık: "Hızlı İşlem Seçin"

Grid Butonlar:

🚨 Acil Durum (SOS) - (Kırmızı arka plan, hemen arama/sinyal gönderme).

⚠️ Ramak Kala Bildir - (Kamerayı direkt açarak near_miss_view sayfasına yönlendirir).

🩹 Kaza Bildir - (accident_report_view).

🔍 QR Tara - (qr_scanner_view).


Emoji kullanma uygulamada her zaman ikon paketi kullan.

Süreçte asla soru sorma bana yapmaya devam et. Production seviyesine kadar asla durma. Düşünmeye ve geliştirmeye devam et, unuttuğun veya contexti hatırlamadığın yerde kontrol için. AGENTS.md FIRSTPROMPT.md IDEA.md dosyalarını incelersin. beni rahatsız etme.
