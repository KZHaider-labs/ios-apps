"""__APP__ translations: the single source for every language.

Run `python scripts/gen_strings.py __APP__` after editing.
Keys are the English text exactly as written in Swift (%@ = text, %lld = whole number).
A key may differ from its English text (give an "en" entry). Plural keys: exactly one %lld.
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
    # List, detail and editor (rename "Item" to the app's own noun)
    "Items": t("Elementos", "Itens", "Éléments", "Einträge", "項目", "항목", "العناصر", "Öğeler", "Item"),
    "Add Item": t("Añadir elemento", "Adicionar item", "Ajouter un élément", "Eintrag hinzufügen", "項目を追加", "항목 추가", "إضافة عنصر", "Öğe ekle", "Tambah item"),
    "Select an Item": t("Selecciona un elemento", "Selecione um item", "Sélectionnez un élément", "Wähle einen Eintrag", "項目を選択", "항목을 선택하세요", "اختر عنصرًا", "Bir öğe seç", "Pilih item"),
    "No Items Yet": t("Aún no hay elementos", "Nenhum item ainda", "Aucun élément pour l’instant", "Noch keine Einträge", "まだ項目がありません", "아직 항목이 없습니다", "لا توجد عناصر بعد", "Henüz öğe yok", "Belum ada item"),
    "Add your first item to get started.": t("Añade tu primer elemento para empezar.", "Adicione seu primeiro item para começar.", "Ajoutez votre premier élément pour commencer.", "Füge deinen ersten Eintrag hinzu, um loszulegen.", "最初の項目を追加して始めましょう。", "첫 항목을 추가해 시작하세요.", "أضف عنصرك الأول للبدء.", "Başlamak için ilk öğeni ekle.", "Tambahkan item pertamamu untuk mulai."),
    "Add Your First Item": t("Añade tu primer elemento", "Adicione seu primeiro item", "Ajoutez votre premier élément", "Ersten Eintrag hinzufügen", "最初の項目を追加", "첫 항목 추가하기", "أضف عنصرك الأول", "İlk öğeni ekle", "Tambahkan item pertamamu"),
    "New Item": t("Nuevo elemento", "Novo item", "Nouvel élément", "Neuer Eintrag", "新しい項目", "새 항목", "عنصر جديد", "Yeni öğe", "Item baru"),
    "Edit Item": t("Editar elemento", "Editar item", "Modifier l’élément", "Eintrag bearbeiten", "項目を編集", "항목 편집", "تعديل العنصر", "Öğeyi düzenle", "Edit item"),
    "Created": t("Creado", "Criado", "Créé", "Erstellt", "作成日", "생성일", "تاريخ الإنشاء", "Oluşturulma", "Dibuat"),

    # Shared actions
    "Delete": t("Eliminar", "Apagar", "Supprimer", "Löschen", "削除", "삭제", "حذف", "Sil", "Hapus"),
    "Edit": t("Editar", "Editar", "Modifier", "Bearbeiten", "編集", "편집", "تعديل", "Düzenle", "Edit"),
    "Cancel": t("Cancelar", "Cancelar", "Annuler", "Abbrechen", "キャンセル", "취소", "إلغاء", "Vazgeç", "Batal"),
    "Save": t("Guardar", "Salvar", "Enregistrer", "Sichern", "保存", "저장", "حفظ", "Kaydet", "Simpan"),
    "Add": t("Añadir", "Adicionar", "Ajouter", "Hinzufügen", "追加", "추가", "إضافة", "Ekle", "Tambah"),
    "Done": t("Listo", "OK", "OK", "Fertig", "完了", "완료", "تم", "Bitti", "Selesai"),
    "Name": t("Nombre", "Nome", "Nom", "Name", "名前", "이름", "الاسم", "Ad", "Nama"),
    "Delete “%@”?": t("¿Eliminar «%@»?", "Apagar “%@”?", "Supprimer « %@ » ?", "„%@“ löschen?", "「%@」を削除しますか？", "‘%@’을(를) 삭제할까요?", "حذف «%@»؟", "“%@” silinsin mi?", "Hapus “%@”?"),
    "This can't be undone.": t("Esta acción no se puede deshacer.", "Não é possível desfazer.", "Cette action est irréversible.", "Das kann nicht rückgängig gemacht werden.", "この操作は取り消せません。", "이 작업은 되돌릴 수 없습니다.", "لا يمكن التراجع عن ذلك.", "Bu işlem geri alınamaz.", "Tindakan ini tidak dapat dibatalkan."),

    # Icon and color panel
    "Icon and Color": t("Icono y color", "Ícone e cor", "Icône et couleur", "Symbol und Farbe", "アイコンとカラー", "아이콘 및 색상", "الأيقونة واللون", "Simge ve renk", "Ikon dan warna"),
    "Icon": t("Icono", "Ícone", "Icône", "Symbol", "アイコン", "아이콘", "الأيقونة", "Simge", "Ikon"),
    "Color": t("Color", "Cor", "Couleur", "Farbe", "カラー", "색상", "اللون", "Renk", "Warna"),

    # Icon names (VoiceOver); replace with the app's own icons
    "Star": t("Estrella", "Estrela", "Étoile", "Stern", "星", "별", "نجمة", "Yıldız", "Bintang"),
    "Heart": t("Corazón", "Coração", "Cœur", "Herz", "ハート", "하트", "قلب", "Kalp", "Hati"),
    "Bookmark": t("Marcador", "Marcador", "Signet", "Lesezeichen", "ブックマーク", "책갈피", "إشارة مرجعية", "Yer imi", "Penanda"),
    "Flag": t("Bandera", "Bandeira", "Drapeau", "Flagge", "旗", "깃발", "علم", "Bayrak", "Bendera"),
    "Lightning": t("Rayo", "Raio", "Éclair", "Blitz", "稲妻", "번개", "برق", "Şimşek", "Petir"),
    "Leaf": t("Hoja", "Folha", "Feuille", "Blatt", "葉", "잎", "ورقة", "Yaprak", "Daun"),
    "Flame": t("Llama", "Chama", "Flamme", "Flamme", "炎", "불꽃", "لهب", "Alev", "Api"),
    "Moon": t("Luna", "Lua", "Lune", "Mond", "月", "달", "قمر", "Ay", "Bulan"),
    "Sun": t("Sol", "Sol", "Soleil", "Sonne", "太陽", "해", "شمس", "Güneş", "Matahari"),
    "Gift": t("Regalo", "Presente", "Cadeau", "Geschenk", "ギフト", "선물", "هدية", "Hediye", "Hadiah"),
    "Home": t("Casa", "Casa", "Maison", "Zuhause", "家", "집", "المنزل", "Ev", "Rumah"),
    "Work": t("Trabajo", "Trabalho", "Travail", "Arbeit", "仕事", "업무", "العمل", "İş", "Kerja"),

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

PLURALS = {}
