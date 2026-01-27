# Navigasyon Haritası (isg-app)

## Uygulama kabuğu (alt sekmeler)
- /app/dashboard -> DashboardView (ana sayfa özeti, hava durumu + çalışmaya uygunluk CTA, puan kartları, uyumluluk bento, analitik, AI öngörüsü, yaklaşan görevler)
- /app/field -> FieldOperationsView (hızlı iş akışı kartları, şirket/belge bento, operasyon modülleri, operasyon araçları)
- /app/training -> TrainingListView (eğitime genel bakış + modül listesi: sınav, toolbox, belgeler merkezi)
- /app/profile -> ProfileMenuView (profil başlığı, kişisel bilgiler, uyumluluk özeti, rozetler, hızlı bağlantılar)

## Genel giriş noktaları
- Üst çubuk: avatar -> /app/profile, AI simgesi -> /ai/chat, bildirimler -> /notifications, konum açılır menüsü (rota yok)
- Yüzen eylem düğmesi (FAB) sayfası: /sos, /near-miss, /accident-report, /qr-scanner

## Rotalar (bağımsız)
- /settings -> SettingsView (biyometrik geçişi, tema + dil sayfaları, bildirim geçişi, senkronizasyon/önbelleği temizle, uygulama bilgisi)
- /inspection/select -> InspectionSelectView (hızlı şablonlar + kategori ızgarası)
- /inspection/form/:category -> InspectionFormView (JSON tabanlı form, AI destekli fotoğraf, önizleme CTA)
- /inspection/preview -> InspectionPreviewView (özet karoları, imza yakalama, PDF paylaşımı)
- /risk/list -> RiskListView (özet pasta grafiği, sonsuz liste, arama)
- /risk/matrix -> RiskMatrixView (şiddet/olasılık kaydırıcıları, matris ızgarası, puan kartı)
- /permit -> PermitView (tarih/saat seçiciler, harita konumu, iş tanımı, gönder)
- /permit-approval -> PermitApprovalView (canlı soket güncellemeleri, kaydırarak onaylama/reddetme)
- /qr-scanner -> QrScannerView (katmanlı kamera taraması)
- /asset/detail -> AssetDetailView (sekmeler: bilgi, bakım, belgeler)
- /ppe-assignment -> PpeAssignmentView (barkod tarama, imza, PDF dışa aktarma/paylaşma)
- /health-records -> HealthRecordsView (sağlık zaman çizelgesi)
- /company-hub -> CompanyHubView (şirket listesi, şirket ekleme sayfası)
- /documents-hub -> DocumentsHubView (filtreler, belge listesi, yeni belge sayfası, detay navigasyonu)
- /documents/detail -> DocumentDetailView (özet, ekler, yükleme/görüntüleme işlemleri)
- /compliance-calendar -> ComplianceCalendarView (yaklaşan son tarihler listesi)
- /exam -> ExamView (süreli sınav, sayfalı sorular)
- /toolbox -> ToolboxView (katılım listesi, isteğe bağlı NFC)
- /fit-to-work -> FitToWorkView (reaksiyon testi mini oyunu)
- /visitor-pass -> VisitorPassView (kiosk video yer tutucusu, imza, QR geçiş kartı)
- /assembly-point -> AssemblyPointView (mevcut/yok listeleri)
- /emergency-plans -> EmergencyPlansView (PDF görüntüleyici için yer tutucu)
- /feedback-wall -> FeedbackWallView (öneriler + oylamalar)
- /noise-meter -> NoiseMeterView (canlı dB göstergesi, uyarı paneli)
- /shift-handover -> ShiftHandoverView (devir notları, devam eden riskler)
- /sos -> SosView (uzun süreli basarak SOS)
- /near-miss -> NearMissView (medya seçimi + sıkıştırma, önizleme ızgarası)
- /accident-report -> AccidentReportView (adım adım form, sesten metne)
- /root-cause -> RootCauseView (AI önerileri + kök neden kategorileri)
- /ai/chat -> AiChatView (temel sohbet arayüzü)
- /notifications -> NotificationsView (bildirim listesi)

## Kodda mevcut olup yönlendiricide (router) tanımlanmamış olanlar
- lib/features/auth/auth_gate_view.dart
- lib/features/auth/login_view.dart
