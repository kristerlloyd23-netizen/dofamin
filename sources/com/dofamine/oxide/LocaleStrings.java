package com.dofamine.oxide;

import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
final class LocaleStrings {
    static final String[] NAMES = {"Русский", "English", "中文", "Español", "Українська", "العربية", "Polski", "Français", "Türkçe", "Автоматически / Auto"};
    static final Map<String, String[]> WORDS = new HashMap();

    LocaleStrings() {
    }

    static {
        WORDS.put("Визуалы", new String[]{"视觉", "Visuales", "Візуали", "المرئيات", "Wizualizacje", "Visuels", "Görseller"});
        WORDS.put("Наведение", new String[]{"瞄准", "Apuntado", "Наведення", "التصويب", "Celowanie", "Visée", "Nişan"});
        WORDS.put("Мир", new String[]{"世界", "Mundo", "Світ", "العالم", "Świat", "Monde", "Dünya"});
        WORDS.put("Игрок", new String[]{"玩家", "Jugador", "Гравець", "اللاعب", "Gracz", "Joueur", "Oyuncu"});
        WORDS.put("Настройки", new String[]{"设置", "Ajustes", "Налаштування", "الإعدادات", "Ustawienia", "Paramètres", "Ayarlar"});
        WORDS.put("Конфиги", new String[]{"配置", "Perfiles", "Профілі", "الملفات", "Profile", "Profils", "Profiller"});
        WORDS.put("Снаряжение", new String[]{"装备", "Equipo", "Спорядження", "المعدات", "Wyposażenie", "Équipement", "Ekipman"});
        WORDS.put("Боты", new String[]{"机器人", "Bots", "Боти", "الروبوتات", "Boty", "Bots", "Botlar"});
        WORDS.put("Бот", new String[]{"机器人", "Bot", "Бот", "روبوت", "Bot", "Bot", "Bot"});
        WORDS.put("Стиль", new String[]{"样式", "Estilo", "Стиль", "النمط", "Styl", "Style", "Stil"});
        WORDS.put("Эффекты", new String[]{"效果", "Efectos", "Ефекти", "المؤثرات", "Efekty", "Effets", "Efektler"});
        WORDS.put("Поиск построек", new String[]{"建筑搜索", "Buscar edificios", "Пошук споруд", "البحث عن المباني", "Szukaj budynków", "Recherche de bâtiments", "Yapı arama"});
        WORDS.put("Поиск построек игрока", new String[]{"搜索玩家建筑", "Edificios del jugador", "Споруди гравця", "مباني اللاعب", "Budynki gracza", "Bâtiments du joueur", "Oyuncu yapıları"});
        WORDS.put("Аимбот", new String[]{"自动瞄准", "Aimbot", "Аімбот", "التصويب الآلي", "Aimbot", "Visée auto", "Otomatik nişan"});
        WORDS.put("Обычный аимбот", new String[]{"普通瞄准", "Apuntado normal", "Звичайне наведення", "التصويب العادي", "Zwykłe celowanie", "Visée normale", "Normal nişan"});
        WORDS.put("Тач AIM", new String[]{"触控瞄准", "AIM táctil", "Тач AIM", "تصويب باللمس", "Celowanie dotykowe", "Visée tactile", "Dokunmatik nişan"});
        WORDS.put("Триггер", new String[]{"扳机", "Disparador", "Тригер", "الزناد", "Spust", "Déclencheur", "Tetik"});
        WORDS.put("Триггербот", new String[]{"自动开火", "Disparo automático", "Автовогонь", "إطلاق آلي", "Automatyczny spust", "Tir automatique", "Otomatik tetik"});
        WORDS.put("Автофарм", new String[]{"自动采集", "Recolección automática", "Автофарм", "جمع آلي", "Automatyczne zbieranie", "Récolte automatique", "Otomatik toplama"});
        WORDS.put("Автохилл", new String[]{"自动治疗", "Curación automática", "Автолікування", "علاج آلي", "Automatyczne leczenie", "Soin automatique", "Otomatik iyileşme"});
        WORDS.put("Камера", new String[]{"相机", "Cámara", "Камера", "الكاميرا", "Kamera", "Caméra", "Kamera"});
        WORDS.put("Движение", new String[]{"移动", "Movimiento", "Рух", "الحركة", "Ruch", "Déplacement", "Hareket"});
        WORDS.put("Объекты", new String[]{"物体", "Objetos", "Об’єкти", "العناصر", "Obiekty", "Objets", "Nesneler"});
        WORDS.put("Небо", new String[]{"天空", "Cielo", "Небо", "السماء", "Niebo", "Ciel", "Gökyüzü"});
        WORDS.put("Небо и освещение", new String[]{"天空与光照", "Cielo e iluminación", "Небо й освітлення", "السماء والإضاءة", "Niebo i oświetlenie", "Ciel et éclairage", "Gökyüzü ve ışık"});
        WORDS.put("Интерфейс", new String[]{"界面", "Interfaz", "Інтерфейс", "الواجهة", "Interfejs", "Interface", "Arayüz"});
        WORDS.put("Система", new String[]{"系统", "Sistema", "Система", "النظام", "System", "Système", "Sistem"});
        WORDS.put("Производительность", new String[]{"性能", "Rendimiento", "Продуктивність", "الأداء", "Wydajność", "Performances", "Performans"});
        WORDS.put("Диагностика", new String[]{"诊断", "Diagnóstico", "Діагностика", "التشخيص", "Diagnostyka", "Diagnostic", "Tanılama"});
        WORDS.put("Язык", new String[]{"语言", "Idioma", "Мова", "اللغة", "Język", "Langue", "Dil"});
        WORDS.put("Автоматически", new String[]{"自动", "Automático", "Автоматично", "تلقائي", "Automatycznie", "Automatique", "Otomatik"});
        WORDS.put("Рамки", new String[]{"方框", "Recuadros", "Рамки", "الإطارات", "Ramki", "Cadres", "Çerçeveler"});
        WORDS.put("Имя", new String[]{"名称", "Nombre", "Ім’я", "الاسم", "Nazwa", "Nom", "İsim"});
        WORDS.put("Полоса здоровья", new String[]{"生命条", "Barra de salud", "Смуга здоров’я", "شريط الصحة", "Pasek zdrowia", "Barre de santé", "Sağlık çubuğu"});
        WORDS.put("Дистанция", new String[]{"距离", "Distancia", "Відстань", "المسافة", "Odległość", "Distance", "Mesafe"});
        WORDS.put("Фон ника", new String[]{"名称背景", "Fondo del nombre", "Тло імені", "خلفية الاسم", "Tło nazwy", "Fond du nom", "İsim arka planı"});
        WORDS.put("Фон дистанции", new String[]{"距离背景", "Fondo de distancia", "Тло відстані", "خلفية المسافة", "Tło odległości", "Fond de distance", "Mesafe arka planı"});
        WORDS.put("Линии к игрокам", new String[]{"玩家连线", "Líneas a jugadores", "Лінії до гравців", "خطوط اللاعبين", "Linie do graczy", "Lignes vers joueurs", "Oyuncu çizgileri"});
        WORDS.put("Линии к ботам", new String[]{"机器人连线", "Líneas a bots", "Лінії до ботів", "خطوط الروبوتات", "Linie do botów", "Lignes vers bots", "Bot çizgileri"});
        WORDS.put("Скелет", new String[]{"骨骼", "Esqueleto", "Скелет", "الهيكل", "Szkielet", "Squelette", "İskelet"});
        WORDS.put("Скелет ботов", new String[]{"机器人骨骼", "Esqueleto de bots", "Скелет ботів", "هيكل الروبوتات", "Szkielet botów", "Squelette des bots", "Bot iskeleti"});
        WORDS.put("Дальность ESP", new String[]{"显示距离", "Alcance ESP", "Дальність ESP", "مدى العرض", "Zasięg ESP", "Portée ESP", "ESP mesafesi"});
        WORDS.put("Спящие игроки", new String[]{"休眠玩家", "Jugadores dormidos", "Сплячі гравці", "اللاعبون النائمون", "Śpiący gracze", "Joueurs endormis", "Uyuyan oyuncular"});
        WORDS.put("Клан", new String[]{"氏族", "Clan", "Клан", "العشيرة", "Klan", "Clan", "Klan"});
        WORDS.put("Скрывать своих", new String[]{"隐藏队友", "Ocultar aliados", "Ховати своїх", "إخفاء الحلفاء", "Ukryj sojuszników", "Masquer les alliés", "Dostları gizle"});
        WORDS.put("Оружие", new String[]{"武器", "Armas", "Зброя", "الأسلحة", "Broń", "Armes", "Silah"});
        WORDS.put("Броня", new String[]{"护甲", "Armadura", "Броня", "الدروع", "Pancerz", "Armure", "Zırh"});
        WORDS.put("Броня противника", new String[]{"敌人护甲", "Armadura enemiga", "Броня ворога", "درع العدو", "Pancerz przeciwnika", "Armure ennemie", "Düşman zırhı"});
        WORDS.put("Показывать ботов", new String[]{"显示机器人", "Mostrar bots", "Показувати ботів", "عرض الروبوتات", "Pokaż boty", "Afficher les bots", "Botları göster"});
        WORDS.put("Имена ботов", new String[]{"机器人名称", "Nombres de bots", "Імена ботів", "أسماء الروبوتات", "Nazwy botów", "Noms des bots", "Bot isimleri"});
        WORDS.put("Дистанция до ботов", new String[]{"机器人距离", "Distancia a bots", "Відстань до ботів", "مسافة الروبوتات", "Odległość botów", "Distance des bots", "Bot mesafesi"});
        WORDS.put("Предпросмотр", new String[]{"预览", "Vista previa", "Перегляд", "معاينة", "Podgląd", "Aperçu", "Önizleme"});
        WORDS.put("Форма рамки", new String[]{"方框样式", "Tipo de recuadro", "Форма рамки", "شكل الإطار", "Typ ramki", "Forme du cadre", "Çerçeve biçimi"});
        WORDS.put("Толщина линий", new String[]{"线宽", "Grosor de líneas", "Товщина ліній", "سمك الخطوط", "Grubość linii", "Épaisseur des lignes", "Çizgi kalınlığı"});
        WORDS.put("Начало линий", new String[]{"连线起点", "Origen de líneas", "Початок ліній", "بداية الخطوط", "Początek linii", "Origine des lignes", "Çizgi başlangıcı"});
        WORDS.put("Включить режим", new String[]{"启用模式", "Activar modo", "Увімкнути режим", "تفعيل الوضع", "Włącz tryb", "Activer le mode", "Modu etkinleştir"});
        WORDS.put("Цели и фильтры", new String[]{"目标与过滤", "Objetivos y filtros", "Цілі та фільтри", "الأهداف والمرشحات", "Cele i filtry", "Cibles et filtres", "Hedefler ve filtreler"});
        WORDS.put("Только видимые цели", new String[]{"仅可见目标", "Solo objetivos visibles", "Лише видимі цілі", "أهداف مرئية فقط", "Tylko widoczne cele", "Cibles visibles seulement", "Yalnız görünür hedefler"});
        WORDS.put("AIM на животных", new String[]{"瞄准动物", "Apuntar a animales", "Наведення на тварин", "تصويب الحيوانات", "Celuj w zwierzęta", "Viser les animaux", "Hayvanlara nişan"});
        WORDS.put("AIM на ботов", new String[]{"瞄准机器人", "Apuntar a bots", "Наведення на ботів", "تصويب الروبوتات", "Celuj w boty", "Viser les bots", "Botlara nişan"});
        WORDS.put("Не наводиться на тиммейтов", new String[]{"忽略队友", "Ignorar compañeros", "Не цілитись у союзників", "تجاهل الفريق", "Pomijaj drużynę", "Ignorer les coéquipiers", "Takım arkadaşlarını atla"});
        WORDS.put("Не наводиться на сокланов", new String[]{"忽略同氏族", "Ignorar clan", "Не цілитись у сокланів", "تجاهل العشيرة", "Pomijaj klan", "Ignorer le clan", "Klan üyelerini atla"});
        WORDS.put("Точка", new String[]{"瞄准点", "Punto", "Точка", "النقطة", "Punkt", "Point", "Nokta"});
        WORDS.put("Выбор цели", new String[]{"目标选择", "Selección de objetivo", "Вибір цілі", "اختيار الهدف", "Wybór celu", "Choix de cible", "Hedef seçimi"});
        WORDS.put("Дальность AIM", new String[]{"瞄准距离", "Alcance AIM", "Дальність AIM", "مدى التصويب", "Zasięg AIM", "Portée de visée", "Nişan mesafesi"});
        WORDS.put("Наведение и активация", new String[]{"瞄准与激活", "Apuntado y activación", "Наведення та активація", "التصويب والتفعيل", "Celowanie i aktywacja", "Visée et activation", "Nişan ve etkinleştirme"});
        WORDS.put("Когда наводиться", new String[]{"激活条件", "Activación", "Коли наводитись", "وقت التصويب", "Aktywacja", "Activation", "Etkinleştirme"});
        WORDS.put("Плавность", new String[]{"平滑度", "Suavidad", "Плавність", "السلاسة", "Płynność", "Lissage", "Yumuşaklık"});
        WORDS.put("Предикт", new String[]{"提前瞄准", "Predicción", "Передбачення", "التنبؤ", "Wyprzedzenie", "Anticipation", "Öngörü"});
        WORDS.put("Поправка задержки (мс)", new String[]{"延迟补偿 (毫秒)", "Compensación (ms)", "Поправка затримки (мс)", "تعويض التأخير", "Korekta opóźnienia (ms)", "Correction du délai (ms)", "Gecikme telafisi (ms)"});
        WORDS.put("Отображение", new String[]{"显示", "Visualización", "Відображення", "العرض", "Wyświetlanie", "Affichage", "Görüntüleme"});
        WORDS.put("Показать FOV", new String[]{"显示视野圈", "Mostrar FOV", "Показати FOV", "عرض مجال الرؤية", "Pokaż FOV", "Afficher le FOV", "FOV göster"});
        WORDS.put("Сбросить настройки режима", new String[]{"重置模式", "Restablecer modo", "Скинути режим", "إعادة ضبط الوضع", "Resetuj tryb", "Réinitialiser le mode", "Modu sıfırla"});
        WORDS.put("Только в прицеле", new String[]{"仅开镜时", "Solo con mira", "Лише в прицілі", "عند التصويب فقط", "Tylko przy celowaniu", "Seulement en visée", "Yalnız nişan alırken"});
        WORDS.put("Дальность триггера", new String[]{"开火距离", "Alcance del disparador", "Дальність тригера", "مدى الزناد", "Zasięg spustu", "Portée du déclencheur", "Tetik mesafesi"});
        WORDS.put("Интервал выстрелов (мс)", new String[]{"开火间隔 (毫秒)", "Intervalo de disparo (ms)", "Інтервал пострілів (мс)", "فاصل الطلقات", "Odstęp strzałów (ms)", "Intervalle de tir (ms)", "Atış aralığı (ms)"});
        WORDS.put("Эффекты выстрелов", new String[]{"射击效果", "Efectos de disparo", "Ефекти пострілів", "مؤثرات الطلقات", "Efekty strzałów", "Effets de tir", "Atış efektleri"});
        WORDS.put("Трассеры выстрелов", new String[]{"弹道线", "Trazadoras", "Трасери пострілів", "خطوط الطلقات", "Smugi strzałów", "Traçantes", "Mermi izleri"});
        WORDS.put("Длина при промахе (м)", new String[]{"未命中长度 (米)", "Longitud al fallar (m)", "Довжина промаху (м)", "طول الخط عند الخطأ", "Długość przy pudle (m)", "Longueur si raté (m)", "Iskalama uzunluğu (m)"});
        WORDS.put("Время трассера (мс)", new String[]{"弹道显示时间", "Duración del trazo (ms)", "Час трасера (мс)", "مدة خط الطلقة", "Czas smugi (ms)", "Durée de la traçante (ms)", "İz süresi (ms)"});
        WORDS.put("Толщина трассера", new String[]{"弹道线宽", "Grosor del trazo", "Товщина трасера", "سمك خط الطلقة", "Grubość smugi", "Épaisseur de traçante", "İz kalınlığı"});
        WORDS.put("Крупная метка попадания", new String[]{"大命中标记", "Marca de impacto grande", "Велика мітка влучання", "علامة إصابة كبيرة", "Duży znacznik trafienia", "Grande marque d’impact", "Büyük isabet işareti"});
        WORDS.put("Звук убийства", new String[]{"击杀音效", "Sonido de eliminación", "Звук вбивства", "صوت القتل", "Dźwięk eliminacji", "Son d’élimination", "Öldürme sesi"});
        WORDS.put("Ресурсы и животные", new String[]{"资源与动物", "Recursos y animales", "Ресурси й тварини", "الموارد والحيوانات", "Zasoby i zwierzęta", "Ressources et animaux", "Kaynaklar ve hayvanlar"});
        WORDS.put("Сера", new String[]{"硫磺", "Azufre", "Сірка", "الكبريت", "Siarka", "Soufre", "Kükürt"});
        WORDS.put("Камень", new String[]{"石头", "Piedra", "Камінь", "الحجر", "Kamień", "Pierre", "Taş"});
        WORDS.put("Металл", new String[]{"金属", "Metal", "Метал", "المعدن", "Metal", "Métal", "Metal"});
        WORDS.put("Дерево", new String[]{"木材", "Madera", "Дерево", "الخشب", "Drewno", "Bois", "Odun"});
        WORDS.put("МВК", new String[]{"优质金属", "Metal de calidad", "Якісний метал", "معدن عالي الجودة", "Metal wysokiej jakości", "Métal de qualité", "Yüksek kaliteli metal"});
        WORDS.put("Скрап / бочки", new String[]{"废料 / 油桶", "Chatarra / barriles", "Брухт / бочки", "خردة وبراميل", "Złom / beczki", "Ferraille / barils", "Hurda / variller"});
        WORDS.put("Животные с именами", new String[]{"动物名称", "Animales con nombres", "Імена тварин", "أسماء الحيوانات", "Nazwy zwierząt", "Noms des animaux", "Hayvan isimleri"});
        WORDS.put("Виды животных", new String[]{"动物种类", "Tipos de animales", "Види тварин", "أنواع الحيوانات", "Gatunki zwierząt", "Espèces animales", "Hayvan türleri"});
        WORDS.put("Медведь", new String[]{"熊", "Oso", "Ведмідь", "دب", "Niedźwiedź", "Ours", "Ayı"});
        WORDS.put("Кабан", new String[]{"野猪", "Jabalí", "Кабан", "خنزير بري", "Dzik", "Sanglier", "Yaban domuzu"});
        WORDS.put("Волк", new String[]{"狼", "Lobo", "Вовк", "ذئب", "Wilk", "Loup", "Kurt"});
        WORDS.put("Олень", new String[]{"鹿", "Ciervo", "Олень", "غزال", "Jeleń", "Cerf", "Geyik"});
        WORDS.put("Заяц", new String[]{"野兔", "Liebre", "Заєць", "أرنب", "Zając", "Lièvre", "Tavşan"});
        WORDS.put("Курица", new String[]{"鸡", "Gallina", "Курка", "دجاجة", "Kura", "Poule", "Tavuk"});
        WORDS.put("Животное", new String[]{"动物", "Animal", "Тварина", "حيوان", "Zwierzę", "Animal", "Hayvan"});
        WORDS.put("Объекты и текстуры", new String[]{"物体与纹理", "Objetos y texturas", "Об’єкти й текстури", "العناصر والخامات", "Obiekty i tekstury", "Objets et textures", "Nesneler ve dokular"});
        WORDS.put("Показывать", new String[]{"显示方式", "Mostrar", "Показувати", "إظهار", "Pokaż", "Afficher", "Göster"});
        WORDS.put("Дистанция до объектов", new String[]{"物体距离", "Distancia a objetos", "Відстань до об’єктів", "مسافة العناصر", "Odległość obiektów", "Distance des objets", "Nesne mesafesi"});
        WORDS.put("Дальность объектов", new String[]{"物体范围", "Alcance de objetos", "Дальність об’єктів", "مدى العناصر", "Zasięg obiektów", "Portée des objets", "Nesne menzili"});
        WORDS.put("Максимум на экране", new String[]{"屏幕数量上限", "Máximo en pantalla", "Максимум на екрані", "الحد على الشاشة", "Maksimum na ekranie", "Maximum à l’écran", "Ekrandaki üst sınır"});
        WORDS.put("Лут погибших игроков", new String[]{"玩家掉落物", "Botín de jugadores", "Лут загиблих", "غنائم اللاعبين", "Łup poległych", "Butin des joueurs", "Oyuncu ganimeti"});
        WORDS.put("Маленькие сундуки", new String[]{"小箱子", "Cofres pequeños", "Малі скрині", "صناديق صغيرة", "Małe skrzynie", "Petits coffres", "Küçük sandıklar"});
        WORDS.put("Большие сундуки", new String[]{"大箱子", "Cofres grandes", "Великі скрині", "صناديق كبيرة", "Duże skrzynie", "Grands coffres", "Büyük sandıklar"});
        WORDS.put("Шкафы", new String[]{"工具柜", "Armarios", "Шафи", "الخزائن", "Szafki", "Armoires", "Dolaplar"});
        WORDS.put("Машины", new String[]{"车辆", "Vehículos", "Машини", "المركبات", "Pojazdy", "Véhicules", "Araçlar"});
        WORDS.put("Турели", new String[]{"炮塔", "Torretas", "Турелі", "الأبراج", "Wieżyczki", "Tourelles", "Taretler"});
        WORDS.put("Визуальный день", new String[]{"白昼效果", "Día visual", "Візуальний день", "نهار مرئي", "Wizualny dzień", "Jour visuel", "Görsel gündüz"});
        WORDS.put("Цветное небо", new String[]{"自定义天空", "Cielo personalizado", "Кольорове небо", "سماء ملونة", "Kolorowe niebo", "Ciel coloré", "Renkli gökyüzü"});
        WORDS.put("Счётчик игроков и ботов", new String[]{"玩家与机器人计数", "Contador de jugadores", "Лічильник гравців і ботів", "عداد اللاعبين", "Licznik graczy i botów", "Compteur de joueurs", "Oyuncu ve bot sayacı"});
        WORDS.put("Ватермарка", new String[]{"水印", "Marca de agua", "Водяний знак", "العلامة المائية", "Znak wodny", "Filigrane", "Filigran"});
        WORDS.put("Затемнять фон", new String[]{"背景变暗", "Oscurecer fondo", "Затемнювати тло", "تعتيم الخلفية", "Przyciemnij tło", "Assombrir le fond", "Arka planı karart"});
        WORDS.put("Открывать меню", new String[]{"打开菜单", "Abrir menú", "Відкривати меню", "فتح القائمة", "Otwórz menu", "Ouvrir le menu", "Menüyü aç"});
        WORDS.put("Остановить софт", new String[]{"停止程序", "Detener aplicación", "Зупинити програму", "إيقاف البرنامج", "Zatrzymaj program", "Arrêter le logiciel", "Yazılımı durdur"});
        WORDS.put("Лимит FPS игры", new String[]{"限制帧率", "Limitar FPS", "Ліміт FPS гри", "حد الإطارات", "Limit FPS gry", "Limite de FPS", "Oyun FPS sınırı"});
        WORDS.put("Максимум FPS", new String[]{"最高帧率", "FPS máximos", "Максимум FPS", "أقصى إطارات", "Maksimum FPS", "FPS maximum", "En yüksek FPS"});
        WORDS.put("Отладочная информация", new String[]{"调试信息", "Información de depuración", "Налагодження", "معلومات التشخيص", "Informacje debugowania", "Informations de débogage", "Hata ayıklama bilgisi"});
        WORDS.put("Модель персонажа", new String[]{"角色模型", "Modelo de personaje", "Модель персонажа", "نموذج الشخصية", "Model postaci", "Modèle du personnage", "Karakter modeli"});
        WORDS.put("Обычная", new String[]{"默认", "Normal", "Звичайна", "عادي", "Zwykły", "Normal", "Normal"});
        WORDS.put("Патрик", new String[]{"派大星", "Patricio", "Патрік", "بسيط", "Patryk", "Patrick", "Patrick"});
        WORDS.put("Спанч Боб", new String[]{"海绵宝宝", "Bob Esponja", "Губка Боб", "سبونج بوب", "SpongeBob", "Bob l’éponge", "Sünger Bob"});
        WORDS.put("Свободная камера", new String[]{"自由视角", "Cámara libre", "Вільна камера", "كاميرا حرة", "Wolna kamera", "Caméra libre", "Serbest kamera"});
        WORDS.put("Кнопка фрикама на экране", new String[]{"自由视角按钮", "Botón de cámara libre", "Кнопка вільної камери", "زر الكاميرا الحرة", "Przycisk wolnej kamery", "Bouton caméra libre", "Serbest kamera düğmesi"});
        WORDS.put("Скорость камеры", new String[]{"相机速度", "Velocidad de cámara", "Швидкість камери", "سرعة الكاميرا", "Prędkość kamery", "Vitesse de caméra", "Kamera hızı"});
        WORDS.put("Свой FOV камеры", new String[]{"自定义视野", "FOV personalizado", "Власний FOV", "مجال رؤية مخصص", "Własne FOV", "FOV personnalisé", "Özel kamera FOV"});
        WORDS.put("Угол обзора камеры", new String[]{"视野角度", "Ángulo de visión", "Кут огляду", "زاوية الرؤية", "Kąt widzenia", "Angle de vue", "Görüş açısı"});
        WORDS.put("Третье лицо", new String[]{"第三人称", "Tercera persona", "Третя особа", "منظور ثالث", "Trzecia osoba", "Troisième personne", "Üçüncü şahıs"});
        WORDS.put("Дистанция камеры (см)", new String[]{"相机距离 (厘米)", "Distancia de cámara (cm)", "Відстань камери (см)", "مسافة الكاميرا", "Odległość kamery (cm)", "Distance caméra (cm)", "Kamera mesafesi (cm)"});
        WORDS.put("Высота камеры (см)", new String[]{"相机高度 (厘米)", "Altura de cámara (cm)", "Висота камери (см)", "ارتفاع الكاميرا", "Wysokość kamery (cm)", "Hauteur caméra (cm)", "Kamera yüksekliği (cm)"});
        WORDS.put("Смещение плеча (см)", new String[]{"肩部偏移 (厘米)", "Desplazamiento lateral (cm)", "Зсув плеча (см)", "إزاحة الكتف", "Przesunięcie ramienia (cm)", "Décalage épaule (cm)", "Omuz kayması (cm)"});
        WORDS.put("Ускорение движения", new String[]{"移动加速", "Acelerar movimiento", "Прискорення руху", "تسريع الحركة", "Przyspieszenie ruchu", "Accélération du mouvement", "Hareket hızlandırma"});
        WORDS.put("Скорость ходьбы и бега", new String[]{"移动速度", "Velocidad de movimiento", "Швидкість руху", "سرعة الحركة", "Prędkość ruchu", "Vitesse de déplacement", "Yürüme ve koşma hızı"});
        WORDS.put("Быстрый подбор", new String[]{"快速拾取", "Recogida rápida", "Швидкий підбір", "التقاط سريع", "Szybkie zbieranie", "Ramassage rapide", "Hızlı toplama"});
        WORDS.put("Управление фармом и подбором", new String[]{"采集与拾取", "Recolección y botín", "Фарм і підбір", "الجمع والالتقاط", "Zbieranie i łup", "Récolte et ramassage", "Toplama ve ganimet"});
        WORDS.put("Показать координаты", new String[]{"显示坐标", "Mostrar coordenadas", "Показати координати", "عرض الإحداثيات", "Pokaż współrzędne", "Afficher les coordonnées", "Koordinatları göster"});
        WORDS.put("Что добывать", new String[]{"采集内容", "Qué recolectar", "Що добувати", "موارد الجمع", "Co zbierać", "Quoi récolter", "Ne toplansın"});
        WORDS.put("Лечить при HP ниже (%)", new String[]{"治疗生命阈值 (%)", "Curar por debajo de (%)", "Лікувати при HP нижче (%)", "حد الصحة للعلاج", "Lecz poniżej HP (%)", "Soigner si PV sous (%)", "HP eşiğinde iyileştir (%)"});
        WORDS.put("Пауза между лечением (мс)", new String[]{"治疗间隔", "Pausa de curación (ms)", "Пауза лікування (мс)", "فاصل العلاج", "Przerwa leczenia (ms)", "Pause entre soins (ms)", "İyileşme aralığı (ms)"});
        WORDS.put("Выбрать аптечку", new String[]{"选择医疗包", "Elegir botiquín", "Вибрати аптечку", "اختر حقيبة العلاج", "Wybierz apteczkę", "Choisir la trousse", "İlk yardım çantası seç"});
        WORDS.put("Выбрать применение", new String[]{"选择使用按钮", "Elegir botón de uso", "Вибрати застосування", "اختر زر الاستخدام", "Wybierz użycie", "Choisir l’utilisation", "Kullanım düğmesi seç"});
        WORDS.put("Выбрать джойстик", new String[]{"选择摇杆", "Elegir joystick", "Вибрати джойстик", "اختر عصا التحكم", "Wybierz joystick", "Choisir le joystick", "Kumanda kolunu seç"});
        WORDS.put("Выбрать поворот", new String[]{"选择视角区域", "Elegir zona de giro", "Вибрати поворот", "اختر منطقة الدوران", "Wybierz obrót", "Choisir la rotation", "Dönüş alanını seç"});
        WORDS.put("Выбрать удар", new String[]{"选择攻击按钮", "Elegir ataque", "Вибрати удар", "اختر الهجوم", "Wybierz atak", "Choisir l’attaque", "Vuruş seç"});
        WORDS.put("Выбрать кнопку огня", new String[]{"选择开火按钮", "Elegir botón de disparo", "Вибрати кнопку вогню", "اختر زر الإطلاق", "Wybierz przycisk ognia", "Choisir le bouton de tir", "Ateş düğmesi seç"});
        WORDS.put("Переместить область тач AIM", new String[]{"移动触控瞄准区", "Mover zona AIM táctil", "Перемістити зону AIM", "انقل منطقة اللمس", "Przenieś obszar AIM", "Déplacer la zone tactile", "Dokunmatik AIM alanını taşı"});
        WORDS.put("Перетащи область тач AIM", new String[]{"拖动触控区域", "Arrastra la zona AIM", "Перетягни зону AIM", "اسحب منطقة اللمس", "Przeciągnij obszar AIM", "Glissez la zone tactile", "AIM alanını sürükle"});
        WORDS.put("Чувствительность тач AIM", new String[]{"触控灵敏度", "Sensibilidad táctil", "Чутливість тач AIM", "حساسية اللمس", "Czułość dotyku", "Sensibilité tactile", "Dokunmatik hassasiyet"});
        WORDS.put("Сохранить настройки", new String[]{"保存设置", "Guardar ajustes", "Зберегти налаштування", "حفظ الإعدادات", "Zapisz ustawienia", "Enregistrer", "Ayarları kaydet"});
        WORDS.put("Загрузить настройки", new String[]{"加载设置", "Cargar ajustes", "Завантажити налаштування", "تحميل الإعدادات", "Wczytaj ustawienia", "Charger les réglages", "Ayarları yükle"});
        WORDS.put("Сбросить настройки", new String[]{"重置设置", "Restablecer ajustes", "Скинути налаштування", "إعادة ضبط الإعدادات", "Resetuj ustawienia", "Réinitialiser", "Ayarları sıfırla"});
        WORDS.put("Профили настроек", new String[]{"配置文件", "Perfiles de ajustes", "Профілі налаштувань", "ملفات الإعدادات", "Profile ustawień", "Profils de réglages", "Ayar profilleri"});
        WORDS.put("Готово", new String[]{"完成", "Listo", "Готово", "تم", "Gotowe", "Terminé", "Tamam"});
        WORDS.put("Отмена", new String[]{"取消", "Cancelar", "Скасувати", "إلغاء", "Anuluj", "Annuler", "İptal"});
        WORDS.put("Коснись точки", new String[]{"点击位置", "Toca un punto", "Торкнись точки", "المس النقطة", "Dotknij punktu", "Touchez le point", "Noktaya dokun"});
        WORDS.put("Скрыть меню", new String[]{"隐藏菜单", "Ocultar menú", "Сховати меню", "إخفاء القائمة", "Ukryj menu", "Masquer le menu", "Menüyü gizle"});
        WORDS.put("Снять отметку", new String[]{"取消选择", "Quitar selección", "Зняти позначку", "إلغاء التحديد", "Usuń zaznaczenie", "Désélectionner", "İşareti kaldır"});
        WORDS.put("Игроки, доступные клиенту", new String[]{"已加载玩家", "Jugadores cargados", "Завантажені гравці", "اللاعبون المتاحون", "Dostępni gracze", "Joueurs disponibles", "Yüklenen oyuncular"});
        WORDS.put("Голова", new String[]{"头部", "Cabeza", "Голова", "الرأس", "Głowa", "Tête", "Kafa"});
        WORDS.put("Тело", new String[]{"躯干", "Cuerpo", "Тіло", "الجسم", "Tułów", "Corps", "Gövde"});
        WORDS.put("Всегда", new String[]{"始终", "Siempre", "Завжди", "دائما", "Zawsze", "Toujours", "Her zaman"});
        WORDS.put("В прицеле", new String[]{"开镜时", "Con mira", "У прицілі", "عند التصويب", "Przy celowaniu", "En visée", "Nişan alırken"});
        WORDS.put("При стрельбе", new String[]{"开火时", "Al disparar", "При стрільбі", "عند الإطلاق", "Przy strzelaniu", "Pendant le tir", "Ateş ederken"});
        WORDS.put("Снизу", new String[]{"底部", "Abajo", "Знизу", "الأسفل", "Z dołu", "En bas", "Alttan"});
        WORDS.put("Сверху", new String[]{"顶部", "Arriba", "Зверху", "الأعلى", "Z góry", "En haut", "Üstten"});
        WORDS.put("Полная", new String[]{"完整", "Completo", "Повна", "كامل", "Pełna", "Complet", "Tam"});
        WORDS.put("Углы", new String[]{"角落", "Esquinas", "Кути", "الزوايا", "Narożniki", "Coins", "Köşeler"});
        WORDS.put("Полная с заливкой", new String[]{"完整填充", "Completo relleno", "Повна із заливкою", "كامل مع تعبئة", "Pełna z wypełnieniem", "Complet rempli", "Tam dolgulu"});
        WORDS.put("Углы с заливкой", new String[]{"角落填充", "Esquinas rellenas", "Кути із заливкою", "زوايا مع تعبئة", "Narożniki z wypełnieniem", "Coins remplis", "Köşeler dolgulu"});
        WORDS.put("Иконки", new String[]{"图标", "Iconos", "Іконки", "أيقونات", "Ikony", "Icônes", "Simgeler"});
        WORDS.put("Текст", new String[]{"文字", "Texto", "Текст", "نص", "Tekst", "Texte", "Metin"});
        WORDS.put("Иконки и текст", new String[]{"图标与文字", "Iconos y texto", "Іконки й текст", "أيقونات ونص", "Ikony i tekst", "Icônes et texte", "Simge ve metin"});
        WORDS.put("Полоска снизу", new String[]{"底部栏", "Barra inferior", "Смуга знизу", "الشريط السفلي", "Dolny pasek", "Barre inférieure", "Alt çubuk"});
        WORDS.put("Аватарка", new String[]{"头像按钮", "Avatar", "Аватарка", "الصورة", "Awatar", "Avatar", "Avatar"});
        WORDS.put("Ближе к прицелу", new String[]{"最近准星", "Cerca de la mira", "Ближче до прицілу", "الأقرب للتصويب", "Bliżej celownika", "Près du viseur", "Nişangâha yakın"});
        WORDS.put("Меньше здоровья", new String[]{"最低生命", "Menor salud", "Менше здоров’я", "أقل صحة", "Mniej zdrowia", "Moins de santé", "Daha az sağlık"});
        WORDS.put("Ближе по дистанции", new String[]{"最近距离", "Más cercano", "Ближче за відстанню", "الأقرب مسافة", "Najbliższy", "Plus proche", "Mesafede yakın"});
        WORDS.put("3D-рамки сундуков", new String[]{"箱子三维框", "Cajas 3D de cofres", "3D-рамки скринь", "إطارات الصناديق", "Ramki 3D skrzyń", "Cadres 3D des coffres", "Sandık 3D çerçeveleri"});
        WORDS.put("3D-рамки шкафов", new String[]{"柜子三维框", "Cajas 3D de armarios", "3D-рамки шаф", "إطارات الخزائن", "Ramki 3D szafek", "Cadres 3D des armoires", "Dolap 3D çerçeveleri"});
        WORDS.put("AIM с инструментами", new String[]{"工具瞄准", "Apuntado con herramientas", "Наведення з інструментами", "تصويب الأدوات", "Celowanie narzędziami", "Visée avec outils", "Aletlerle nişan"});
        WORDS.put("ESP: сохранён последний кадр", new String[]{"显示缓存画面", "ESP: último cuadro guardado", "ESP: збережено кадр", "آخر إطار محفوظ", "ESP: zapisano klatkę", "ESP : dernière image", "ESP: son kare kayıtlı"});
        WORDS.put("HP построек", new String[]{"建筑生命值", "Salud de edificios", "HP споруд", "صحة المباني", "HP budynków", "PV des bâtiments", "Yapı sağlığı"});
        WORDS.put("VIP-эффекты ESP", new String[]{"高级显示效果", "Efectos ESP", "Ефекти ESP", "مؤثرات العرض", "Efekty ESP", "Effets ESP", "ESP efektleri"});
        WORDS.put("Автохилл требует root", new String[]{"自动治疗需要 root", "La curación requiere root", "Автолікування потребує root", "العلاج يتطلب روت", "Leczenie wymaga root", "Le soin nécessite root", "Otomatik iyileşme root ister"});
        WORDS.put("Боты без подтверждённой видимости пропускаются.", new String[]{"跳过可见性未知的机器人", "Se omiten bots sin visibilidad confirmada.", "Боти без підтвердженої видимості пропускаються.", "تجاوز الروبوتات غير المرئية", "Pomijaj boty bez potwierdzonej widoczności.", "Bots sans visibilité confirmée ignorés.", "Görünürlüğü doğrulanmayan botlar atlanır."});
        WORDS.put("Визуальное вращение 360°", new String[]{"模型旋转 360°", "Rotación visual 360°", "Візуальне обертання 360°", "دوران مرئي", "Obrót wizualny 360°", "Rotation visuelle 360°", "Görsel dönüş 360°"});
        WORDS.put("Включи животных во вкладке «Мир»", new String[]{"请在世界中启用动物", "Activa animales en Mundo.", "Увімкни тварин у вкладці «Світ».", "فعل الحيوانات في العالم", "Włącz zwierzęta w zakładce Świat.", "Activez les animaux dans Monde.", "Dünya bölümünde hayvanları aç."});
        WORDS.put("Выбери аптечку и кнопку применения касанием экрана.", new String[]{"点击选择医疗包和使用按钮", "Elige botiquín y uso tocando la pantalla.", "Вибери аптечку й застосування дотиком.", "اختر العلاج والاستخدام باللمس", "Wybierz apteczkę i użycie dotykiem.", "Choisissez trousse et utilisation au toucher.", "İlk yardım ve kullanım düğmesini dokunarak seç."});
        WORDS.put("Выбери игрока из списка ниже", new String[]{"从下方列表选择玩家", "Elige un jugador de la lista.", "Вибери гравця зі списку.", "اختر لاعبا من القائمة", "Wybierz gracza z listy.", "Choisissez un joueur dans la liste.", "Listeden oyuncu seç."});
        WORDS.put("Для беты: выбери активацию «Всегда».", new String[]{"测试版请选择始终激活", "En beta elige Siempre.", "Для бети вибери «Завжди».", "في بيتا اختر دائما", "W becie wybierz Zawsze.", "En bêta choisissez Toujours.", "Beta için Her zaman seç."});
        WORDS.put("Добывать МВК", new String[]{"采集优质金属", "Recolectar metal de calidad", "Добувати якісний метал", "جمع معدن عالي الجودة", "Zbieraj metal wysokiej jakości", "Récolter le métal de qualité", "Kaliteli metal topla"});
        WORDS.put("Добывать бочки", new String[]{"采集油桶", "Recolectar barriles", "Добувати бочки", "جمع البراميل", "Zbieraj beczki", "Récolter les barils", "Varil topla"});
        WORDS.put("Добывать дерево", new String[]{"采集木材", "Recolectar madera", "Добувати дерево", "جمع الخشب", "Zbieraj drewno", "Récolter le bois", "Odun topla"});
        WORDS.put("Добывать камень", new String[]{"采集石头", "Recolectar piedra", "Добувати камінь", "جمع الحجر", "Zbieraj kamień", "Récolter la pierre", "Taş topla"});
        WORDS.put("Добывать металл", new String[]{"采集金属", "Recolectar metal", "Добувати метал", "جمع المعدن", "Zbieraj metal", "Récolter le métal", "Metal topla"});
        WORDS.put("Добывать серу", new String[]{"采集硫磺", "Recolectar azufre", "Добувати сірку", "جمع الكبريت", "Zbieraj siarkę", "Récolter le soufre", "Kükürt topla"});
        WORDS.put("Контур мешков", new String[]{"掉落物轮廓", "Contorno del botín", "Контур мішків", "حدود الغنائم", "Obrys łupu", "Contour du butin", "Ganimet dış çizgisi"});
        WORDS.put("Контур силуэта игрока", new String[]{"玩家轮廓", "Contorno del jugador", "Контур гравця", "حدود اللاعب", "Obrys gracza", "Contour du joueur", "Oyuncu dış çizgisi"});
        WORDS.put("Наведение на игроков и ботов при стрельбе во всех направлениях. FOV не применяется.", new String[]{"开火时全方向瞄准玩家和机器人，不受视野圈限制", "Apunta en todas direcciones al disparar. Sin límite FOV.", "Наведення при стрільбі в усі боки. Без FOV.", "تصويب في كل الاتجاهات دون مجال محدود", "Celowanie we wszystkich kierunkach. Bez FOV.", "Visée dans toutes les directions, sans FOV.", "Her yöne nişan, FOV sınırı yok."});
        WORDS.put("Отдельный режим. Не требует обычного AIM. Несовместим с фрикамом и третьим лицом.", new String[]{"独立模式。不能与自由视角或第三人称同时使用", "Modo independiente. No usar con cámara libre ni tercera persona.", "Окремий режим. Несумісний з вільною камерою і третьою особою.", "وضع مستقل دون كاميرا حرة أو منظور ثالث", "Osobny tryb. Bez wolnej kamery i trzeciej osoby.", "Mode indépendant, sans caméra libre ni troisième personne.", "Bağımsız mod. Serbest kamera ve üçüncü şahısla kullanılamaz."});
        WORDS.put("Постройки игрока не найдены рядом", new String[]{"附近未发现玩家建筑", "No hay edificios del jugador cerca.", "Споруди гравця поруч не знайдені.", "لا توجد مباني قريبة", "Nie znaleziono budynków gracza.", "Aucun bâtiment du joueur à proximité.", "Yakında oyuncu yapısı bulunamadı."});
        WORDS.put("Ракеты", new String[]{"火箭", "Cohetes", "Ракети", "الصواريخ", "Rakiety", "Roquettes", "Roketler"});
        WORDS.put("Свечение рамок ESP", new String[]{"方框发光", "Brillo de recuadros", "Світіння рамок", "توهج الإطارات", "Poświata ramek", "Lueur des cadres", "Çerçeve parıltısı"});
        WORDS.put("Свечение чамсов", new String[]{"模型发光", "Brillo de siluetas", "Світіння чамсів", "توهج النماذج", "Poświata modeli", "Lueur des modèles", "Model parıltısı"});
        WORDS.put("Скорость вращения", new String[]{"旋转速度", "Velocidad de giro", "Швидкість обертання", "سرعة الدوران", "Prędkość obrotu", "Vitesse de rotation", "Dönüş hızı"});
        WORDS.put("Спит", new String[]{"睡眠中", "Durmiendo", "Спить", "نائم", "Śpi", "Endormi", "Uyuyor"});
        WORDS.put("Тач AIM доступен только при внешнем запуске с root.", new String[]{"触控瞄准需要外部 root 启动", "AIM táctil requiere ejecución externa con root.", "Тач AIM потребує зовнішнього запуску з root.", "التصويب باللمس يتطلب روت", "Dotykowy AIM wymaga root.", "La visée tactile nécessite un lancement externe root.", "Dokunmatik AIM dış root çalıştırması ister."});
        WORDS.put("Цвет ботов", new String[]{"机器人颜色", "Color de bots", "Колір ботів", "لون الروبوتات", "Kolor botów", "Couleur des bots", "Bot rengi"});
        WORDS.put("Цвет неба", new String[]{"天空颜色", "Color del cielo", "Колір неба", "لون السماء", "Kolor nieba", "Couleur du ciel", "Gökyüzü rengi"});
        WORDS.put("Цвет трассера", new String[]{"弹道颜色", "Color del trazo", "Колір трасера", "لون خط الطلقة", "Kolor smugi", "Couleur de traçante", "İz rengi"});
        WORDS.put("Цвет чамсов", new String[]{"模型颜色", "Color de siluetas", "Колір чамсів", "لون النماذج", "Kolor modeli", "Couleur des modèles", "Model rengi"});
        WORDS.put("Чамсы", new String[]{"模型高亮", "Siluetas", "Чамси", "إبراز النماذج", "Modele", "Modèles", "Model vurgusu"});
    }

    static int selected(int i) {
        if (i != 9) {
            return Math.max(0, Math.min(8, i));
        }
        String language = Locale.getDefault().getLanguage();
        String[] strArr = {"ru", "en", "zh", "es", "uk", "ar", "pl", "fr", "tr"};
        for (int i2 = 0; i2 < 9; i2++) {
            if (strArr[i2].equals(language)) {
                return i2;
            }
        }
        return 1;
    }

    static String text(String str, String str2, int i) {
        String[] strArr;
        int iSelected = selected(i);
        if (iSelected == 0) {
            return str;
        }
        return (iSelected == 1 || (strArr = WORDS.get(str)) == null) ? str2 : strArr[iSelected - 2];
    }
}
