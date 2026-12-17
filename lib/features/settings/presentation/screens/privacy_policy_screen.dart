import 'package:flutter/material.dart';
import '../../../../core/config/app_info.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';

/// Static content, not routed through .arb — this is a legal document, not
/// UI chrome, and keeping the two full-length versions as plain constants
/// avoids bloating the translation files with paragraph-sized entries.
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isTurkish = Localizations.localeOf(context).languageCode == 'tr';
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsPrivacyPolicy)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Text(
            isTurkish ? _trContent : _enContent,
            style: AppTypography.bodyMd,
          ),
        ),
      ),
    );
  }
}

const _lastUpdated = '14 December 2026';

const _enContent = '''
PRIVACY POLICY

GainStack
Operated by SilverOak Technologies
Last updated: $_lastUpdated

This Privacy Policy explains what data GainStack ("the App") collects, how it is used, and the choices you have.

1. WHO WE ARE
GainStack is developed and operated by SilverOak Technologies ("we", "us"). Contact: $supportEmail

2. DATA WE COLLECT
- Account data: email address and authentication identifiers, handled by our backend provider, Supabase.
- Profile data you provide: name, age, height, weight, fitness level, goals.
- Activity data: workout sessions, sets/reps/weights logged, nutrition entries, body-measurement history, weight history.
- AI feature input: text you type or meal photos you choose for AI meal logging, messages you send to the AI coach (stored with your account so the conversation stays available), and profile/progress data sent for AI workout programs and the weekly review — only when you use those features.
- Device/technical data: standard mobile OS and network information needed to operate the app (no advertising identifiers are collected beyond what the ad/analytics SDKs listed below require).

3. HOW WE USE YOUR DATA
- To create and maintain your account and sync your data across devices.
- To generate your workout programs, nutrition targets, and progress charts.
- To power optional AI features (workout programs, meal plans, meal logging from text or photos, the coach chat and the weekly review) via Google's Gemini API. What you submit for that feature — your text, photo, chat messages, and the profile or progress data it needs — is sent to Google for processing. Google may use this content and the AI's replies to provide and improve its products, and human reviewers may read it after it has been separated from your account. Please don't include sensitive or confidential information. We ask for your permission before anything is sent, your name and email are not included, and you can withdraw permission at any time in Settings.
- To show ads (if enabled) and process subscription payments (if enabled), via Google AdMob and Google Play Billing / RevenueCat.

4. THIRD-PARTY SERVICES WE USE
- Supabase (database, authentication, file storage) — data is stored on Supabase's infrastructure.
- Google Gemini API (AI features) — only invoked when you use an AI feature.
- Open Food Facts (public food database) — only your search query is sent.
- Google AdMob (advertising) — if ads are enabled in the app.
- RevenueCat / Google Play Billing (subscriptions) — if subscriptions are enabled in the app.

We do not sell your personal data to third parties.

5. DATA RETENTION
Your data is retained as long as your account exists. You can permanently delete your account and all associated data at any time from Settings > Delete Account. This action is immediate and irreversible.

6. YOUR RIGHTS
Depending on your location, you may have rights to access, correct, export, or delete your data. You can exercise deletion directly in the app; for other requests, contact us at the address above.

7. CHILDREN
GainStack is intended for adults aged 18 and over and is not directed at anyone younger. We do not knowingly collect data from anyone under 18; if you believe a minor has created an account, contact us and we will delete it.

8. SECURITY
We use industry-standard measures (encrypted transport, row-level security on our database) to protect your data, but no method of transmission or storage is 100% secure.

9. CHANGES TO THIS POLICY
We may update this policy from time to time. Material changes will be reflected by updating the "Last updated" date above.

10. CONTACT
Questions about this policy: $supportEmail
''';

const _trContent = '''
GİZLİLİK POLİTİKASI

GainStack
SilverOak Technologies tarafından işletilmektedir
Son güncelleme: $_lastUpdated

Bu Gizlilik Politikası, GainStack ("Uygulama") tarafından hangi verilerin toplandığını, nasıl kullanıldığını ve sahip olduğunuz seçenekleri açıklar.

1. BİZ KİMİZ
GainStack, SilverOak Technologies ("biz") tarafından geliştirilmekte ve işletilmektedir. İletişim: $supportEmail

2. TOPLADIĞIMIZ VERİLER
- Hesap verileri: e-posta adresi ve kimlik doğrulama bilgileri, backend sağlayıcımız Supabase üzerinden işlenir.
- Sağladığınız profil verileri: ad, yaş, boy, kilo, fitness seviyesi, hedefler.
- Aktivite verileri: antrenman oturumları, kaydedilen set/tekrar/ağırlık bilgileri, beslenme girişleri, vücut ölçüm geçmişi, kilo geçmişi.
- AI özellik girdisi: AI ile öğün kaydı için yazdığınız metin veya seçtiğiniz öğün fotoğrafları, AI koça gönderdiğiniz mesajlar (sohbetiniz kaybolmasın diye hesabınızla saklanır) ve AI antrenman programı ile haftalık değerlendirme için gönderilen profil/ilerleme verileri — yalnızca bu özellikleri kullandığınızda.
- Cihaz/teknik veriler: uygulamanın çalışması için gereken standart mobil işletim sistemi ve ağ bilgileri.

3. VERİLERİNİZİ NASIL KULLANIYORUZ
- Hesabınızı oluşturmak, sürdürmek ve verilerinizi cihazlar arasında senkronize etmek için.
- Antrenman programlarınızı, beslenme hedeflerinizi ve ilerleme grafiklerinizi oluşturmak için.
- Opsiyonel AI özelliklerini (antrenman programı, beslenme planı, metinden veya fotoğraftan öğün kaydı, koç sohbeti ve haftalık değerlendirme) Google'ın Gemini API'si üzerinden çalıştırmak için. Bu özellik için gönderdiğiniz içerik — metniniz, fotoğrafınız, sohbet mesajlarınız ve gereken profil ya da ilerleme verileri — işlenmek üzere Google'a gönderilir. Google bu içeriği ve AI'ın yanıtlarını ürünlerini sunmak ve geliştirmek için kullanabilir; içerik hesabınızdan ayrıştırıldıktan sonra insan denetçiler tarafından okunabilir. Lütfen hassas veya gizli bilgi paylaşmayın. Herhangi bir şey gönderilmeden önce izninizi isteriz, adınız ve e-postanız gönderilmez, izninizi Ayarlar'dan istediğiniz zaman geri alabilirsiniz.
- Reklam göstermek (etkinse) ve abonelik ödemelerini işlemek (etkinse), Google AdMob ve Google Play Billing / RevenueCat üzerinden.

4. KULLANDIĞIMIZ ÜÇÜNCÜ TARAF HİZMETLER
- Supabase (veritabanı, kimlik doğrulama, dosya depolama) — verileriniz Supabase altyapısında saklanır.
- Google Gemini API (AI özellikleri) — yalnızca bir AI özelliğini kullandığınızda çağrılır.
- Open Food Facts (herkese açık gıda veritabanı) — yalnızca arama sorgunuz gönderilir.
- Google AdMob (reklam) — uygulamada reklamlar etkinse.
- RevenueCat / Google Play Billing (abonelikler) — uygulamada abonelikler etkinse.

Kişisel verilerinizi üçüncü taraflara satmıyoruz.

5. VERİ SAKLAMA
Verileriniz hesabınız var olduğu sürece saklanır. Hesabınızı ve ilişkili tüm verilerinizi Ayarlar > Hesabı Sil üzerinden istediğiniz zaman kalıcı olarak silebilirsiniz. Bu işlem anında gerçekleşir ve geri alınamaz.

6. HAKLARINIZ
Bulunduğunuz konuma bağlı olarak verilerinize erişme, düzeltme, dışa aktarma veya silme hakkına sahip olabilirsiniz. Silme işlemini doğrudan uygulama üzerinden yapabilirsiniz; diğer talepler için yukarıdaki adresten bizimle iletişime geçin.

7. ÇOCUKLAR
GainStack 18 yaş ve üzeri yetişkinler içindir; daha küçüklere yönelik değildir. 18 yaşından küçüklerden bilerek veri toplamıyoruz; reşit olmayan birinin hesap açtığını düşünüyorsanız bize yazın, hesabı sileriz.

8. GÜVENLİK
Verilerinizi korumak için endüstri standardı önlemler (şifreli iletim, veritabanımızda satır düzeyinde güvenlik) kullanıyoruz, ancak hiçbir iletim veya depolama yöntemi %100 güvenli değildir.

9. BU POLİTİKADAKİ DEĞİŞİKLİKLER
Bu politikayı zaman zaman güncelleyebiliriz. Önemli değişiklikler yukarıdaki "Son güncelleme" tarihine yansıtılacaktır.

10. İLETİŞİM
Bu politikayla ilgili sorularınız için: $supportEmail
''';
