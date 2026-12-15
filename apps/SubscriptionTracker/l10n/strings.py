"""SubscriptionTracker translations: the single source for every language.

Run `python scripts/gen_strings.py SubscriptionTracker` after editing.

Keys are the English text exactly as written in Swift (%@ = text, %lld = whole number).
A key may differ from its English text (give an "en" entry), e.g. "Cancelled Subscriptions" → "Cancelled".
Plural keys must contain exactly one %lld and nothing else.
"""

LANGS = ["en", "es", "pt-BR", "fr", "de", "ja", "ko", "ar", "tr", "id"]
_ORDER = ["es", "pt-BR", "fr", "de", "ja", "ko", "ar", "tr", "id"]


def t(*values, en=None):
    """Translations in the order es, pt-BR, fr, de, ja, ko, ar, tr, id."""
    assert len(values) == len(_ORDER), values
    result = dict(zip(_ORDER, values))
    if en is not None:
        result["en"] = en
    return result


STRINGS = {
    # List and navigation
    "Upcoming": t("Próximas", "Próximas", "À venir", "Demnächst", "今後の更新", "다가오는 결제", "القادمة", "Yaklaşanlar", "Mendatang"),
    "Add Subscription": t("Añadir suscripción", "Adicionar assinatura", "Ajouter un abonnement", "Abo hinzufügen", "サブスクを追加", "구독 추가", "إضافة اشتراك", "Abonelik ekle", "Tambah langganan"),
    "Select a Subscription": t("Selecciona una suscripción", "Selecione uma assinatura", "Sélectionnez un abonnement", "Wähle ein Abo", "サブスクを選択", "구독을 선택하세요", "اختر اشتراكًا", "Bir abonelik seç", "Pilih langganan"),
    "Next 7 Days": t("Próximos 7 días", "Próximos 7 dias", "7 prochains jours", "Nächste 7 Tage", "今後7日間", "향후 7일", "الأيام السبعة القادمة", "Önümüzdeki 7 gün", "7 hari ke depan"),
    "Later": t("Más adelante", "Mais tarde", "Plus tard", "Später", "それ以降", "이후", "لاحقًا", "Daha sonra", "Nanti"),
    "Cancelled Subscriptions": t("Canceladas", "Canceladas", "Résiliés", "Gekündigt", "解約済み", "해지됨", "الملغاة", "İptal edilenler", "Dibatalkan", en="Cancelled"),
    "Cancelled": t("Cancelada", "Cancelada", "Résilié", "Gekündigt", "解約済み", "해지됨", "ملغى", "İptal edildi", "Dibatalkan"),
    "Delete": t("Eliminar", "Apagar", "Supprimer", "Löschen", "削除", "삭제", "حذف", "Sil", "Hapus"),
    "Edit": t("Editar", "Editar", "Modifier", "Bearbeiten", "編集", "편집", "تعديل", "Düzenle", "Edit"),
    "Resume": t("Reanudar", "Retomar", "Reprendre", "Fortsetzen", "再開", "다시 시작", "استئناف", "Devam ettir", "Lanjutkan"),
    "Mark as Cancelled": t("Marcar como cancelada", "Marcar como cancelada", "Marquer comme résilié", "Als gekündigt markieren", "解約済みにする", "해지됨으로 표시", "تحديد كملغى", "İptal edildi olarak işaretle", "Tandai dibatalkan"),
    "Delete Subscription": t("Eliminar suscripción", "Apagar assinatura", "Supprimer l’abonnement", "Abo löschen", "サブスクを削除", "구독 삭제", "حذف الاشتراك", "Aboneliği sil", "Hapus langganan"),
    "Cancel": t("Cancelar", "Cancelar", "Annuler", "Abbrechen", "キャンセル", "취소", "إلغاء", "Vazgeç", "Batal"),
    "Delete “%@”?": t("¿Eliminar «%@»?", "Apagar “%@”?", "Supprimer « %@ » ?", "„%@“ löschen?", "「%@」を削除しますか？", "‘%@’을(를) 삭제할까요?", "حذف «%@»؟", "“%@” silinsin mi?", "Hapus “%@”?"),
    "Its charge history is deleted too. This can't be undone.": t(
        "También se eliminará su historial de cobros. Esta acción no se puede deshacer.",
        "O histórico de cobranças também será apagado. Não é possível desfazer.",
        "Son historique de paiements sera aussi supprimé. Cette action est irréversible.",
        "Der Zahlungsverlauf wird ebenfalls gelöscht. Das kann nicht rückgängig gemacht werden.",
        "請求履歴も削除されます。この操作は取り消せません。",
        "결제 기록도 함께 삭제됩니다. 이 작업은 되돌릴 수 없습니다.",
        "سيُحذف سجل الدفعات أيضًا. لا يمكن التراجع عن ذلك.",
        "Ödeme geçmişi de silinir. Bu işlem geri alınamaz.",
        "Riwayat tagihannya juga akan dihapus. Tindakan ini tidak dapat dibatalkan.",
    ),

    # Totals
    "No active subscriptions": t("No hay suscripciones activas", "Nenhuma assinatura ativa", "Aucun abonnement actif", "Keine aktiven Abos", "有効なサブスクはありません", "활성 구독 없음", "لا توجد اشتراكات نشطة", "Etkin abonelik yok", "Tidak ada langganan aktif"),
    "Saving %@ a month": t("Ahorras %@ al mes", "Economizando %@ por mês", "%@ économisés par mois", "%@ pro Monat gespart", "毎月%@を節約中", "매달 %@ 절약 중", "توفّر %@ شهريًا", "Ayda %@ tasarruf", "Hemat %@ per bulan"),
    "Per month": t("Al mes", "Por mês", "Par mois", "Pro Monat", "月額", "월", "شهريًا", "Aylık", "Per bulan"),
    "Per year": t("Al año", "Por ano", "Par an", "Pro Jahr", "年額", "연", "سنويًا", "Yıllık", "Per tahun"),
    "Free Trial": t("Prueba gratis", "Teste grátis", "Essai gratuit", "Gratis-Test", "無料体験", "무료 체험", "تجربة مجانية", "Ücretsiz deneme", "Uji coba gratis"),

    # Empty state
    "No Subscriptions Yet": t("Aún no hay suscripciones", "Nenhuma assinatura ainda", "Aucun abonnement pour l’instant", "Noch keine Abos", "まだサブスクがありません", "아직 구독이 없습니다", "لا توجد اشتراكات بعد", "Henüz abonelik yok", "Belum ada langganan"),
    "Add what you pay for and see what renews next, so you can cancel before you're charged.": t(
        "Añade lo que pagas y mira qué se renueva pronto, para cancelar antes de que te cobren.",
        "Adicione o que você paga e veja o que renova em seguida, para cancelar antes da cobrança.",
        "Ajoutez ce que vous payez et voyez ce qui se renouvelle bientôt, pour résilier avant d’être prélevé.",
        "Füge hinzu, wofür du zahlst, und sieh, was sich als Nächstes verlängert – so kannst du kündigen, bevor abgebucht wird.",
        "支払っているサービスを追加すると、次に更新されるものがわかり、請求前に解約できます。",
        "결제 중인 항목을 추가하면 다음 갱신을 확인하고 청구되기 전에 해지할 수 있습니다.",
        "أضف ما تدفع مقابله واعرف ما سيتجدد قريبًا، لتلغيه قبل أن يُخصم منك.",
        "Ödediklerini ekle, sıradaki yenilemeleri gör ve ücret alınmadan iptal et.",
        "Tambahkan yang kamu bayar dan lihat yang akan diperpanjang, agar bisa dibatalkan sebelum ditagih.",
    ),
    "Add Your First Subscription": t("Añade tu primera suscripción", "Adicione sua primeira assinatura", "Ajoutez votre premier abonnement", "Erstes Abo hinzufügen", "最初のサブスクを追加", "첫 구독 추가하기", "أضف اشتراكك الأول", "İlk aboneliğini ekle", "Tambahkan langganan pertamamu"),

    # Price lines
    "%@ / week": t("%@ / semana", "%@ / semana", "%@ / semaine", "%@ / Woche", "%@ / 週", "%@ / 주", "%@ / أسبوع", "%@ / hafta", "%@ / minggu"),
    "%@ / month": t("%@ / mes", "%@ / mês", "%@ / mois", "%@ / Monat", "%@ / 月", "%@ / 월", "%@ / شهر", "%@ / ay", "%@ / bulan"),
    "%@ / year": t("%@ / año", "%@ / ano", "%@ / an", "%@ / Jahr", "%@ / 年", "%@ / 년", "%@ / سنة", "%@ / yıl", "%@ / tahun"),
    "%@ / %@": t(*(["%@ / %@"] * 9)),
    "Trial, then %@": t("Prueba, luego %@", "Teste, depois %@", "Essai, puis %@", "Test, dann %@", "無料体験後 %@", "체험 후 %@", "تجربة، ثم %@", "Deneme, sonra %@", "Uji coba, lalu %@"),

    # Renewal text
    "Today": t("Hoy", "Hoje", "Aujourd’hui", "Heute", "今日", "오늘", "اليوم", "Bugün", "Hari ini"),
    "Tomorrow": t("Mañana", "Amanhã", "Demain", "Morgen", "明日", "내일", "غدًا", "Yarın", "Besok"),
    "Trial ends today": t("La prueba termina hoy", "O teste termina hoje", "L’essai se termine aujourd’hui", "Test endet heute", "体験は今日終了", "체험이 오늘 종료", "تنتهي التجربة اليوم", "Deneme bugün bitiyor", "Uji coba berakhir hari ini"),
    "Trial ends tomorrow": t("La prueba termina mañana", "O teste termina amanhã", "L’essai se termine demain", "Test endet morgen", "体験は明日終了", "체험이 내일 종료", "تنتهي التجربة غدًا", "Deneme yarın bitiyor", "Uji coba berakhir besok"),
    "Trial ends %@": t("La prueba termina el %@", "O teste termina em %@", "L’essai se termine le %@", "Test endet am %@", "体験は%@に終了", "체험 종료일 %@", "تنتهي التجربة في %@", "Deneme %@ tarihinde bitiyor", "Uji coba berakhir %@"),
    "Renews today": t("Se renueva hoy", "Renova hoje", "Renouvellement aujourd’hui", "Verlängert sich heute", "今日更新", "오늘 갱신", "يتجدد اليوم", "Bugün yenileniyor", "Diperpanjang hari ini"),
    "Renews tomorrow": t("Se renueva mañana", "Renova amanhã", "Renouvellement demain", "Verlängert sich morgen", "明日更新", "내일 갱신", "يتجدد غدًا", "Yarın yenileniyor", "Diperpanjang besok"),
    "Renews %@": t("Se renueva el %@", "Renova em %@", "Renouvellement le %@", "Verlängert sich am %@", "%@に更新", "%@ 갱신", "يتجدد في %@", "%@ tarihinde yenileniyor", "Diperpanjang %@"),

    # Detail
    "Price": t("Precio", "Preço", "Prix", "Preis", "料金", "가격", "السعر", "Fiyat", "Harga"),
    "Paid so far": t("Pagado hasta ahora", "Pago até agora", "Payé jusqu’ici", "Bisher bezahlt", "これまでの支払い", "지금까지 결제", "المدفوع حتى الآن", "Şu ana kadar ödenen", "Dibayar sejauh ini"),
    "Cost": t("Coste", "Custo", "Coût", "Kosten", "費用", "비용", "التكلفة", "Maliyet", "Biaya"),
    "Estimated from the first payment date.": t(
        "Calculado a partir de la fecha del primer pago.",
        "Estimado a partir da data do primeiro pagamento.",
        "Estimé à partir de la date du premier paiement.",
        "Geschätzt ab dem Datum der ersten Zahlung.",
        "初回支払日からの推定です。",
        "첫 결제일 기준 추정치입니다.",
        "تقدير بناءً على تاريخ الدفعة الأولى.",
        "İlk ödeme tarihine göre tahmindir.",
        "Perkiraan dari tanggal pembayaran pertama.",
    ),
    "Next Charges": t("Próximos cobros", "Próximas cobranças", "Prochains paiements", "Nächste Abbuchungen", "今後の請求", "다음 결제", "الدفعات القادمة", "Sonraki ödemeler", "Tagihan berikutnya"),
    "Recent Charges": t("Cobros recientes", "Cobranças recentes", "Paiements récents", "Letzte Abbuchungen", "最近の請求", "최근 결제", "الدفعات الأخيرة", "Son ödemeler", "Tagihan terakhir"),
    "No charges yet": t("Aún no hay cobros", "Nenhuma cobrança ainda", "Aucun paiement pour l’instant", "Noch keine Abbuchungen", "まだ請求はありません", "아직 결제 없음", "لا توجد دفعات بعد", "Henüz ödeme yok", "Belum ada tagihan"),
    "Resume Subscription": t("Reanudar suscripción", "Retomar assinatura", "Reprendre l’abonnement", "Abo fortsetzen", "サブスクを再開", "구독 다시 시작", "استئناف الاشتراك", "Aboneliği devam ettir", "Lanjutkan langganan"),
    "No more charges": t("Sin más cobros", "Sem mais cobranças", "Plus de paiements", "Keine weiteren Abbuchungen", "今後の請求なし", "더 이상 결제 없음", "لا مزيد من الدفعات", "Başka ödeme yok", "Tidak ada tagihan lagi"),
    "First charge after trial": t("Primer cobro tras la prueba", "Primeira cobrança após o teste", "Premier paiement après l’essai", "Erste Abbuchung nach dem Test", "体験終了後の初回請求", "체험 후 첫 결제", "أول دفعة بعد التجربة", "Denemeden sonraki ilk ödeme", "Tagihan pertama setelah uji coba"),

    # Editor
    "Name": t("Nombre", "Nome", "Nom", "Name", "名前", "이름", "الاسم", "Ad", "Nama"),
    "Icon": t("Icono", "Ícone", "Icône", "Symbol", "アイコン", "아이콘", "الأيقونة", "Simge", "Ikon"),
    "Color": t("Color", "Cor", "Couleur", "Farbe", "カラー", "색상", "اللون", "Renk", "Warna"),
    "Save": t("Guardar", "Salvar", "Enregistrer", "Sichern", "保存", "저장", "حفظ", "Kaydet", "Simpan"),
    "Add": t("Añadir", "Adicionar", "Ajouter", "Hinzufügen", "追加", "추가", "إضافة", "Ekle", "Tambah"),
    "Active": t("Activa", "Ativa", "Actif", "Aktiv", "有効", "활성", "نشط", "Etkin", "Aktif"),
    "Turn this off after you cancel with the provider. It moves to Cancelled and leaves the totals.": t(
        "Desactívalo cuando canceles con el proveedor. Pasará a Canceladas y dejará de contar en los totales.",
        "Desative depois de cancelar com o fornecedor. Ela vai para Canceladas e sai dos totais.",
        "Désactivez-le après avoir résilié auprès du fournisseur. Il passe dans Résiliés et sort des totaux.",
        "Schalte das aus, wenn du beim Anbieter gekündigt hast. Es wandert zu „Gekündigt“ und zählt nicht mehr zu den Summen.",
        "提供元で解約したらオフにしてください。解約済みに移動し、合計から外れます。",
        "제공업체에서 해지한 후 끄세요. 해지됨으로 이동하고 합계에서 제외됩니다.",
        "أوقف هذا بعد الإلغاء لدى مزوّد الخدمة. سينتقل إلى الملغاة ويُستبعد من الإجماليات.",
        "Sağlayıcıdan iptal ettikten sonra bunu kapat. İptal edilenlere taşınır ve toplamlardan çıkar.",
        "Matikan setelah kamu membatalkan di penyedia. Langganan pindah ke Dibatalkan dan tidak dihitung di total.",
    ),
    "Icon and Color": t("Icono y color", "Ícone e cor", "Icône et couleur", "Symbol und Farbe", "アイコンとカラー", "아이콘 및 색상", "الأيقونة واللون", "Simge ve renk", "Ikon dan warna"),
    "Done": t("Listo", "OK", "OK", "Fertig", "完了", "완료", "تم", "Bitti", "Selesai"),
    "Edit Subscription": t("Editar suscripción", "Editar assinatura", "Modifier l’abonnement", "Abo bearbeiten", "サブスクを編集", "구독 편집", "تعديل الاشتراك", "Aboneliği düzenle", "Edit langganan"),
    "New Subscription": t("Nueva suscripción", "Nova assinatura", "Nouvel abonnement", "Neues Abo", "新しいサブスク", "새 구독", "اشتراك جديد", "Yeni abonelik", "Langganan baru"),
    "Currency": t("Moneda", "Moeda", "Devise", "Währung", "通貨", "통화", "العملة", "Para birimi", "Mata uang"),
    "Enter a valid price above zero.": t("Introduce un precio válido mayor que cero.", "Digite um preço válido maior que zero.", "Saisissez un prix valide supérieur à zéro.", "Gib einen gültigen Preis über null ein.", "0より大きい有効な金額を入力してください。", "0보다 큰 올바른 가격을 입력하세요.", "أدخل سعرًا صالحًا أكبر من صفر.", "Sıfırdan büyük geçerli bir fiyat gir.", "Masukkan harga yang valid di atas nol."),
    "Repeats": t("Se repite", "Repete", "Récurrence", "Wiederholung", "繰り返し", "반복", "التكرار", "Tekrar", "Berulang"),
    "Week": t("Semana", "Semana", "Semaine", "Woche", "週", "주", "أسبوع", "Hafta", "Minggu"),
    "Month": t("Mes", "Mês", "Mois", "Monat", "月", "월", "شهر", "Ay", "Bulan"),
    "Year": t("Año", "Ano", "Année", "Jahr", "年", "년", "سنة", "Yıl", "Tahun"),
    "Free trial": t("Prueba gratis", "Teste grátis", "Essai gratuit", "Gratis-Test", "無料体験", "무료 체험", "تجربة مجانية", "Ücretsiz deneme", "Uji coba gratis"),
    "Trial ends": t("Fin de la prueba", "Fim do teste", "Fin de l’essai", "Test endet", "体験終了日", "체험 종료", "نهاية التجربة", "Deneme bitişi", "Uji coba berakhir"),
    "First payment": t("Primer pago", "Primeiro pagamento", "Premier paiement", "Erste Zahlung", "初回支払日", "첫 결제", "الدفعة الأولى", "İlk ödeme", "Pembayaran pertama"),
    "Billing": t("Facturación", "Cobrança", "Facturation", "Abrechnung", "請求", "청구", "الفوترة", "Faturalama", "Penagihan"),
    "First charge on %@. Cancel before then to pay nothing.": t(
        "Primer cobro el %@. Cancela antes para no pagar nada.",
        "Primeira cobrança em %@. Cancele antes para não pagar nada.",
        "Premier paiement le %@. Résiliez avant pour ne rien payer.",
        "Erste Abbuchung am %@. Kündige vorher, um nichts zu zahlen.",
        "初回請求は%@です。それまでに解約すれば支払いは不要です。",
        "첫 결제일은 %@입니다. 그 전에 해지하면 비용이 들지 않습니다.",
        "أول دفعة في %@. ألغِ قبل ذلك كي لا تدفع شيئًا.",
        "İlk ödeme %@. Hiç ödememek için öncesinde iptal et.",
        "Tagihan pertama pada %@. Batalkan sebelumnya agar tidak membayar apa pun.",
    ),
    "Next charge: %@": t("Próximo cobro: %@", "Próxima cobrança: %@", "Prochain paiement : %@", "Nächste Abbuchung: %@", "次回請求：%@", "다음 결제: %@", "الدفعة التالية: %@", "Sonraki ödeme: %@", "Tagihan berikutnya: %@"),

    # Currency picker
    "Search": t("Buscar", "Buscar", "Rechercher", "Suchen", "検索", "검색", "بحث", "Ara", "Cari"),
    "Suggested": t("Sugeridas", "Sugeridas", "Suggestions", "Vorschläge", "おすすめ", "추천", "مقترحة", "Önerilenler", "Disarankan"),
    "No currencies found": t("No se encontraron monedas", "Nenhuma moeda encontrada", "Aucune devise trouvée", "Keine Währungen gefunden", "通貨が見つかりません", "통화를 찾을 수 없음", "لم يُعثر على عملات", "Para birimi bulunamadı", "Mata uang tidak ditemukan"),
    "All Currencies": t("Todas las monedas", "Todas as moedas", "Toutes les devises", "Alle Währungen", "すべての通貨", "모든 통화", "كل العملات", "Tüm para birimleri", "Semua mata uang"),
    "Results": t("Resultados", "Resultados", "Résultats", "Ergebnisse", "結果", "결과", "النتائج", "Sonuçlar", "Hasil"),

    # Icon names (VoiceOver)
    "TV and streaming": t("TV y streaming", "TV e streaming", "TV et streaming", "TV und Streaming", "テレビ・動画配信", "TV 및 스트리밍", "التلفاز والبث", "TV ve yayın", "TV dan streaming"),
    "Video": t("Vídeo", "Vídeo", "Vidéo", "Video", "動画", "동영상", "فيديو", "Video", "Video"),
    "Music": t("Música", "Música", "Musique", "Musik", "音楽", "음악", "الموسيقى", "Müzik", "Musik"),
    "Podcasts and audiobooks": t("Pódcasts y audiolibros", "Podcasts e audiolivros", "Podcasts et livres audio", "Podcasts und Hörbücher", "ポッドキャスト・オーディオブック", "팟캐스트 및 오디오북", "البودكاست والكتب الصوتية", "Podcast ve sesli kitap", "Podcast dan buku audio"),
    "Books": t("Libros", "Livros", "Livres", "Bücher", "本", "도서", "الكتب", "Kitaplar", "Buku"),
    "News": t("Noticias", "Notícias", "Actualités", "Nachrichten", "ニュース", "뉴스", "الأخبار", "Haberler", "Berita"),
    "Games": t("Juegos", "Jogos", "Jeux", "Spiele", "ゲーム", "게임", "الألعاب", "Oyunlar", "Game"),
    "Cloud storage": t("Almacenamiento en la nube", "Armazenamento em nuvem", "Stockage cloud", "Cloud-Speicher", "クラウドストレージ", "클라우드 저장공간", "التخزين السحابي", "Bulut depolama", "Penyimpanan cloud"),
    "Software": t("Software", "Software", "Logiciels", "Software", "ソフトウェア", "소프트웨어", "البرامج", "Yazılım", "Perangkat lunak"),
    "AI tools": t("Herramientas de IA", "Ferramentas de IA", "Outils d’IA", "KI-Tools", "AIツール", "AI 도구", "أدوات الذكاء الاصطناعي", "Yapay zekâ araçları", "Alat AI"),
    "VPN and security": t("VPN y seguridad", "VPN e segurança", "VPN et sécurité", "VPN und Sicherheit", "VPN・セキュリティ", "VPN 및 보안", "الشبكة الخاصة والأمان", "VPN ve güvenlik", "VPN dan keamanan"),
    "Phone plan": t("Plan de móvil", "Plano de celular", "Forfait mobile", "Handyvertrag", "携帯プラン", "휴대폰 요금제", "باقة الهاتف", "Telefon tarifesi", "Paket ponsel"),
    "Internet": t("Internet", "Internet", "Internet", "Internet", "インターネット", "인터넷", "الإنترنت", "İnternet", "Internet"),
    "Utilities": t("Suministros", "Contas de consumo", "Énergie et eau", "Nebenkosten", "光熱費", "공과금", "المرافق", "Faturalar", "Utilitas"),
    "Home and rent": t("Hogar y alquiler", "Casa e aluguel", "Logement et loyer", "Wohnen und Miete", "住居・家賃", "주거 및 월세", "السكن والإيجار", "Ev ve kira", "Rumah dan sewa"),
    "Insurance": t("Seguros", "Seguros", "Assurance", "Versicherung", "保険", "보험", "التأمين", "Sigorta", "Asuransi"),
    "Gym and fitness": t("Gimnasio y fitness", "Academia e fitness", "Salle de sport", "Fitnessstudio", "ジム・フィットネス", "헬스 및 피트니스", "النادي الرياضي واللياقة", "Spor salonu ve fitness", "Gym dan kebugaran"),
    "Health": t("Salud", "Saúde", "Santé", "Gesundheit", "健康", "건강", "الصحة", "Sağlık", "Kesehatan"),
    "Education": t("Educación", "Educação", "Éducation", "Bildung", "教育", "교육", "التعليم", "Eğitim", "Pendidikan"),
    "Food delivery": t("Comida a domicilio", "Delivery de comida", "Livraison de repas", "Essenslieferung", "フードデリバリー", "음식 배달", "توصيل الطعام", "Yemek siparişi", "Pesan antar makanan"),
    "Shopping": t("Compras", "Compras", "Achats", "Shopping", "ショッピング", "쇼핑", "التسوق", "Alışveriş", "Belanja"),
    "Transport": t("Transporte", "Transporte", "Transports", "Verkehr", "交通", "교통", "المواصلات", "Ulaşım", "Transportasi"),
    "Pets": t("Mascotas", "Pets", "Animaux", "Haustiere", "ペット", "반려동물", "الحيوانات الأليفة", "Evcil hayvanlar", "Hewan peliharaan"),
    "Other": t("Otros", "Outros", "Autre", "Sonstiges", "その他", "기타", "أخرى", "Diğer", "Lainnya"),

    # Color names (VoiceOver)
    "Blue": t("Azul", "Azul", "Bleu", "Blau", "青", "파란색", "أزرق", "Mavi", "Biru"),
    "Green": t("Verde", "Verde", "Vert", "Grün", "緑", "초록색", "أخضر", "Yeşil", "Hijau"),
    "Orange": t("Naranja", "Laranja", "Orange", "Orange", "オレンジ", "주황색", "برتقالي", "Turuncu", "Oranye"),
    "Red": t("Rojo", "Vermelho", "Rouge", "Rot", "赤", "빨간색", "أحمر", "Kırmızı", "Merah"),
    "Pink": t("Rosa", "Rosa", "Rose", "Pink", "ピンク", "분홍색", "وردي", "Pembe", "Merah muda"),
    "Purple": t("Morado", "Roxo", "Violet", "Lila", "紫", "보라색", "بنفسجي", "Mor", "Ungu"),
    "Indigo": t("Índigo", "Índigo", "Indigo", "Indigo", "インディゴ", "남색", "نيلي", "Çivit", "Nila"),
    "Teal": t("Verde azulado", "Verde-azulado", "Bleu canard", "Blaugrün", "ティール", "청록색", "أزرق مخضر", "Camgöbeği", "Hijau kebiruan"),
    "Gray": t("Gris", "Cinza", "Gris", "Grau", "グレー", "회색", "رمادي", "Gri", "Abu-abu"),
    "Brown": t("Marrón", "Marrom", "Marron", "Braun", "茶色", "갈색", "بني", "Kahverengi", "Cokelat"),
}


def _ar(zero, one, two, few, many, other):
    return {"zero": zero, "one": one, "two": two, "few": few, "many": many, "other": other}


def _ar_days(prefix):
    return _ar(
        prefix + "%lld يوم", prefix + "يوم واحد", prefix + "يومين",
        prefix + "%lld أيام", prefix + "%lld يومًا", prefix + "%lld يوم",
    )


PLURALS = {
    "%lld weeks": {
        "en": {"one": "%lld week", "other": "%lld weeks"},
        "es": {"one": "%lld semana", "other": "%lld semanas"},
        "pt-BR": {"one": "%lld semana", "other": "%lld semanas"},
        "fr": {"one": "%lld semaine", "other": "%lld semaines"},
        "de": {"one": "%lld Woche", "other": "%lld Wochen"},
        "ja": {"other": "%lld週間"},
        "ko": {"other": "%lld주"},
        "ar": _ar("%lld أسبوع", "أسبوع", "أسبوعان", "%lld أسابيع", "%lld أسبوعًا", "%lld أسبوع"),
        "tr": {"other": "%lld hafta"},
        "id": {"other": "%lld minggu"},
    },
    "%lld months": {
        "en": {"one": "%lld month", "other": "%lld months"},
        "es": {"one": "%lld mes", "other": "%lld meses"},
        "pt-BR": {"one": "%lld mês", "other": "%lld meses"},
        "fr": {"one": "%lld mois", "other": "%lld mois"},
        "de": {"one": "%lld Monat", "other": "%lld Monate"},
        "ja": {"other": "%lldか月"},
        "ko": {"other": "%lld개월"},
        "ar": _ar("%lld شهر", "شهر", "شهران", "%lld أشهر", "%lld شهرًا", "%lld شهر"),
        "tr": {"other": "%lld ay"},
        "id": {"other": "%lld bulan"},
    },
    "%lld years": {
        "en": {"one": "%lld year", "other": "%lld years"},
        "es": {"one": "%lld año", "other": "%lld años"},
        "pt-BR": {"one": "%lld ano", "other": "%lld anos"},
        "fr": {"one": "%lld an", "other": "%lld ans"},
        "de": {"one": "%lld Jahr", "other": "%lld Jahre"},
        "ja": {"other": "%lld年"},
        "ko": {"other": "%lld년"},
        "ar": _ar("%lld سنة", "سنة", "سنتان", "%lld سنوات", "%lld سنة", "%lld سنة"),
        "tr": {"other": "%lld yıl"},
        "id": {"other": "%lld tahun"},
    },
    "Every %lld weeks": {
        "en": {"one": "Every week", "other": "Every %lld weeks"},
        "es": {"one": "Cada semana", "other": "Cada %lld semanas"},
        "pt-BR": {"one": "Toda semana", "other": "A cada %lld semanas"},
        "fr": {"one": "Chaque semaine", "other": "Toutes les %lld semaines"},
        "de": {"one": "Jede Woche", "other": "Alle %lld Wochen"},
        "ja": {"other": "%lld週間ごと"},
        "ko": {"other": "%lld주마다"},
        "ar": _ar("كل %lld أسبوع", "كل أسبوع", "كل أسبوعين", "كل %lld أسابيع", "كل %lld أسبوعًا", "كل %lld أسبوع"),
        "tr": {"other": "%lld haftada bir"},
        "id": {"other": "Setiap %lld minggu"},
    },
    "Every %lld months": {
        "en": {"one": "Every month", "other": "Every %lld months"},
        "es": {"one": "Cada mes", "other": "Cada %lld meses"},
        "pt-BR": {"one": "Todo mês", "other": "A cada %lld meses"},
        "fr": {"one": "Chaque mois", "other": "Tous les %lld mois"},
        "de": {"one": "Jeden Monat", "other": "Alle %lld Monate"},
        "ja": {"other": "%lldか月ごと"},
        "ko": {"other": "%lld개월마다"},
        "ar": _ar("كل %lld شهر", "كل شهر", "كل شهرين", "كل %lld أشهر", "كل %lld شهرًا", "كل %lld شهر"),
        "tr": {"other": "%lld ayda bir"},
        "id": {"other": "Setiap %lld bulan"},
    },
    "Every %lld years": {
        "en": {"one": "Every year", "other": "Every %lld years"},
        "es": {"one": "Cada año", "other": "Cada %lld años"},
        "pt-BR": {"one": "Todo ano", "other": "A cada %lld anos"},
        "fr": {"one": "Chaque année", "other": "Tous les %lld ans"},
        "de": {"one": "Jedes Jahr", "other": "Alle %lld Jahre"},
        "ja": {"other": "%lld年ごと"},
        "ko": {"other": "%lld년마다"},
        "ar": _ar("كل %lld سنة", "كل سنة", "كل سنتين", "كل %lld سنوات", "كل %lld سنة", "كل %lld سنة"),
        "tr": {"other": "%lld yılda bir"},
        "id": {"other": "Setiap %lld tahun"},
    },
    "In %lld days": {
        "en": {"one": "In %lld day", "other": "In %lld days"},
        "es": {"one": "En %lld día", "other": "En %lld días"},
        "pt-BR": {"one": "Em %lld dia", "other": "Em %lld dias"},
        "fr": {"one": "Dans %lld jour", "other": "Dans %lld jours"},
        "de": {"one": "In %lld Tag", "other": "In %lld Tagen"},
        "ja": {"other": "%lld日後"},
        "ko": {"other": "%lld일 후"},
        "ar": _ar_days("خلال "),
        "tr": {"other": "%lld gün sonra"},
        "id": {"other": "Dalam %lld hari"},
    },
    "Trial ends in %lld days": {
        "en": {"one": "Trial ends in %lld day", "other": "Trial ends in %lld days"},
        "es": {"one": "La prueba termina en %lld día", "other": "La prueba termina en %lld días"},
        "pt-BR": {"one": "O teste termina em %lld dia", "other": "O teste termina em %lld dias"},
        "fr": {"one": "L’essai se termine dans %lld jour", "other": "L’essai se termine dans %lld jours"},
        "de": {"one": "Test endet in %lld Tag", "other": "Test endet in %lld Tagen"},
        "ja": {"other": "体験は%lld日後に終了"},
        "ko": {"other": "체험이 %lld일 후 종료"},
        "ar": _ar_days("تنتهي التجربة خلال "),
        "tr": {"other": "Deneme %lld gün sonra bitiyor"},
        "id": {"other": "Uji coba berakhir dalam %lld hari"},
    },
    "Renews in %lld days": {
        "en": {"one": "Renews in %lld day", "other": "Renews in %lld days"},
        "es": {"one": "Se renueva en %lld día", "other": "Se renueva en %lld días"},
        "pt-BR": {"one": "Renova em %lld dia", "other": "Renova em %lld dias"},
        "fr": {"one": "Renouvellement dans %lld jour", "other": "Renouvellement dans %lld jours"},
        "de": {"one": "Verlängert sich in %lld Tag", "other": "Verlängert sich in %lld Tagen"},
        "ja": {"other": "%lld日後に更新"},
        "ko": {"other": "%lld일 후 갱신"},
        "ar": _ar_days("يتجدد خلال "),
        "tr": {"other": "%lld gün sonra yenileniyor"},
        "id": {"other": "Diperpanjang dalam %lld hari"},
    },
    "%lld charges so far": {
        "en": {"one": "%lld charge so far", "other": "%lld charges so far"},
        "es": {"one": "%lld cobro hasta ahora", "other": "%lld cobros hasta ahora"},
        "pt-BR": {"one": "%lld cobrança até agora", "other": "%lld cobranças até agora"},
        "fr": {"one": "%lld paiement jusqu’ici", "other": "%lld paiements jusqu’ici"},
        "de": {"one": "%lld Abbuchung bisher", "other": "%lld Abbuchungen bisher"},
        "ja": {"other": "これまで%lld回"},
        "ko": {"other": "지금까지 %lld회"},
        "ar": _ar(
            "%lld دفعة حتى الآن", "دفعة واحدة حتى الآن", "دفعتان حتى الآن",
            "%lld دفعات حتى الآن", "%lld دفعة حتى الآن", "%lld دفعة حتى الآن",
        ),
        "tr": {"other": "Şu ana kadar %lld ödeme"},
        "id": {"other": "%lld tagihan sejauh ini"},
    },
}
