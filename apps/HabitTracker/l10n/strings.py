"""HabitTracker translations: the single source for every language.

Run `python scripts/gen_strings.py HabitTracker` after editing. It writes
Shared/Resources/<lang>.lproj/Localizable.strings (+ .stringsdict for plurals).

Keys are the English text exactly as written in Swift. Interpolated values become
%@ (text) and %lld (whole numbers). Translations may reorder them with %1$@, %2$lld...
"""

LANGS = ["en", "es", "pt-BR", "fr", "de", "ja", "ko", "ar", "tr", "id"]

# key -> {lang: translation}. English defaults to the key itself.
STRINGS = {
    # Today list
    "Today": {"es": "Hoy", "pt-BR": "Hoje", "fr": "Aujourd’hui", "de": "Heute", "ja": "今日", "ko": "오늘", "ar": "اليوم", "tr": "Bugün", "id": "Hari ini"},
    "Add Habit": {"es": "Añadir hábito", "pt-BR": "Adicionar hábito", "fr": "Ajouter une habitude", "de": "Gewohnheit hinzufügen", "ja": "習慣を追加", "ko": "습관 추가", "ar": "إضافة عادة", "tr": "Alışkanlık ekle", "id": "Tambah kebiasaan"},
    "Delete": {"es": "Eliminar", "pt-BR": "Apagar", "fr": "Supprimer", "de": "Löschen", "ja": "削除", "ko": "삭제", "ar": "حذف", "tr": "Sil", "id": "Hapus"},
    "Edit": {"es": "Editar", "pt-BR": "Editar", "fr": "Modifier", "de": "Bearbeiten", "ja": "編集", "ko": "편집", "ar": "تعديل", "tr": "Düzenle", "id": "Edit"},
    "Undo Today": {"es": "Deshacer hoy", "pt-BR": "Desfazer hoje", "fr": "Annuler pour aujourd’hui", "de": "Heute rückgängig", "ja": "今日の記録を取り消す", "ko": "오늘 기록 취소", "ar": "تراجع عن اليوم", "tr": "Bugünü geri al", "id": "Batalkan hari ini"},
    "Mark Done": {"es": "Marcar como hecho", "pt-BR": "Marcar como feito", "fr": "Marquer comme fait", "de": "Als erledigt markieren", "ja": "完了にする", "ko": "완료로 표시", "ar": "تحديد كمنجز", "tr": "Tamamlandı olarak işaretle", "id": "Tandai selesai"},
    "Delete Habit": {"es": "Eliminar hábito", "pt-BR": "Apagar hábito", "fr": "Supprimer l’habitude", "de": "Gewohnheit löschen", "ja": "習慣を削除", "ko": "습관 삭제", "ar": "حذف العادة", "tr": "Alışkanlığı sil", "id": "Hapus kebiasaan"},
    "Cancel": {"es": "Cancelar", "pt-BR": "Cancelar", "fr": "Annuler", "de": "Abbrechen", "ja": "キャンセル", "ko": "취소", "ar": "إلغاء", "tr": "Vazgeç", "id": "Batal"},
    "Delete “%@”?": {"es": "¿Eliminar «%@»?", "pt-BR": "Apagar “%@”?", "fr": "Supprimer « %@ » ?", "de": "„%@“ löschen?", "ja": "「%@」を削除しますか？", "ko": "‘%@’을(를) 삭제할까요?", "ar": "حذف «%@»؟", "tr": "“%@” silinsin mi?", "id": "Hapus “%@”?"},
    "This also deletes its history. This can't be undone.": {
        "es": "También se eliminará su historial. Esta acción no se puede deshacer.",
        "pt-BR": "O histórico também será apagado. Não é possível desfazer.",
        "fr": "Son historique sera aussi supprimé. Cette action est irréversible.",
        "de": "Der Verlauf wird ebenfalls gelöscht. Das kann nicht rückgängig gemacht werden.",
        "ja": "履歴も削除されます。この操作は取り消せません。",
        "ko": "기록도 함께 삭제됩니다. 이 작업은 되돌릴 수 없습니다.",
        "ar": "سيُحذف سجلها أيضًا. لا يمكن التراجع عن ذلك.",
        "tr": "Geçmişi de silinir. Bu işlem geri alınamaz.",
        "id": "Riwayatnya juga akan dihapus. Tindakan ini tidak dapat dibatalkan.",
    },
    "%@ · All done today": {"es": "%@ · Todo hecho hoy", "pt-BR": "%@ · Tudo feito hoje", "fr": "%@ · Tout est fait aujourd’hui", "de": "%@ · Heute alles erledigt", "ja": "%@ · 今日はすべて完了", "ko": "%@ · 오늘 모두 완료", "ar": "%@ · أُنجز كل شيء اليوم", "tr": "%@ · Bugün hepsi tamam", "id": "%@ · Semua selesai hari ini"},
    "%@ · %lld of %lld done": {
        "en": "%1$@ · %2$lld of %3$lld done",
        "es": "%1$@ · %2$lld de %3$lld hechos",
        "pt-BR": "%1$@ · %2$lld de %3$lld feitos",
        "fr": "%1$@ · %2$lld sur %3$lld faits",
        "de": "%1$@ · %2$lld von %3$lld erledigt",
        "ja": "%1$@ · %3$lld件中%2$lld件完了",
        "ko": "%1$@ · %3$lld개 중 %2$lld개 완료",
        "ar": "%1$@ · أُنجز %2$lld من %3$lld",
        "tr": "%1$@ · %2$lld/%3$lld tamamlandı",
        "id": "%1$@ · %2$lld dari %3$lld selesai",
    },
    "Select a Habit": {"es": "Selecciona un hábito", "pt-BR": "Selecione um hábito", "fr": "Sélectionnez une habitude", "de": "Wähle eine Gewohnheit", "ja": "習慣を選択", "ko": "습관을 선택하세요", "ar": "اختر عادة", "tr": "Bir alışkanlık seç", "id": "Pilih kebiasaan"},

    # Empty state
    "No Habits Yet": {"es": "Aún no hay hábitos", "pt-BR": "Nenhum hábito ainda", "fr": "Aucune habitude pour l’instant", "de": "Noch keine Gewohnheiten", "ja": "まだ習慣がありません", "ko": "아직 습관이 없습니다", "ar": "لا توجد عادات بعد", "tr": "Henüz alışkanlık yok", "id": "Belum ada kebiasaan"},
    "Small things, done daily, add up. Add a habit and tick it off each day.": {
        "es": "Las pequeñas cosas de cada día suman. Añade un hábito y márcalo cada día.",
        "pt-BR": "Pequenas coisas feitas todo dia fazem diferença. Adicione um hábito e marque-o diariamente.",
        "fr": "Les petites choses faites chaque jour finissent par compter. Ajoutez une habitude et cochez-la chaque jour.",
        "de": "Kleine Dinge, täglich getan, summieren sich. Füge eine Gewohnheit hinzu und hake sie jeden Tag ab.",
        "ja": "毎日の小さな積み重ねが大きな力になります。習慣を追加して、毎日チェックしましょう。",
        "ko": "매일 하는 작은 일이 쌓여 큰 변화가 됩니다. 습관을 추가하고 매일 체크하세요.",
        "ar": "الأشياء الصغيرة التي تُنجز يوميًا تصنع فرقًا. أضف عادة وأشِر إليها كل يوم.",
        "tr": "Her gün yapılan küçük şeyler birikir. Bir alışkanlık ekle ve her gün işaretle.",
        "id": "Hal kecil yang dilakukan setiap hari akan berarti. Tambahkan kebiasaan dan centang setiap hari.",
    },
    "Add Your First Habit": {"es": "Añade tu primer hábito", "pt-BR": "Adicione seu primeiro hábito", "fr": "Ajoutez votre première habitude", "de": "Erste Gewohnheit hinzufügen", "ja": "最初の習慣を追加", "ko": "첫 습관 추가하기", "ar": "أضف عادتك الأولى", "tr": "İlk alışkanlığını ekle", "id": "Tambahkan kebiasaan pertamamu"},

    # Row and check button
    "Start today": {"es": "Empieza hoy", "pt-BR": "Comece hoje", "fr": "Commencez aujourd’hui", "de": "Fang heute an", "ja": "今日から始めよう", "ko": "오늘 시작하세요", "ar": "ابدأ اليوم", "tr": "Bugün başla", "id": "Mulai hari ini"},
    "Mark %@ done": {"es": "Marcar %@ como hecho", "pt-BR": "Marcar %@ como feito", "fr": "Marquer %@ comme fait", "de": "%@ als erledigt markieren", "ja": "%@を完了にする", "ko": "%@ 완료로 표시", "ar": "تحديد %@ كمنجز", "tr": "%@ tamamlandı olarak işaretle", "id": "Tandai %@ selesai"},
    "Done today": {"es": "Hecho hoy", "pt-BR": "Feito hoje", "fr": "Fait aujourd’hui", "de": "Heute erledigt", "ja": "今日は完了", "ko": "오늘 완료", "ar": "أُنجز اليوم", "tr": "Bugün tamamlandı", "id": "Selesai hari ini"},
    "Not done today": {"es": "Sin hacer hoy", "pt-BR": "Não feito hoje", "fr": "Pas encore fait aujourd’hui", "de": "Heute nicht erledigt", "ja": "今日は未完了", "ko": "오늘 미완료", "ar": "لم يُنجز اليوم", "tr": "Bugün tamamlanmadı", "id": "Belum selesai hari ini"},

    # Detail
    "History": {"es": "Historial", "pt-BR": "Histórico", "fr": "Historique", "de": "Verlauf", "ja": "履歴", "ko": "기록", "ar": "السجل", "tr": "Geçmiş", "id": "Riwayat"},
    "Tap a past day to fix a missed check-off.": {
        "es": "Toca un día pasado para corregir una marca olvidada.",
        "pt-BR": "Toque em um dia anterior para corrigir uma marcação esquecida.",
        "fr": "Touchez un jour passé pour corriger un oubli.",
        "de": "Tippe auf einen vergangenen Tag, um ein vergessenes Abhaken nachzuholen.",
        "ja": "過去の日をタップすると、つけ忘れを修正できます。",
        "ko": "지난 날짜를 탭하면 빠뜨린 체크를 수정할 수 있습니다.",
        "ar": "اضغط على يوم سابق لتصحيح علامة فاتتك.",
        "tr": "Unutulan bir işareti düzeltmek için geçmiş bir güne dokun.",
        "id": "Ketuk hari sebelumnya untuk memperbaiki centang yang terlewat.",
    },
    "Current streak": {"es": "Racha actual", "pt-BR": "Sequência atual", "fr": "Série actuelle", "de": "Aktuelle Serie", "ja": "現在の連続記録", "ko": "현재 연속 기록", "ar": "السلسلة الحالية", "tr": "Mevcut seri", "id": "Rentetan saat ini"},
    "Best streak": {"es": "Mejor racha", "pt-BR": "Melhor sequência", "fr": "Meilleure série", "de": "Beste Serie", "ja": "最長連続記録", "ko": "최고 연속 기록", "ar": "أفضل سلسلة", "tr": "En iyi seri", "id": "Rentetan terbaik"},
    "Total days": {"es": "Días en total", "pt-BR": "Total de dias", "fr": "Jours au total", "de": "Tage insgesamt", "ja": "合計日数", "ko": "총 일수", "ar": "إجمالي الأيام", "tr": "Toplam gün", "id": "Total hari"},
    "Done": {"es": "Hecho", "pt-BR": "Feito", "fr": "Fait", "de": "Erledigt", "ja": "完了", "ko": "완료", "ar": "منجز", "tr": "Tamamlandı", "id": "Selesai"},
    "Not done": {"es": "Sin hacer", "pt-BR": "Não feito", "fr": "Pas fait", "de": "Nicht erledigt", "ja": "未完了", "ko": "미완료", "ar": "غير منجز", "tr": "Tamamlanmadı", "id": "Belum selesai"},

    # Editor
    "Name": {"es": "Nombre", "pt-BR": "Nome", "fr": "Nom", "de": "Name", "ja": "名前", "ko": "이름", "ar": "الاسم", "tr": "Ad", "id": "Nama"},
    "Icon": {"es": "Icono", "pt-BR": "Ícone", "fr": "Icône", "de": "Symbol", "ja": "アイコン", "ko": "아이콘", "ar": "الأيقونة", "tr": "Simge", "id": "Ikon"},
    "Color": {"es": "Color", "pt-BR": "Cor", "fr": "Couleur", "de": "Farbe", "ja": "カラー", "ko": "색상", "ar": "اللون", "tr": "Renk", "id": "Warna"},
    "Edit Habit": {"es": "Editar hábito", "pt-BR": "Editar hábito", "fr": "Modifier l’habitude", "de": "Gewohnheit bearbeiten", "ja": "習慣を編集", "ko": "습관 편집", "ar": "تعديل العادة", "tr": "Alışkanlığı düzenle", "id": "Edit kebiasaan"},
    "New Habit": {"es": "Nuevo hábito", "pt-BR": "Novo hábito", "fr": "Nouvelle habitude", "de": "Neue Gewohnheit", "ja": "新しい習慣", "ko": "새 습관", "ar": "عادة جديدة", "tr": "Yeni alışkanlık", "id": "Kebiasaan baru"},
    "Save": {"es": "Guardar", "pt-BR": "Salvar", "fr": "Enregistrer", "de": "Sichern", "ja": "保存", "ko": "저장", "ar": "حفظ", "tr": "Kaydet", "id": "Simpan"},
    "Add": {"es": "Añadir", "pt-BR": "Adicionar", "fr": "Ajouter", "de": "Hinzufügen", "ja": "追加", "ko": "추가", "ar": "إضافة", "tr": "Ekle", "id": "Tambah"},

    # Icon names (VoiceOver)
    "Water": {"es": "Agua", "pt-BR": "Água", "fr": "Eau", "de": "Wasser", "ja": "水", "ko": "물", "ar": "الماء", "tr": "Su", "id": "Air"},
    "Reading": {"es": "Lectura", "pt-BR": "Leitura", "fr": "Lecture", "de": "Lesen", "ja": "読書", "ko": "독서", "ar": "القراءة", "tr": "Okuma", "id": "Membaca"},
    "Walking": {"es": "Caminar", "pt-BR": "Caminhada", "fr": "Marche", "de": "Gehen", "ja": "ウォーキング", "ko": "걷기", "ar": "المشي", "tr": "Yürüyüş", "id": "Jalan kaki"},
    "Running": {"es": "Correr", "pt-BR": "Corrida", "fr": "Course", "de": "Laufen", "ja": "ランニング", "ko": "달리기", "ar": "الجري", "tr": "Koşu", "id": "Lari"},
    "Workout": {"es": "Ejercicio", "pt-BR": "Treino", "fr": "Entraînement", "de": "Training", "ja": "ワークアウト", "ko": "운동", "ar": "التمرين", "tr": "Antrenman", "id": "Olahraga"},
    "Yoga": {"es": "Yoga", "pt-BR": "Ioga", "fr": "Yoga", "de": "Yoga", "ja": "ヨガ", "ko": "요가", "ar": "اليوغا", "tr": "Yoga", "id": "Yoga"},
    "Sleep": {"es": "Sueño", "pt-BR": "Sono", "fr": "Sommeil", "de": "Schlaf", "ja": "睡眠", "ko": "수면", "ar": "النوم", "tr": "Uyku", "id": "Tidur"},
    "Nature": {"es": "Naturaleza", "pt-BR": "Natureza", "fr": "Nature", "de": "Natur", "ja": "自然", "ko": "자연", "ar": "الطبيعة", "tr": "Doğa", "id": "Alam"},
    "Healthy eating": {"es": "Comer sano", "pt-BR": "Alimentação saudável", "fr": "Alimentation saine", "de": "Gesunde Ernährung", "ja": "健康的な食事", "ko": "건강한 식사", "ar": "الأكل الصحي", "tr": "Sağlıklı beslenme", "id": "Makan sehat"},
    "Coffee or tea": {"es": "Café o té", "pt-BR": "Café ou chá", "fr": "Café ou thé", "de": "Kaffee oder Tee", "ja": "コーヒーまたはお茶", "ko": "커피 또는 차", "ar": "القهوة أو الشاي", "tr": "Kahve veya çay", "id": "Kopi atau teh"},
    "Medication": {"es": "Medicación", "pt-BR": "Medicação", "fr": "Médicaments", "de": "Medikamente", "ja": "服薬", "ko": "복약", "ar": "الدواء", "tr": "İlaç", "id": "Obat"},
    "Writing": {"es": "Escritura", "pt-BR": "Escrita", "fr": "Écriture", "de": "Schreiben", "ja": "書くこと", "ko": "글쓰기", "ar": "الكتابة", "tr": "Yazma", "id": "Menulis"},
    "Music": {"es": "Música", "pt-BR": "Música", "fr": "Musique", "de": "Musik", "ja": "音楽", "ko": "음악", "ar": "الموسيقى", "tr": "Müzik", "id": "Musik"},
    "Learning": {"es": "Aprendizaje", "pt-BR": "Aprendizado", "fr": "Apprentissage", "de": "Lernen", "ja": "学習", "ko": "학습", "ar": "التعلّم", "tr": "Öğrenme", "id": "Belajar"},
    "Saving money": {"es": "Ahorrar", "pt-BR": "Economizar", "fr": "Épargne", "de": "Sparen", "ja": "貯金", "ko": "저축", "ar": "الادخار", "tr": "Para biriktirme", "id": "Menabung"},
    "Self-care": {"es": "Autocuidado", "pt-BR": "Autocuidado", "fr": "Prendre soin de soi", "de": "Selbstfürsorge", "ja": "セルフケア", "ko": "셀프케어", "ar": "العناية بالنفس", "tr": "Öz bakım", "id": "Perawatan diri"},

    # Color names (VoiceOver)
    "Blue": {"es": "Azul", "pt-BR": "Azul", "fr": "Bleu", "de": "Blau", "ja": "青", "ko": "파란색", "ar": "أزرق", "tr": "Mavi", "id": "Biru"},
    "Green": {"es": "Verde", "pt-BR": "Verde", "fr": "Vert", "de": "Grün", "ja": "緑", "ko": "초록색", "ar": "أخضر", "tr": "Yeşil", "id": "Hijau"},
    "Orange": {"es": "Naranja", "pt-BR": "Laranja", "fr": "Orange", "de": "Orange", "ja": "オレンジ", "ko": "주황색", "ar": "برتقالي", "tr": "Turuncu", "id": "Oranye"},
    "Red": {"es": "Rojo", "pt-BR": "Vermelho", "fr": "Rouge", "de": "Rot", "ja": "赤", "ko": "빨간색", "ar": "أحمر", "tr": "Kırmızı", "id": "Merah"},
    "Pink": {"es": "Rosa", "pt-BR": "Rosa", "fr": "Rose", "de": "Pink", "ja": "ピンク", "ko": "분홍색", "ar": "وردي", "tr": "Pembe", "id": "Merah muda"},
    "Purple": {"es": "Morado", "pt-BR": "Roxo", "fr": "Violet", "de": "Lila", "ja": "紫", "ko": "보라색", "ar": "بنفسجي", "tr": "Mor", "id": "Ungu"},
    "Indigo": {"es": "Índigo", "pt-BR": "Índigo", "fr": "Indigo", "de": "Indigo", "ja": "インディゴ", "ko": "남색", "ar": "نيلي", "tr": "Çivit", "id": "Nila"},
    "Teal": {"es": "Verde azulado", "pt-BR": "Verde-azulado", "fr": "Bleu canard", "de": "Blaugrün", "ja": "ティール", "ko": "청록색", "ar": "أزرق مخضر", "tr": "Camgöbeği", "id": "Hijau kebiruan"},
}

# Plural keys -> {lang: {category: text}}. Categories follow Unicode CLDR rules:
# Arabic uses zero/one/two/few/many/other; Japanese, Korean, Turkish, Indonesian only "other".
PLURALS = {
    "%lld days": {
        "en": {"one": "%lld day", "other": "%lld days"},
        "es": {"one": "%lld día", "other": "%lld días"},
        "pt-BR": {"one": "%lld dia", "other": "%lld dias"},
        "fr": {"one": "%lld jour", "other": "%lld jours"},
        "de": {"one": "%lld Tag", "other": "%lld Tage"},
        "ja": {"other": "%lld日"},
        "ko": {"other": "%lld일"},
        "ar": {
            "zero": "%lld يوم",
            "one": "يوم واحد",
            "two": "يومان",
            "few": "%lld أيام",
            "many": "%lld يومًا",
            "other": "%lld يوم",
        },
        "tr": {"other": "%lld gün"},
        "id": {"other": "%lld hari"},
    },
}
