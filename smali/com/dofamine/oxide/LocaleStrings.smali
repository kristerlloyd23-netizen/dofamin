###### Class com.dofamine.oxide.LocaleStrings (com.dofamine.oxide.LocaleStrings)
.class final Lcom/dofamine/oxide/LocaleStrings;
.super Ljava/lang/Object;
.source "LocaleStrings.java"


# static fields
.field static final NAMES:[Ljava/lang/String;

.field static final WORDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 4
    const-string v8, "T\u00fcrk\u00e7e"

    const-string v9, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 / Auto"

    const-string v0, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v1, "English"

    const-string v2, "\u4e2d\u6587"

    const-string v3, "Espa\u00f1ol"

    const-string v4, "\u0423\u043a\u0440\u0430\u0457\u043d\u0441\u044c\u043a\u0430"

    const-string v5, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    const-string v6, "Polski"

    const-string v7, "Fran\u00e7ais"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dofamine/oxide/LocaleStrings;->NAMES:[Ljava/lang/String;

    .line 6
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    .line 7
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Visuels"

    const-string v7, "G\u00f6rseller"

    const-string v1, "\u89c6\u89c9"

    const-string v2, "Visuales"

    const-string v3, "\u0412\u0456\u0437\u0443\u0430\u043b\u0438"

    const-string v4, "\u0627\u0644\u0645\u0631\u0626\u064a\u0627\u062a"

    const-string v5, "Wizualizacje"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u0438\u0437\u0443\u0430\u043b\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vis\u00e9e"

    const-string v7, "Ni\u015fan"

    const-string v1, "\u7784\u51c6"

    const-string v2, "Apuntado"

    const-string v3, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u043d\u044f"

    const-string v4, "\u0627\u0644\u062a\u0635\u0648\u064a\u0628"

    const-string v5, "Celowanie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u0438\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Monde"

    const-string v7, "D\u00fcnya"

    const-string v1, "\u4e16\u754c"

    const-string v2, "Mundo"

    const-string v3, "\u0421\u0432\u0456\u0442"

    const-string v4, "\u0627\u0644\u0639\u0627\u0644\u0645"

    const-string v5, "\u015awiat"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0438\u0440"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Joueur"

    const-string v7, "Oyuncu"

    const-string v1, "\u73a9\u5bb6"

    const-string v2, "Jugador"

    const-string v3, "\u0413\u0440\u0430\u0432\u0435\u0446\u044c"

    const-string v4, "\u0627\u0644\u0644\u0627\u0639\u0628"

    const-string v5, "Gracz"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0418\u0433\u0440\u043e\u043a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Param\u00e8tres"

    const-string v7, "Ayarlar"

    const-string v1, "\u8bbe\u7f6e"

    const-string v2, "Ajustes"

    const-string v3, "\u041d\u0430\u043b\u0430\u0448\u0442\u0443\u0432\u0430\u043d\u043d\u044f"

    const-string v4, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    const-string v5, "Ustawienia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Profils"

    const-string v7, "Profiller"

    const-string v1, "\u914d\u7f6e"

    const-string v2, "Perfiles"

    const-string v3, "\u041f\u0440\u043e\u0444\u0456\u043b\u0456"

    const-string v4, "\u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    const-string v5, "Profile"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u043e\u043d\u0444\u0438\u0433\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "\u00c9quipement"

    const-string v7, "Ekipman"

    const-string v1, "\u88c5\u5907"

    const-string v2, "Equipo"

    const-string v3, "\u0421\u043f\u043e\u0440\u044f\u0434\u0436\u0435\u043d\u043d\u044f"

    const-string v4, "\u0627\u0644\u0645\u0639\u062f\u0627\u062a"

    const-string v5, "Wyposa\u017cenie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Bots"

    const-string v7, "Botlar"

    const-string v1, "\u673a\u5668\u4eba"

    const-string v2, "Bots"

    const-string v3, "\u0411\u043e\u0442\u0438"

    const-string v4, "\u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a"

    const-string v5, "Boty"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u043e\u0442\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Bot"

    const-string v7, "Bot"

    const-string v1, "\u673a\u5668\u4eba"

    const-string v2, "Bot"

    const-string v3, "\u0411\u043e\u0442"

    const-string v4, "\u0631\u0648\u0628\u0648\u062a"

    const-string v5, "Bot"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u043e\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Style"

    const-string v7, "Stil"

    const-string v1, "\u6837\u5f0f"

    const-string v2, "Estilo"

    const-string v3, "\u0421\u0442\u0438\u043b\u044c"

    const-string v4, "\u0627\u0644\u0646\u0645\u0637"

    const-string v5, "Styl"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0442\u0438\u043b\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Effets"

    const-string v7, "Efektler"

    const-string v1, "\u6548\u679c"

    const-string v2, "Efectos"

    const-string v3, "\u0415\u0444\u0435\u043a\u0442\u0438"

    const-string v4, "\u0627\u0644\u0645\u0624\u062b\u0631\u0627\u062a"

    const-string v5, "Efekty"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u042d\u0444\u0444\u0435\u043a\u0442\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Recherche de b\u00e2timents"

    const-string v7, "Yap\u0131 arama"

    const-string v1, "\u5efa\u7b51\u641c\u7d22"

    const-string v2, "Buscar edificios"

    const-string v3, "\u041f\u043e\u0448\u0443\u043a \u0441\u043f\u043e\u0440\u0443\u0434"

    const-string v4, "\u0627\u0644\u0628\u062d\u062b \u0639\u0646 \u0627\u0644\u0645\u0628\u0627\u0646\u064a"

    const-string v5, "Szukaj budynk\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u0438\u0441\u043a \u043f\u043e\u0441\u0442\u0440\u043e\u0435\u043a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "B\u00e2timents du joueur"

    const-string v7, "Oyuncu yap\u0131lar\u0131"

    const-string v1, "\u641c\u7d22\u73a9\u5bb6\u5efa\u7b51"

    const-string v2, "Edificios del jugador"

    const-string v3, "\u0421\u043f\u043e\u0440\u0443\u0434\u0438 \u0433\u0440\u0430\u0432\u0446\u044f"

    const-string v4, "\u0645\u0628\u0627\u0646\u064a \u0627\u0644\u0644\u0627\u0639\u0628"

    const-string v5, "Budynki gracza"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u0438\u0441\u043a \u043f\u043e\u0441\u0442\u0440\u043e\u0435\u043a \u0438\u0433\u0440\u043e\u043a\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vis\u00e9e auto"

    const-string v7, "Otomatik ni\u015fan"

    const-string v1, "\u81ea\u52a8\u7784\u51c6"

    const-string v2, "Aimbot"

    const-string v3, "\u0410\u0456\u043c\u0431\u043e\u0442"

    const-string v4, "\u0627\u0644\u062a\u0635\u0648\u064a\u0628 \u0627\u0644\u0622\u0644\u064a"

    const-string v5, "Aimbot"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0410\u0438\u043c\u0431\u043e\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vis\u00e9e normale"

    const-string v7, "Normal ni\u015fan"

    const-string v1, "\u666e\u901a\u7784\u51c6"

    const-string v2, "Apuntado normal"

    const-string v3, "\u0417\u0432\u0438\u0447\u0430\u0439\u043d\u0435 \u043d\u0430\u0432\u0435\u0434\u0435\u043d\u043d\u044f"

    const-string v4, "\u0627\u0644\u062a\u0635\u0648\u064a\u0628 \u0627\u0644\u0639\u0627\u062f\u064a"

    const-string v5, "Zwyk\u0142e celowanie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0431\u044b\u0447\u043d\u044b\u0439 \u0430\u0438\u043c\u0431\u043e\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vis\u00e9e tactile"

    const-string v7, "Dokunmatik ni\u015fan"

    const-string v1, "\u89e6\u63a7\u7784\u51c6"

    const-string v2, "AIM t\u00e1ctil"

    const-string v3, "\u0422\u0430\u0447 AIM"

    const-string v4, "\u062a\u0635\u0648\u064a\u0628 \u0628\u0627\u0644\u0644\u0645\u0633"

    const-string v5, "Celowanie dotykowe"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0430\u0447 AIM"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "D\u00e9clencheur"

    const-string v7, "Tetik"

    const-string v1, "\u6273\u673a"

    const-string v2, "Disparador"

    const-string v3, "\u0422\u0440\u0438\u0433\u0435\u0440"

    const-string v4, "\u0627\u0644\u0632\u0646\u0627\u062f"

    const-string v5, "Spust"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0440\u0438\u0433\u0433\u0435\u0440"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Tir automatique"

    const-string v7, "Otomatik tetik"

    const-string v1, "\u81ea\u52a8\u5f00\u706b"

    const-string v2, "Disparo autom\u00e1tico"

    const-string v3, "\u0410\u0432\u0442\u043e\u0432\u043e\u0433\u043e\u043d\u044c"

    const-string v4, "\u0625\u0637\u0644\u0627\u0642 \u0622\u0644\u064a"

    const-string v5, "Automatyczny spust"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0440\u0438\u0433\u0433\u0435\u0440\u0431\u043e\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9colte automatique"

    const-string v7, "Otomatik toplama"

    const-string v1, "\u81ea\u52a8\u91c7\u96c6"

    const-string v2, "Recolecci\u00f3n autom\u00e1tica"

    const-string v3, "\u0410\u0432\u0442\u043e\u0444\u0430\u0440\u043c"

    const-string v4, "\u062c\u0645\u0639 \u0622\u0644\u064a"

    const-string v5, "Automatyczne zbieranie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0410\u0432\u0442\u043e\u0444\u0430\u0440\u043c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Soin automatique"

    const-string v7, "Otomatik iyile\u015fme"

    const-string v1, "\u81ea\u52a8\u6cbb\u7597"

    const-string v2, "Curaci\u00f3n autom\u00e1tica"

    const-string v3, "\u0410\u0432\u0442\u043e\u043b\u0456\u043a\u0443\u0432\u0430\u043d\u043d\u044f"

    const-string v4, "\u0639\u0644\u0627\u062c \u0622\u0644\u064a"

    const-string v5, "Automatyczne leczenie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0410\u0432\u0442\u043e\u0445\u0438\u043b\u043b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Cam\u00e9ra"

    const-string v7, "Kamera"

    const-string v1, "\u76f8\u673a"

    const-string v2, "C\u00e1mara"

    const-string v3, "\u041a\u0430\u043c\u0435\u0440\u0430"

    const-string v4, "\u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    const-string v5, "Kamera"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u0430\u043c\u0435\u0440\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "D\u00e9placement"

    const-string v7, "Hareket"

    const-string v1, "\u79fb\u52a8"

    const-string v2, "Movimiento"

    const-string v3, "\u0420\u0443\u0445"

    const-string v4, "\u0627\u0644\u062d\u0631\u0643\u0629"

    const-string v5, "Ruch"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0432\u0438\u0436\u0435\u043d\u0438\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Objets"

    const-string v7, "Nesneler"

    const-string v1, "\u7269\u4f53"

    const-string v2, "Objetos"

    const-string v3, "\u041e\u0431\u2019\u0454\u043a\u0442\u0438"

    const-string v4, "\u0627\u0644\u0639\u0646\u0627\u0635\u0631"

    const-string v5, "Obiekty"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0431\u044a\u0435\u043a\u0442\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ciel"

    const-string v7, "G\u00f6ky\u00fcz\u00fc"

    const-string v1, "\u5929\u7a7a"

    const-string v2, "Cielo"

    const-string v3, "\u041d\u0435\u0431\u043e"

    const-string v4, "\u0627\u0644\u0633\u0645\u0627\u0621"

    const-string v5, "Niebo"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0435\u0431\u043e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ciel et \u00e9clairage"

    const-string v7, "G\u00f6ky\u00fcz\u00fc ve \u0131\u015f\u0131k"

    const-string v1, "\u5929\u7a7a\u4e0e\u5149\u7167"

    const-string v2, "Cielo e iluminaci\u00f3n"

    const-string v3, "\u041d\u0435\u0431\u043e \u0439 \u043e\u0441\u0432\u0456\u0442\u043b\u0435\u043d\u043d\u044f"

    const-string v4, "\u0627\u0644\u0633\u0645\u0627\u0621 \u0648\u0627\u0644\u0625\u0636\u0627\u0621\u0629"

    const-string v5, "Niebo i o\u015bwietlenie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0435\u0431\u043e \u0438 \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Interface"

    const-string v7, "Aray\u00fcz"

    const-string v1, "\u754c\u9762"

    const-string v2, "Interfaz"

    const-string v3, "\u0406\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    const-string v4, "\u0627\u0644\u0648\u0627\u062c\u0647\u0629"

    const-string v5, "Interfejs"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Syst\u00e8me"

    const-string v7, "Sistem"

    const-string v1, "\u7cfb\u7edf"

    const-string v2, "Sistema"

    const-string v3, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v4, "\u0627\u0644\u0646\u0638\u0627\u0645"

    const-string v5, "System"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Performances"

    const-string v7, "Performans"

    const-string v1, "\u6027\u80fd"

    const-string v2, "Rendimiento"

    const-string v3, "\u041f\u0440\u043e\u0434\u0443\u043a\u0442\u0438\u0432\u043d\u0456\u0441\u0442\u044c"

    const-string v4, "\u0627\u0644\u0623\u062f\u0627\u0621"

    const-string v5, "Wydajno\u015b\u0107"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Diagnostic"

    const-string v7, "Tan\u0131lama"

    const-string v1, "\u8bca\u65ad"

    const-string v2, "Diagn\u00f3stico"

    const-string v3, "\u0414\u0456\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430"

    const-string v4, "\u0627\u0644\u062a\u0634\u062e\u064a\u0635"

    const-string v5, "Diagnostyka"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Langue"

    const-string v7, "Dil"

    const-string v1, "\u8bed\u8a00"

    const-string v2, "Idioma"

    const-string v3, "\u041c\u043e\u0432\u0430"

    const-string v4, "\u0627\u0644\u0644\u063a\u0629"

    const-string v5, "J\u0119zyk"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u042f\u0437\u044b\u043a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Automatique"

    const-string v7, "Otomatik"

    const-string v1, "\u81ea\u52a8"

    const-string v2, "Autom\u00e1tico"

    const-string v3, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u043d\u043e"

    const-string v4, "\u062a\u0644\u0642\u0627\u0626\u064a"

    const-string v5, "Automatycznie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Cadres"

    const-string v7, "\u00c7er\u00e7eveler"

    const-string v1, "\u65b9\u6846"

    const-string v2, "Recuadros"

    const-string v3, "\u0420\u0430\u043c\u043a\u0438"

    const-string v4, "\u0627\u0644\u0625\u0637\u0627\u0631\u0627\u062a"

    const-string v5, "Ramki"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0420\u0430\u043c\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Nom"

    const-string v7, "\u0130sim"

    const-string v1, "\u540d\u79f0"

    const-string v2, "Nombre"

    const-string v3, "\u0406\u043c\u2019\u044f"

    const-string v4, "\u0627\u0644\u0627\u0633\u0645"

    const-string v5, "Nazwa"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0418\u043c\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Barre de sant\u00e9"

    const-string v7, "Sa\u011fl\u0131k \u00e7ubu\u011fu"

    const-string v1, "\u751f\u547d\u6761"

    const-string v2, "Barra de salud"

    const-string v3, "\u0421\u043c\u0443\u0433\u0430 \u0437\u0434\u043e\u0440\u043e\u0432\u2019\u044f"

    const-string v4, "\u0634\u0631\u064a\u0637 \u0627\u0644\u0635\u062d\u0629"

    const-string v5, "Pasek zdrowia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043b\u043e\u0441\u0430 \u0437\u0434\u043e\u0440\u043e\u0432\u044c\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Distance"

    const-string v7, "Mesafe"

    const-string v1, "\u8ddd\u79bb"

    const-string v2, "Distancia"

    const-string v3, "\u0412\u0456\u0434\u0441\u0442\u0430\u043d\u044c"

    const-string v4, "\u0627\u0644\u0645\u0633\u0627\u0641\u0629"

    const-string v5, "Odleg\u0142o\u015b\u0107"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0438\u0441\u0442\u0430\u043d\u0446\u0438\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Fond du nom"

    const-string v7, "\u0130sim arka plan\u0131"

    const-string v1, "\u540d\u79f0\u80cc\u666f"

    const-string v2, "Fondo del nombre"

    const-string v3, "\u0422\u043b\u043e \u0456\u043c\u0435\u043d\u0456"

    const-string v4, "\u062e\u0644\u0641\u064a\u0629 \u0627\u0644\u0627\u0633\u0645"

    const-string v5, "T\u0142o nazwy"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0424\u043e\u043d \u043d\u0438\u043a\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Fond de distance"

    const-string v7, "Mesafe arka plan\u0131"

    const-string v1, "\u8ddd\u79bb\u80cc\u666f"

    const-string v2, "Fondo de distancia"

    const-string v3, "\u0422\u043b\u043e \u0432\u0456\u0434\u0441\u0442\u0430\u043d\u0456"

    const-string v4, "\u062e\u0644\u0641\u064a\u0629 \u0627\u0644\u0645\u0633\u0627\u0641\u0629"

    const-string v5, "T\u0142o odleg\u0142o\u015bci"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0424\u043e\u043d \u0434\u0438\u0441\u0442\u0430\u043d\u0446\u0438\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Lignes vers joueurs"

    const-string v7, "Oyuncu \u00e7izgileri"

    const-string v1, "\u73a9\u5bb6\u8fde\u7ebf"

    const-string v2, "L\u00edneas a jugadores"

    const-string v3, "\u041b\u0456\u043d\u0456\u0457 \u0434\u043e \u0433\u0440\u0430\u0432\u0446\u0456\u0432"

    const-string v4, "\u062e\u0637\u0648\u0637 \u0627\u0644\u0644\u0627\u0639\u0628\u064a\u0646"

    const-string v5, "Linie do graczy"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041b\u0438\u043d\u0438\u0438 \u043a \u0438\u0433\u0440\u043e\u043a\u0430\u043c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Lignes vers bots"

    const-string v7, "Bot \u00e7izgileri"

    const-string v1, "\u673a\u5668\u4eba\u8fde\u7ebf"

    const-string v2, "L\u00edneas a bots"

    const-string v3, "\u041b\u0456\u043d\u0456\u0457 \u0434\u043e \u0431\u043e\u0442\u0456\u0432"

    const-string v4, "\u062e\u0637\u0648\u0637 \u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a"

    const-string v5, "Linie do bot\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041b\u0438\u043d\u0438\u0438 \u043a \u0431\u043e\u0442\u0430\u043c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Squelette"

    const-string v7, "\u0130skelet"

    const-string v1, "\u9aa8\u9abc"

    const-string v2, "Esqueleto"

    const-string v3, "\u0421\u043a\u0435\u043b\u0435\u0442"

    const-string v4, "\u0627\u0644\u0647\u064a\u0643\u0644"

    const-string v5, "Szkielet"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043a\u0435\u043b\u0435\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Squelette des bots"

    const-string v7, "Bot iskeleti"

    const-string v1, "\u673a\u5668\u4eba\u9aa8\u9abc"

    const-string v2, "Esqueleto de bots"

    const-string v3, "\u0421\u043a\u0435\u043b\u0435\u0442 \u0431\u043e\u0442\u0456\u0432"

    const-string v4, "\u0647\u064a\u0643\u0644 \u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a"

    const-string v5, "Szkielet bot\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043a\u0435\u043b\u0435\u0442 \u0431\u043e\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Port\u00e9e ESP"

    const-string v7, "ESP mesafesi"

    const-string v1, "\u663e\u793a\u8ddd\u79bb"

    const-string v2, "Alcance ESP"

    const-string v3, "\u0414\u0430\u043b\u044c\u043d\u0456\u0441\u0442\u044c ESP"

    const-string v4, "\u0645\u062f\u0649 \u0627\u0644\u0639\u0631\u0636"

    const-string v5, "Zasi\u0119g ESP"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c ESP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Joueurs endormis"

    const-string v7, "Uyuyan oyuncular"

    const-string v1, "\u4f11\u7720\u73a9\u5bb6"

    const-string v2, "Jugadores dormidos"

    const-string v3, "\u0421\u043f\u043b\u044f\u0447\u0456 \u0433\u0440\u0430\u0432\u0446\u0456"

    const-string v4, "\u0627\u0644\u0644\u0627\u0639\u0628\u0648\u0646 \u0627\u0644\u0646\u0627\u0626\u0645\u0648\u0646"

    const-string v5, "\u015api\u0105cy gracze"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043f\u044f\u0449\u0438\u0435 \u0438\u0433\u0440\u043e\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Clan"

    const-string v7, "Klan"

    const-string v1, "\u6c0f\u65cf"

    const-string v2, "Clan"

    const-string v3, "\u041a\u043b\u0430\u043d"

    const-string v4, "\u0627\u0644\u0639\u0634\u064a\u0631\u0629"

    const-string v5, "Klan"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u043b\u0430\u043d"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Masquer les alli\u00e9s"

    const-string v7, "Dostlar\u0131 gizle"

    const-string v1, "\u9690\u85cf\u961f\u53cb"

    const-string v2, "Ocultar aliados"

    const-string v3, "\u0425\u043e\u0432\u0430\u0442\u0438 \u0441\u0432\u043e\u0457\u0445"

    const-string v4, "\u0625\u062e\u0641\u0627\u0621 \u0627\u0644\u062d\u0644\u0641\u0627\u0621"

    const-string v5, "Ukryj sojusznik\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u0441\u0432\u043e\u0438\u0445"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Armes"

    const-string v7, "Silah"

    const-string v1, "\u6b66\u5668"

    const-string v2, "Armas"

    const-string v3, "\u0417\u0431\u0440\u043e\u044f"

    const-string v4, "\u0627\u0644\u0623\u0633\u0644\u062d\u0629"

    const-string v5, "Bro\u0144"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0440\u0443\u0436\u0438\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Armure"

    const-string v7, "Z\u0131rh"

    const-string v1, "\u62a4\u7532"

    const-string v2, "Armadura"

    const-string v3, "\u0411\u0440\u043e\u043d\u044f"

    const-string v4, "\u0627\u0644\u062f\u0631\u0648\u0639"

    const-string v5, "Pancerz"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u0440\u043e\u043d\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Armure ennemie"

    const-string v7, "D\u00fc\u015fman z\u0131rh\u0131"

    const-string v1, "\u654c\u4eba\u62a4\u7532"

    const-string v2, "Armadura enemiga"

    const-string v3, "\u0411\u0440\u043e\u043d\u044f \u0432\u043e\u0440\u043e\u0433\u0430"

    const-string v4, "\u062f\u0631\u0639 \u0627\u0644\u0639\u062f\u0648"

    const-string v5, "Pancerz przeciwnika"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u0440\u043e\u043d\u044f \u043f\u0440\u043e\u0442\u0438\u0432\u043d\u0438\u043a\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Afficher les bots"

    const-string v7, "Botlar\u0131 g\u00f6ster"

    const-string v1, "\u663e\u793a\u673a\u5668\u4eba"

    const-string v2, "Mostrar bots"

    const-string v3, "\u041f\u043e\u043a\u0430\u0437\u0443\u0432\u0430\u0442\u0438 \u0431\u043e\u0442\u0456\u0432"

    const-string v4, "\u0639\u0631\u0636 \u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a"

    const-string v5, "Poka\u017c boty"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u0431\u043e\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Noms des bots"

    const-string v7, "Bot isimleri"

    const-string v1, "\u673a\u5668\u4eba\u540d\u79f0"

    const-string v2, "Nombres de bots"

    const-string v3, "\u0406\u043c\u0435\u043d\u0430 \u0431\u043e\u0442\u0456\u0432"

    const-string v4, "\u0623\u0633\u0645\u0627\u0621 \u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a"

    const-string v5, "Nazwy bot\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0418\u043c\u0435\u043d\u0430 \u0431\u043e\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Distance des bots"

    const-string v7, "Bot mesafesi"

    const-string v1, "\u673a\u5668\u4eba\u8ddd\u79bb"

    const-string v2, "Distancia a bots"

    const-string v3, "\u0412\u0456\u0434\u0441\u0442\u0430\u043d\u044c \u0434\u043e \u0431\u043e\u0442\u0456\u0432"

    const-string v4, "\u0645\u0633\u0627\u0641\u0629 \u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a"

    const-string v5, "Odleg\u0142o\u015b\u0107 bot\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0438\u0441\u0442\u0430\u043d\u0446\u0438\u044f \u0434\u043e \u0431\u043e\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Aper\u00e7u"

    const-string v7, "\u00d6nizleme"

    const-string v1, "\u9884\u89c8"

    const-string v2, "Vista previa"

    const-string v3, "\u041f\u0435\u0440\u0435\u0433\u043b\u044f\u0434"

    const-string v4, "\u0645\u0639\u0627\u064a\u0646\u0629"

    const-string v5, "Podgl\u0105d"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0440\u0435\u0434\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Forme du cadre"

    const-string v7, "\u00c7er\u00e7eve bi\u00e7imi"

    const-string v1, "\u65b9\u6846\u6837\u5f0f"

    const-string v2, "Tipo de recuadro"

    const-string v3, "\u0424\u043e\u0440\u043c\u0430 \u0440\u0430\u043c\u043a\u0438"

    const-string v4, "\u0634\u0643\u0644 \u0627\u0644\u0625\u0637\u0627\u0631"

    const-string v5, "Typ ramki"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0424\u043e\u0440\u043c\u0430 \u0440\u0430\u043c\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "\u00c9paisseur des lignes"

    const-string v7, "\u00c7izgi kal\u0131nl\u0131\u011f\u0131"

    const-string v1, "\u7ebf\u5bbd"

    const-string v2, "Grosor de l\u00edneas"

    const-string v3, "\u0422\u043e\u0432\u0449\u0438\u043d\u0430 \u043b\u0456\u043d\u0456\u0439"

    const-string v4, "\u0633\u0645\u0643 \u0627\u0644\u062e\u0637\u0648\u0637"

    const-string v5, "Grubo\u015b\u0107 linii"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u043e\u043b\u0449\u0438\u043d\u0430 \u043b\u0438\u043d\u0438\u0439"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Origine des lignes"

    const-string v7, "\u00c7izgi ba\u015flang\u0131c\u0131"

    const-string v1, "\u8fde\u7ebf\u8d77\u70b9"

    const-string v2, "Origen de l\u00edneas"

    const-string v3, "\u041f\u043e\u0447\u0430\u0442\u043e\u043a \u043b\u0456\u043d\u0456\u0439"

    const-string v4, "\u0628\u062f\u0627\u064a\u0629 \u0627\u0644\u062e\u0637\u0648\u0637"

    const-string v5, "Pocz\u0105tek linii"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0430\u0447\u0430\u043b\u043e \u043b\u0438\u043d\u0438\u0439"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Activer le mode"

    const-string v7, "Modu etkinle\u015ftir"

    const-string v1, "\u542f\u7528\u6a21\u5f0f"

    const-string v2, "Activar modo"

    const-string v3, "\u0423\u0432\u0456\u043c\u043a\u043d\u0443\u0442\u0438 \u0440\u0435\u0436\u0438\u043c"

    const-string v4, "\u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0648\u0636\u0639"

    const-string v5, "W\u0142\u0105cz tryb"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0440\u0435\u0436\u0438\u043c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Cibles et filtres"

    const-string v7, "Hedefler ve filtreler"

    const-string v1, "\u76ee\u6807\u4e0e\u8fc7\u6ee4"

    const-string v2, "Objetivos y filtros"

    const-string v3, "\u0426\u0456\u043b\u0456 \u0442\u0430 \u0444\u0456\u043b\u044c\u0442\u0440\u0438"

    const-string v4, "\u0627\u0644\u0623\u0647\u062f\u0627\u0641 \u0648\u0627\u0644\u0645\u0631\u0634\u062d\u0627\u062a"

    const-string v5, "Cele i filtry"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0426\u0435\u043b\u0438 \u0438 \u0444\u0438\u043b\u044c\u0442\u0440\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Cibles visibles seulement"

    const-string v7, "Yaln\u0131z g\u00f6r\u00fcn\u00fcr hedefler"

    const-string v1, "\u4ec5\u53ef\u89c1\u76ee\u6807"

    const-string v2, "Solo objetivos visibles"

    const-string v3, "\u041b\u0438\u0448\u0435 \u0432\u0438\u0434\u0438\u043c\u0456 \u0446\u0456\u043b\u0456"

    const-string v4, "\u0623\u0647\u062f\u0627\u0641 \u0645\u0631\u0626\u064a\u0629 \u0641\u0642\u0637"

    const-string v5, "Tylko widoczne cele"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u043e\u043b\u044c\u043a\u043e \u0432\u0438\u0434\u0438\u043c\u044b\u0435 \u0446\u0435\u043b\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Viser les animaux"

    const-string v7, "Hayvanlara ni\u015fan"

    const-string v1, "\u7784\u51c6\u52a8\u7269"

    const-string v2, "Apuntar a animales"

    const-string v3, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u043d\u044f \u043d\u0430 \u0442\u0432\u0430\u0440\u0438\u043d"

    const-string v4, "\u062a\u0635\u0648\u064a\u0628 \u0627\u0644\u062d\u064a\u0648\u0627\u0646\u0627\u062a"

    const-string v5, "Celuj w zwierz\u0119ta"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "AIM \u043d\u0430 \u0436\u0438\u0432\u043e\u0442\u043d\u044b\u0445"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Viser les bots"

    const-string v7, "Botlara ni\u015fan"

    const-string v1, "\u7784\u51c6\u673a\u5668\u4eba"

    const-string v2, "Apuntar a bots"

    const-string v3, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u043d\u044f \u043d\u0430 \u0431\u043e\u0442\u0456\u0432"

    const-string v4, "\u062a\u0635\u0648\u064a\u0628 \u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a"

    const-string v5, "Celuj w boty"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "AIM \u043d\u0430 \u0431\u043e\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ignorer les co\u00e9quipiers"

    const-string v7, "Tak\u0131m arkada\u015flar\u0131n\u0131 atla"

    const-string v1, "\u5ffd\u7565\u961f\u53cb"

    const-string v2, "Ignorar compa\u00f1eros"

    const-string v3, "\u041d\u0435 \u0446\u0456\u043b\u0438\u0442\u0438\u0441\u044c \u0443 \u0441\u043e\u044e\u0437\u043d\u0438\u043a\u0456\u0432"

    const-string v4, "\u062a\u062c\u0627\u0647\u0644 \u0627\u0644\u0641\u0631\u064a\u0642"

    const-string v5, "Pomijaj dru\u017cyn\u0119"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0435 \u043d\u0430\u0432\u043e\u0434\u0438\u0442\u044c\u0441\u044f \u043d\u0430 \u0442\u0438\u043c\u043c\u0435\u0439\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ignorer le clan"

    const-string v7, "Klan \u00fcyelerini atla"

    const-string v1, "\u5ffd\u7565\u540c\u6c0f\u65cf"

    const-string v2, "Ignorar clan"

    const-string v3, "\u041d\u0435 \u0446\u0456\u043b\u0438\u0442\u0438\u0441\u044c \u0443 \u0441\u043e\u043a\u043b\u0430\u043d\u0456\u0432"

    const-string v4, "\u062a\u062c\u0627\u0647\u0644 \u0627\u0644\u0639\u0634\u064a\u0631\u0629"

    const-string v5, "Pomijaj klan"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0435 \u043d\u0430\u0432\u043e\u0434\u0438\u0442\u044c\u0441\u044f \u043d\u0430 \u0441\u043e\u043a\u043b\u0430\u043d\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Point"

    const-string v7, "Nokta"

    const-string v1, "\u7784\u51c6\u70b9"

    const-string v2, "Punto"

    const-string v3, "\u0422\u043e\u0447\u043a\u0430"

    const-string v4, "\u0627\u0644\u0646\u0642\u0637\u0629"

    const-string v5, "Punkt"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u043e\u0447\u043a\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choix de cible"

    const-string v7, "Hedef se\u00e7imi"

    const-string v1, "\u76ee\u6807\u9009\u62e9"

    const-string v2, "Selecci\u00f3n de objetivo"

    const-string v3, "\u0412\u0438\u0431\u0456\u0440 \u0446\u0456\u043b\u0456"

    const-string v4, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0647\u062f\u0641"

    const-string v5, "Wyb\u00f3r celu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u043e\u0440 \u0446\u0435\u043b\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Port\u00e9e de vis\u00e9e"

    const-string v7, "Ni\u015fan mesafesi"

    const-string v1, "\u7784\u51c6\u8ddd\u79bb"

    const-string v2, "Alcance AIM"

    const-string v3, "\u0414\u0430\u043b\u044c\u043d\u0456\u0441\u0442\u044c AIM"

    const-string v4, "\u0645\u062f\u0649 \u0627\u0644\u062a\u0635\u0648\u064a\u0628"

    const-string v5, "Zasi\u0119g AIM"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c AIM"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vis\u00e9e et activation"

    const-string v7, "Ni\u015fan ve etkinle\u015ftirme"

    const-string v1, "\u7784\u51c6\u4e0e\u6fc0\u6d3b"

    const-string v2, "Apuntado y activaci\u00f3n"

    const-string v3, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u043d\u044f \u0442\u0430 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0456\u044f"

    const-string v4, "\u0627\u0644\u062a\u0635\u0648\u064a\u0628 \u0648\u0627\u0644\u062a\u0641\u0639\u064a\u0644"

    const-string v5, "Celowanie i aktywacja"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u0438\u0435 \u0438 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Activation"

    const-string v7, "Etkinle\u015ftirme"

    const-string v1, "\u6fc0\u6d3b\u6761\u4ef6"

    const-string v2, "Activaci\u00f3n"

    const-string v3, "\u041a\u043e\u043b\u0438 \u043d\u0430\u0432\u043e\u0434\u0438\u0442\u0438\u0441\u044c"

    const-string v4, "\u0648\u0642\u062a \u0627\u0644\u062a\u0635\u0648\u064a\u0628"

    const-string v5, "Aktywacja"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u043e\u0433\u0434\u0430 \u043d\u0430\u0432\u043e\u0434\u0438\u0442\u044c\u0441\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Lissage"

    const-string v7, "Yumu\u015fakl\u0131k"

    const-string v1, "\u5e73\u6ed1\u5ea6"

    const-string v2, "Suavidad"

    const-string v3, "\u041f\u043b\u0430\u0432\u043d\u0456\u0441\u0442\u044c"

    const-string v4, "\u0627\u0644\u0633\u0644\u0627\u0633\u0629"

    const-string v5, "P\u0142ynno\u015b\u0107"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043b\u0430\u0432\u043d\u043e\u0441\u0442\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Anticipation"

    const-string v7, "\u00d6ng\u00f6r\u00fc"

    const-string v1, "\u63d0\u524d\u7784\u51c6"

    const-string v2, "Predicci\u00f3n"

    const-string v3, "\u041f\u0435\u0440\u0435\u0434\u0431\u0430\u0447\u0435\u043d\u043d\u044f"

    const-string v4, "\u0627\u0644\u062a\u0646\u0628\u0624"

    const-string v5, "Wyprzedzenie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0440\u0435\u0434\u0438\u043a\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Correction du d\u00e9lai (ms)"

    const-string v7, "Gecikme telafisi (ms)"

    const-string v1, "\u5ef6\u8fdf\u8865\u507f (\u6beb\u79d2)"

    const-string v2, "Compensaci\u00f3n (ms)"

    const-string v3, "\u041f\u043e\u043f\u0440\u0430\u0432\u043a\u0430 \u0437\u0430\u0442\u0440\u0438\u043c\u043a\u0438 (\u043c\u0441)"

    const-string v4, "\u062a\u0639\u0648\u064a\u0636 \u0627\u0644\u062a\u0623\u062e\u064a\u0631"

    const-string v5, "Korekta op\u00f3\u017anienia (ms)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043f\u0440\u0430\u0432\u043a\u0430 \u0437\u0430\u0434\u0435\u0440\u0436\u043a\u0438 (\u043c\u0441)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Affichage"

    const-string v7, "G\u00f6r\u00fcnt\u00fcleme"

    const-string v1, "\u663e\u793a"

    const-string v2, "Visualizaci\u00f3n"

    const-string v3, "\u0412\u0456\u0434\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u043d\u044f"

    const-string v4, "\u0627\u0644\u0639\u0631\u0636"

    const-string v5, "Wy\u015bwietlanie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0442\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Afficher le FOV"

    const-string v7, "FOV g\u00f6ster"

    const-string v1, "\u663e\u793a\u89c6\u91ce\u5708"

    const-string v2, "Mostrar FOV"

    const-string v3, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u0438 FOV"

    const-string v4, "\u0639\u0631\u0636 \u0645\u062c\u0627\u0644 \u0627\u0644\u0631\u0624\u064a\u0629"

    const-string v5, "Poka\u017c FOV"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c FOV"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9initialiser le mode"

    const-string v7, "Modu s\u0131f\u0131rla"

    const-string v1, "\u91cd\u7f6e\u6a21\u5f0f"

    const-string v2, "Restablecer modo"

    const-string v3, "\u0421\u043a\u0438\u043d\u0443\u0442\u0438 \u0440\u0435\u0436\u0438\u043c"

    const-string v4, "\u0625\u0639\u0627\u062f\u0629 \u0636\u0628\u0637 \u0627\u0644\u0648\u0636\u0639"

    const-string v5, "Resetuj tryb"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0440\u0435\u0436\u0438\u043c\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Seulement en vis\u00e9e"

    const-string v7, "Yaln\u0131z ni\u015fan al\u0131rken"

    const-string v1, "\u4ec5\u5f00\u955c\u65f6"

    const-string v2, "Solo con mira"

    const-string v3, "\u041b\u0438\u0448\u0435 \u0432 \u043f\u0440\u0438\u0446\u0456\u043b\u0456"

    const-string v4, "\u0639\u0646\u062f \u0627\u0644\u062a\u0635\u0648\u064a\u0628 \u0641\u0642\u0637"

    const-string v5, "Tylko przy celowaniu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u043e\u043b\u044c\u043a\u043e \u0432 \u043f\u0440\u0438\u0446\u0435\u043b\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Port\u00e9e du d\u00e9clencheur"

    const-string v7, "Tetik mesafesi"

    const-string v1, "\u5f00\u706b\u8ddd\u79bb"

    const-string v2, "Alcance del disparador"

    const-string v3, "\u0414\u0430\u043b\u044c\u043d\u0456\u0441\u0442\u044c \u0442\u0440\u0438\u0433\u0435\u0440\u0430"

    const-string v4, "\u0645\u062f\u0649 \u0627\u0644\u0632\u0646\u0627\u062f"

    const-string v5, "Zasi\u0119g spustu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0442\u0440\u0438\u0433\u0433\u0435\u0440\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Intervalle de tir (ms)"

    const-string v7, "At\u0131\u015f aral\u0131\u011f\u0131 (ms)"

    const-string v1, "\u5f00\u706b\u95f4\u9694 (\u6beb\u79d2)"

    const-string v2, "Intervalo de disparo (ms)"

    const-string v3, "\u0406\u043d\u0442\u0435\u0440\u0432\u0430\u043b \u043f\u043e\u0441\u0442\u0440\u0456\u043b\u0456\u0432 (\u043c\u0441)"

    const-string v4, "\u0641\u0627\u0635\u0644 \u0627\u0644\u0637\u0644\u0642\u0627\u062a"

    const-string v5, "Odst\u0119p strza\u0142\u00f3w (ms)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0418\u043d\u0442\u0435\u0440\u0432\u0430\u043b \u0432\u044b\u0441\u0442\u0440\u0435\u043b\u043e\u0432 (\u043c\u0441)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Effets de tir"

    const-string v7, "At\u0131\u015f efektleri"

    const-string v1, "\u5c04\u51fb\u6548\u679c"

    const-string v2, "Efectos de disparo"

    const-string v3, "\u0415\u0444\u0435\u043a\u0442\u0438 \u043f\u043e\u0441\u0442\u0440\u0456\u043b\u0456\u0432"

    const-string v4, "\u0645\u0624\u062b\u0631\u0627\u062a \u0627\u0644\u0637\u0644\u0642\u0627\u062a"

    const-string v5, "Efekty strza\u0142\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u042d\u0444\u0444\u0435\u043a\u0442\u044b \u0432\u044b\u0441\u0442\u0440\u0435\u043b\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Tra\u00e7antes"

    const-string v7, "Mermi izleri"

    const-string v1, "\u5f39\u9053\u7ebf"

    const-string v2, "Trazadoras"

    const-string v3, "\u0422\u0440\u0430\u0441\u0435\u0440\u0438 \u043f\u043e\u0441\u0442\u0440\u0456\u043b\u0456\u0432"

    const-string v4, "\u062e\u0637\u0648\u0637 \u0627\u0644\u0637\u0644\u0642\u0627\u062a"

    const-string v5, "Smugi strza\u0142\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0440\u0430\u0441\u0441\u0435\u0440\u044b \u0432\u044b\u0441\u0442\u0440\u0435\u043b\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Longueur si rat\u00e9 (m)"

    const-string v7, "Iskalama uzunlu\u011fu (m)"

    const-string v1, "\u672a\u547d\u4e2d\u957f\u5ea6 (\u7c73)"

    const-string v2, "Longitud al fallar (m)"

    const-string v3, "\u0414\u043e\u0432\u0436\u0438\u043d\u0430 \u043f\u0440\u043e\u043c\u0430\u0445\u0443 (\u043c)"

    const-string v4, "\u0637\u0648\u0644 \u0627\u0644\u062e\u0637 \u0639\u0646\u062f \u0627\u0644\u062e\u0637\u0623"

    const-string v5, "D\u0142ugo\u015b\u0107 przy pudle (m)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u043b\u0438\u043d\u0430 \u043f\u0440\u0438 \u043f\u0440\u043e\u043c\u0430\u0445\u0435 (\u043c)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Dur\u00e9e de la tra\u00e7ante (ms)"

    const-string v7, "\u0130z s\u00fcresi (ms)"

    const-string v1, "\u5f39\u9053\u663e\u793a\u65f6\u95f4"

    const-string v2, "Duraci\u00f3n del trazo (ms)"

    const-string v3, "\u0427\u0430\u0441 \u0442\u0440\u0430\u0441\u0435\u0440\u0430 (\u043c\u0441)"

    const-string v4, "\u0645\u062f\u0629 \u062e\u0637 \u0627\u0644\u0637\u0644\u0642\u0629"

    const-string v5, "Czas smugi (ms)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u0440\u0435\u043c\u044f \u0442\u0440\u0430\u0441\u0441\u0435\u0440\u0430 (\u043c\u0441)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "\u00c9paisseur de tra\u00e7ante"

    const-string v7, "\u0130z kal\u0131nl\u0131\u011f\u0131"

    const-string v1, "\u5f39\u9053\u7ebf\u5bbd"

    const-string v2, "Grosor del trazo"

    const-string v3, "\u0422\u043e\u0432\u0449\u0438\u043d\u0430 \u0442\u0440\u0430\u0441\u0435\u0440\u0430"

    const-string v4, "\u0633\u0645\u0643 \u062e\u0637 \u0627\u0644\u0637\u0644\u0642\u0629"

    const-string v5, "Grubo\u015b\u0107 smugi"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u043e\u043b\u0449\u0438\u043d\u0430 \u0442\u0440\u0430\u0441\u0441\u0435\u0440\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Grande marque d\u2019impact"

    const-string v7, "B\u00fcy\u00fck isabet i\u015fareti"

    const-string v1, "\u5927\u547d\u4e2d\u6807\u8bb0"

    const-string v2, "Marca de impacto grande"

    const-string v3, "\u0412\u0435\u043b\u0438\u043a\u0430 \u043c\u0456\u0442\u043a\u0430 \u0432\u043b\u0443\u0447\u0430\u043d\u043d\u044f"

    const-string v4, "\u0639\u0644\u0627\u0645\u0629 \u0625\u0635\u0627\u0628\u0629 \u0643\u0628\u064a\u0631\u0629"

    const-string v5, "Du\u017cy znacznik trafienia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u0440\u0443\u043f\u043d\u0430\u044f \u043c\u0435\u0442\u043a\u0430 \u043f\u043e\u043f\u0430\u0434\u0430\u043d\u0438\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Son d\u2019\u00e9limination"

    const-string v7, "\u00d6ld\u00fcrme sesi"

    const-string v1, "\u51fb\u6740\u97f3\u6548"

    const-string v2, "Sonido de eliminaci\u00f3n"

    const-string v3, "\u0417\u0432\u0443\u043a \u0432\u0431\u0438\u0432\u0441\u0442\u0432\u0430"

    const-string v4, "\u0635\u0648\u062a \u0627\u0644\u0642\u062a\u0644"

    const-string v5, "D\u017awi\u0119k eliminacji"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0417\u0432\u0443\u043a \u0443\u0431\u0438\u0439\u0441\u0442\u0432\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ressources et animaux"

    const-string v7, "Kaynaklar ve hayvanlar"

    const-string v1, "\u8d44\u6e90\u4e0e\u52a8\u7269"

    const-string v2, "Recursos y animales"

    const-string v3, "\u0420\u0435\u0441\u0443\u0440\u0441\u0438 \u0439 \u0442\u0432\u0430\u0440\u0438\u043d\u0438"

    const-string v4, "\u0627\u0644\u0645\u0648\u0627\u0631\u062f \u0648\u0627\u0644\u062d\u064a\u0648\u0627\u0646\u0627\u062a"

    const-string v5, "Zasoby i zwierz\u0119ta"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0420\u0435\u0441\u0443\u0440\u0441\u044b \u0438 \u0436\u0438\u0432\u043e\u0442\u043d\u044b\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Soufre"

    const-string v7, "K\u00fck\u00fcrt"

    const-string v1, "\u786b\u78fa"

    const-string v2, "Azufre"

    const-string v3, "\u0421\u0456\u0440\u043a\u0430"

    const-string v4, "\u0627\u0644\u0643\u0628\u0631\u064a\u062a"

    const-string v5, "Siarka"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0435\u0440\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Pierre"

    const-string v7, "Ta\u015f"

    const-string v1, "\u77f3\u5934"

    const-string v2, "Piedra"

    const-string v3, "\u041a\u0430\u043c\u0456\u043d\u044c"

    const-string v4, "\u0627\u0644\u062d\u062c\u0631"

    const-string v5, "Kamie\u0144"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u0430\u043c\u0435\u043d\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "M\u00e9tal"

    const-string v7, "Metal"

    const-string v1, "\u91d1\u5c5e"

    const-string v2, "Metal"

    const-string v3, "\u041c\u0435\u0442\u0430\u043b"

    const-string v4, "\u0627\u0644\u0645\u0639\u062f\u0646"

    const-string v5, "Metal"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0435\u0442\u0430\u043b\u043b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Bois"

    const-string v7, "Odun"

    const-string v1, "\u6728\u6750"

    const-string v2, "Madera"

    const-string v3, "\u0414\u0435\u0440\u0435\u0432\u043e"

    const-string v4, "\u0627\u0644\u062e\u0634\u0628"

    const-string v5, "Drewno"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0435\u0440\u0435\u0432\u043e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "M\u00e9tal de qualit\u00e9"

    const-string v7, "Y\u00fcksek kaliteli metal"

    const-string v1, "\u4f18\u8d28\u91d1\u5c5e"

    const-string v2, "Metal de calidad"

    const-string v3, "\u042f\u043a\u0456\u0441\u043d\u0438\u0439 \u043c\u0435\u0442\u0430\u043b"

    const-string v4, "\u0645\u0639\u062f\u0646 \u0639\u0627\u0644\u064a \u0627\u0644\u062c\u0648\u062f\u0629"

    const-string v5, "Metal wysokiej jako\u015bci"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0412\u041a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ferraille / barils"

    const-string v7, "Hurda / variller"

    const-string v1, "\u5e9f\u6599 / \u6cb9\u6876"

    const-string v2, "Chatarra / barriles"

    const-string v3, "\u0411\u0440\u0443\u0445\u0442 / \u0431\u043e\u0447\u043a\u0438"

    const-string v4, "\u062e\u0631\u062f\u0629 \u0648\u0628\u0631\u0627\u0645\u064a\u0644"

    const-string v5, "Z\u0142om / beczki"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043a\u0440\u0430\u043f / \u0431\u043e\u0447\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Noms des animaux"

    const-string v7, "Hayvan isimleri"

    const-string v1, "\u52a8\u7269\u540d\u79f0"

    const-string v2, "Animales con nombres"

    const-string v3, "\u0406\u043c\u0435\u043d\u0430 \u0442\u0432\u0430\u0440\u0438\u043d"

    const-string v4, "\u0623\u0633\u0645\u0627\u0621 \u0627\u0644\u062d\u064a\u0648\u0627\u0646\u0627\u062a"

    const-string v5, "Nazwy zwierz\u0105t"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0416\u0438\u0432\u043e\u0442\u043d\u044b\u0435 \u0441 \u0438\u043c\u0435\u043d\u0430\u043c\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Esp\u00e8ces animales"

    const-string v7, "Hayvan t\u00fcrleri"

    const-string v1, "\u52a8\u7269\u79cd\u7c7b"

    const-string v2, "Tipos de animales"

    const-string v3, "\u0412\u0438\u0434\u0438 \u0442\u0432\u0430\u0440\u0438\u043d"

    const-string v4, "\u0623\u0646\u0648\u0627\u0639 \u0627\u0644\u062d\u064a\u0648\u0627\u0646\u0627\u062a"

    const-string v5, "Gatunki zwierz\u0105t"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u0438\u0434\u044b \u0436\u0438\u0432\u043e\u0442\u043d\u044b\u0445"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ours"

    const-string v7, "Ay\u0131"

    const-string v1, "\u718a"

    const-string v2, "Oso"

    const-string v3, "\u0412\u0435\u0434\u043c\u0456\u0434\u044c"

    const-string v4, "\u062f\u0628"

    const-string v5, "Nied\u017awied\u017a"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0435\u0434\u0432\u0435\u0434\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Sanglier"

    const-string v7, "Yaban domuzu"

    const-string v1, "\u91ce\u732a"

    const-string v2, "Jabal\u00ed"

    const-string v3, "\u041a\u0430\u0431\u0430\u043d"

    const-string v4, "\u062e\u0646\u0632\u064a\u0631 \u0628\u0631\u064a"

    const-string v5, "Dzik"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u0430\u0431\u0430\u043d"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Loup"

    const-string v7, "Kurt"

    const-string v1, "\u72fc"

    const-string v2, "Lobo"

    const-string v3, "\u0412\u043e\u0432\u043a"

    const-string v4, "\u0630\u0626\u0628"

    const-string v5, "Wilk"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u043e\u043b\u043a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Cerf"

    const-string v7, "Geyik"

    const-string v1, "\u9e7f"

    const-string v2, "Ciervo"

    const-string v3, "\u041e\u043b\u0435\u043d\u044c"

    const-string v4, "\u063a\u0632\u0627\u0644"

    const-string v5, "Jele\u0144"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u043b\u0435\u043d\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Li\u00e8vre"

    const-string v7, "Tav\u015fan"

    const-string v1, "\u91ce\u5154"

    const-string v2, "Liebre"

    const-string v3, "\u0417\u0430\u0454\u0446\u044c"

    const-string v4, "\u0623\u0631\u0646\u0628"

    const-string v5, "Zaj\u0105c"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0417\u0430\u044f\u0446"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Poule"

    const-string v7, "Tavuk"

    const-string v1, "\u9e21"

    const-string v2, "Gallina"

    const-string v3, "\u041a\u0443\u0440\u043a\u0430"

    const-string v4, "\u062f\u062c\u0627\u062c\u0629"

    const-string v5, "Kura"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u0443\u0440\u0438\u0446\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Animal"

    const-string v7, "Hayvan"

    const-string v1, "\u52a8\u7269"

    const-string v2, "Animal"

    const-string v3, "\u0422\u0432\u0430\u0440\u0438\u043d\u0430"

    const-string v4, "\u062d\u064a\u0648\u0627\u0646"

    const-string v5, "Zwierz\u0119"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0416\u0438\u0432\u043e\u0442\u043d\u043e\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Objets et textures"

    const-string v7, "Nesneler ve dokular"

    const-string v1, "\u7269\u4f53\u4e0e\u7eb9\u7406"

    const-string v2, "Objetos y texturas"

    const-string v3, "\u041e\u0431\u2019\u0454\u043a\u0442\u0438 \u0439 \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u0438"

    const-string v4, "\u0627\u0644\u0639\u0646\u0627\u0635\u0631 \u0648\u0627\u0644\u062e\u0627\u0645\u0627\u062a"

    const-string v5, "Obiekty i tekstury"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0431\u044a\u0435\u043a\u0442\u044b \u0438 \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Afficher"

    const-string v7, "G\u00f6ster"

    const-string v1, "\u663e\u793a\u65b9\u5f0f"

    const-string v2, "Mostrar"

    const-string v3, "\u041f\u043e\u043a\u0430\u0437\u0443\u0432\u0430\u0442\u0438"

    const-string v4, "\u0625\u0638\u0647\u0627\u0631"

    const-string v5, "Poka\u017c"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Distance des objets"

    const-string v7, "Nesne mesafesi"

    const-string v1, "\u7269\u4f53\u8ddd\u79bb"

    const-string v2, "Distancia a objetos"

    const-string v3, "\u0412\u0456\u0434\u0441\u0442\u0430\u043d\u044c \u0434\u043e \u043e\u0431\u2019\u0454\u043a\u0442\u0456\u0432"

    const-string v4, "\u0645\u0633\u0627\u0641\u0629 \u0627\u0644\u0639\u0646\u0627\u0635\u0631"

    const-string v5, "Odleg\u0142o\u015b\u0107 obiekt\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0438\u0441\u0442\u0430\u043d\u0446\u0438\u044f \u0434\u043e \u043e\u0431\u044a\u0435\u043a\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Port\u00e9e des objets"

    const-string v7, "Nesne menzili"

    const-string v1, "\u7269\u4f53\u8303\u56f4"

    const-string v2, "Alcance de objetos"

    const-string v3, "\u0414\u0430\u043b\u044c\u043d\u0456\u0441\u0442\u044c \u043e\u0431\u2019\u0454\u043a\u0442\u0456\u0432"

    const-string v4, "\u0645\u062f\u0649 \u0627\u0644\u0639\u0646\u0627\u0635\u0631"

    const-string v5, "Zasi\u0119g obiekt\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043e\u0431\u044a\u0435\u043a\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Maximum \u00e0 l\u2019\u00e9cran"

    const-string v7, "Ekrandaki \u00fcst s\u0131n\u0131r"

    const-string v1, "\u5c4f\u5e55\u6570\u91cf\u4e0a\u9650"

    const-string v2, "M\u00e1ximo en pantalla"

    const-string v3, "\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c \u043d\u0430 \u0435\u043a\u0440\u0430\u043d\u0456"

    const-string v4, "\u0627\u0644\u062d\u062f \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629"

    const-string v5, "Maksimum na ekranie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Butin des joueurs"

    const-string v7, "Oyuncu ganimeti"

    const-string v1, "\u73a9\u5bb6\u6389\u843d\u7269"

    const-string v2, "Bot\u00edn de jugadores"

    const-string v3, "\u041b\u0443\u0442 \u0437\u0430\u0433\u0438\u0431\u043b\u0438\u0445"

    const-string v4, "\u063a\u0646\u0627\u0626\u0645 \u0627\u0644\u0644\u0627\u0639\u0628\u064a\u0646"

    const-string v5, "\u0141up poleg\u0142ych"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041b\u0443\u0442 \u043f\u043e\u0433\u0438\u0431\u0448\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Petits coffres"

    const-string v7, "K\u00fc\u00e7\u00fck sand\u0131klar"

    const-string v1, "\u5c0f\u7bb1\u5b50"

    const-string v2, "Cofres peque\u00f1os"

    const-string v3, "\u041c\u0430\u043b\u0456 \u0441\u043a\u0440\u0438\u043d\u0456"

    const-string v4, "\u0635\u0646\u0627\u062f\u064a\u0642 \u0635\u063a\u064a\u0631\u0629"

    const-string v5, "Ma\u0142e skrzynie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0430\u043b\u0435\u043d\u044c\u043a\u0438\u0435 \u0441\u0443\u043d\u0434\u0443\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Grands coffres"

    const-string v7, "B\u00fcy\u00fck sand\u0131klar"

    const-string v1, "\u5927\u7bb1\u5b50"

    const-string v2, "Cofres grandes"

    const-string v3, "\u0412\u0435\u043b\u0438\u043a\u0456 \u0441\u043a\u0440\u0438\u043d\u0456"

    const-string v4, "\u0635\u0646\u0627\u062f\u064a\u0642 \u0643\u0628\u064a\u0631\u0629"

    const-string v5, "Du\u017ce skrzynie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u043e\u043b\u044c\u0448\u0438\u0435 \u0441\u0443\u043d\u0434\u0443\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Armoires"

    const-string v7, "Dolaplar"

    const-string v1, "\u5de5\u5177\u67dc"

    const-string v2, "Armarios"

    const-string v3, "\u0428\u0430\u0444\u0438"

    const-string v4, "\u0627\u0644\u062e\u0632\u0627\u0626\u0646"

    const-string v5, "Szafki"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0428\u043a\u0430\u0444\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "V\u00e9hicules"

    const-string v7, "Ara\u00e7lar"

    const-string v1, "\u8f66\u8f86"

    const-string v2, "Veh\u00edculos"

    const-string v3, "\u041c\u0430\u0448\u0438\u043d\u0438"

    const-string v4, "\u0627\u0644\u0645\u0631\u0643\u0628\u0627\u062a"

    const-string v5, "Pojazdy"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0430\u0448\u0438\u043d\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Tourelles"

    const-string v7, "Taretler"

    const-string v1, "\u70ae\u5854"

    const-string v2, "Torretas"

    const-string v3, "\u0422\u0443\u0440\u0435\u043b\u0456"

    const-string v4, "\u0627\u0644\u0623\u0628\u0631\u0627\u062c"

    const-string v5, "Wie\u017cyczki"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0443\u0440\u0435\u043b\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Jour visuel"

    const-string v7, "G\u00f6rsel g\u00fcnd\u00fcz"

    const-string v1, "\u767d\u663c\u6548\u679c"

    const-string v2, "D\u00eda visual"

    const-string v3, "\u0412\u0456\u0437\u0443\u0430\u043b\u044c\u043d\u0438\u0439 \u0434\u0435\u043d\u044c"

    const-string v4, "\u0646\u0647\u0627\u0631 \u0645\u0631\u0626\u064a"

    const-string v5, "Wizualny dzie\u0144"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u0438\u0437\u0443\u0430\u043b\u044c\u043d\u044b\u0439 \u0434\u0435\u043d\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ciel color\u00e9"

    const-string v7, "Renkli g\u00f6ky\u00fcz\u00fc"

    const-string v1, "\u81ea\u5b9a\u4e49\u5929\u7a7a"

    const-string v2, "Cielo personalizado"

    const-string v3, "\u041a\u043e\u043b\u044c\u043e\u0440\u043e\u0432\u0435 \u043d\u0435\u0431\u043e"

    const-string v4, "\u0633\u0645\u0627\u0621 \u0645\u0644\u0648\u0646\u0629"

    const-string v5, "Kolorowe niebo"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0426\u0432\u0435\u0442\u043d\u043e\u0435 \u043d\u0435\u0431\u043e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Compteur de joueurs"

    const-string v7, "Oyuncu ve bot sayac\u0131"

    const-string v1, "\u73a9\u5bb6\u4e0e\u673a\u5668\u4eba\u8ba1\u6570"

    const-string v2, "Contador de jugadores"

    const-string v3, "\u041b\u0456\u0447\u0438\u043b\u044c\u043d\u0438\u043a \u0433\u0440\u0430\u0432\u0446\u0456\u0432 \u0456 \u0431\u043e\u0442\u0456\u0432"

    const-string v4, "\u0639\u062f\u0627\u062f \u0627\u0644\u0644\u0627\u0639\u0628\u064a\u0646"

    const-string v5, "Licznik graczy i bot\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0447\u0451\u0442\u0447\u0438\u043a \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0438 \u0431\u043e\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Filigrane"

    const-string v7, "Filigran"

    const-string v1, "\u6c34\u5370"

    const-string v2, "Marca de agua"

    const-string v3, "\u0412\u043e\u0434\u044f\u043d\u0438\u0439 \u0437\u043d\u0430\u043a"

    const-string v4, "\u0627\u0644\u0639\u0644\u0627\u0645\u0629 \u0627\u0644\u0645\u0627\u0626\u064a\u0629"

    const-string v5, "Znak wodny"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u0430\u0442\u0435\u0440\u043c\u0430\u0440\u043a\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Assombrir le fond"

    const-string v7, "Arka plan\u0131 karart"

    const-string v1, "\u80cc\u666f\u53d8\u6697"

    const-string v2, "Oscurecer fondo"

    const-string v3, "\u0417\u0430\u0442\u0435\u043c\u043d\u044e\u0432\u0430\u0442\u0438 \u0442\u043b\u043e"

    const-string v4, "\u062a\u0639\u062a\u064a\u0645 \u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    const-string v5, "Przyciemnij t\u0142o"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0417\u0430\u0442\u0435\u043c\u043d\u044f\u0442\u044c \u0444\u043e\u043d"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ouvrir le menu"

    const-string v7, "Men\u00fcy\u00fc a\u00e7"

    const-string v1, "\u6253\u5f00\u83dc\u5355"

    const-string v2, "Abrir men\u00fa"

    const-string v3, "\u0412\u0456\u0434\u043a\u0440\u0438\u0432\u0430\u0442\u0438 \u043c\u0435\u043d\u044e"

    const-string v4, "\u0641\u062a\u062d \u0627\u0644\u0642\u0627\u0626\u0645\u0629"

    const-string v5, "Otw\u00f3rz menu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u043c\u0435\u043d\u044e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Arr\u00eater le logiciel"

    const-string v7, "Yaz\u0131l\u0131m\u0131 durdur"

    const-string v1, "\u505c\u6b62\u7a0b\u5e8f"

    const-string v2, "Detener aplicaci\u00f3n"

    const-string v3, "\u0417\u0443\u043f\u0438\u043d\u0438\u0442\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u0443"

    const-string v4, "\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    const-string v5, "Zatrzymaj program"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u043e\u0444\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Limite de FPS"

    const-string v7, "Oyun FPS s\u0131n\u0131r\u0131"

    const-string v1, "\u9650\u5236\u5e27\u7387"

    const-string v2, "Limitar FPS"

    const-string v3, "\u041b\u0456\u043c\u0456\u0442 FPS \u0433\u0440\u0438"

    const-string v4, "\u062d\u062f \u0627\u0644\u0625\u0637\u0627\u0631\u0627\u062a"

    const-string v5, "Limit FPS gry"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041b\u0438\u043c\u0438\u0442 FPS \u0438\u0433\u0440\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "FPS maximum"

    const-string v7, "En y\u00fcksek FPS"

    const-string v1, "\u6700\u9ad8\u5e27\u7387"

    const-string v2, "FPS m\u00e1ximos"

    const-string v3, "\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c FPS"

    const-string v4, "\u0623\u0642\u0635\u0649 \u0625\u0637\u0627\u0631\u0627\u062a"

    const-string v5, "Maksimum FPS"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c FPS"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Informations de d\u00e9bogage"

    const-string v7, "Hata ay\u0131klama bilgisi"

    const-string v1, "\u8c03\u8bd5\u4fe1\u606f"

    const-string v2, "Informaci\u00f3n de depuraci\u00f3n"

    const-string v3, "\u041d\u0430\u043b\u0430\u0433\u043e\u0434\u0436\u0435\u043d\u043d\u044f"

    const-string v4, "\u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0627\u0644\u062a\u0634\u062e\u064a\u0635"

    const-string v5, "Informacje debugowania"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0442\u043b\u0430\u0434\u043e\u0447\u043d\u0430\u044f \u0438\u043d\u0444\u043e\u0440\u043c\u0430\u0446\u0438\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Mod\u00e8le du personnage"

    const-string v7, "Karakter modeli"

    const-string v1, "\u89d2\u8272\u6a21\u578b"

    const-string v2, "Modelo de personaje"

    const-string v3, "\u041c\u043e\u0434\u0435\u043b\u044c \u043f\u0435\u0440\u0441\u043e\u043d\u0430\u0436\u0430"

    const-string v4, "\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0634\u062e\u0635\u064a\u0629"

    const-string v5, "Model postaci"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u043e\u0434\u0435\u043b\u044c \u043f\u0435\u0440\u0441\u043e\u043d\u0430\u0436\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Normal"

    const-string v7, "Normal"

    const-string v1, "\u9ed8\u8ba4"

    const-string v2, "Normal"

    const-string v3, "\u0417\u0432\u0438\u0447\u0430\u0439\u043d\u0430"

    const-string v4, "\u0639\u0627\u062f\u064a"

    const-string v5, "Zwyk\u0142y"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0431\u044b\u0447\u043d\u0430\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Patrick"

    const-string v7, "Patrick"

    const-string v1, "\u6d3e\u5927\u661f"

    const-string v2, "Patricio"

    const-string v3, "\u041f\u0430\u0442\u0440\u0456\u043a"

    const-string v4, "\u0628\u0633\u064a\u0637"

    const-string v5, "Patryk"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0430\u0442\u0440\u0438\u043a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Bob l\u2019\u00e9ponge"

    const-string v7, "S\u00fcnger Bob"

    const-string v1, "\u6d77\u7ef5\u5b9d\u5b9d"

    const-string v2, "Bob Esponja"

    const-string v3, "\u0413\u0443\u0431\u043a\u0430 \u0411\u043e\u0431"

    const-string v4, "\u0633\u0628\u0648\u0646\u062c \u0628\u0648\u0628"

    const-string v5, "SpongeBob"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043f\u0430\u043d\u0447 \u0411\u043e\u0431"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Cam\u00e9ra libre"

    const-string v7, "Serbest kamera"

    const-string v1, "\u81ea\u7531\u89c6\u89d2"

    const-string v2, "C\u00e1mara libre"

    const-string v3, "\u0412\u0456\u043b\u044c\u043d\u0430 \u043a\u0430\u043c\u0435\u0440\u0430"

    const-string v4, "\u0643\u0627\u0645\u064a\u0631\u0627 \u062d\u0631\u0629"

    const-string v5, "Wolna kamera"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0432\u043e\u0431\u043e\u0434\u043d\u0430\u044f \u043a\u0430\u043c\u0435\u0440\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Bouton cam\u00e9ra libre"

    const-string v7, "Serbest kamera d\u00fc\u011fmesi"

    const-string v1, "\u81ea\u7531\u89c6\u89d2\u6309\u94ae"

    const-string v2, "Bot\u00f3n de c\u00e1mara libre"

    const-string v3, "\u041a\u043d\u043e\u043f\u043a\u0430 \u0432\u0456\u043b\u044c\u043d\u043e\u0457 \u043a\u0430\u043c\u0435\u0440\u0438"

    const-string v4, "\u0632\u0631 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627 \u0627\u0644\u062d\u0631\u0629"

    const-string v5, "Przycisk wolnej kamery"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u043d\u043e\u043f\u043a\u0430 \u0444\u0440\u0438\u043a\u0430\u043c\u0430 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vitesse de cam\u00e9ra"

    const-string v7, "Kamera h\u0131z\u0131"

    const-string v1, "\u76f8\u673a\u901f\u5ea6"

    const-string v2, "Velocidad de c\u00e1mara"

    const-string v3, "\u0428\u0432\u0438\u0434\u043a\u0456\u0441\u0442\u044c \u043a\u0430\u043c\u0435\u0440\u0438"

    const-string v4, "\u0633\u0631\u0639\u0629 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    const-string v5, "Pr\u0119dko\u015b\u0107 kamery"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u044c \u043a\u0430\u043c\u0435\u0440\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "FOV personnalis\u00e9"

    const-string v7, "\u00d6zel kamera FOV"

    const-string v1, "\u81ea\u5b9a\u4e49\u89c6\u91ce"

    const-string v2, "FOV personalizado"

    const-string v3, "\u0412\u043b\u0430\u0441\u043d\u0438\u0439 FOV"

    const-string v4, "\u0645\u062c\u0627\u0644 \u0631\u0624\u064a\u0629 \u0645\u062e\u0635\u0635"

    const-string v5, "W\u0142asne FOV"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0432\u043e\u0439 FOV \u043a\u0430\u043c\u0435\u0440\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Angle de vue"

    const-string v7, "G\u00f6r\u00fc\u015f a\u00e7\u0131s\u0131"

    const-string v1, "\u89c6\u91ce\u89d2\u5ea6"

    const-string v2, "\u00c1ngulo de visi\u00f3n"

    const-string v3, "\u041a\u0443\u0442 \u043e\u0433\u043b\u044f\u0434\u0443"

    const-string v4, "\u0632\u0627\u0648\u064a\u0629 \u0627\u0644\u0631\u0624\u064a\u0629"

    const-string v5, "K\u0105t widzenia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0423\u0433\u043e\u043b \u043e\u0431\u0437\u043e\u0440\u0430 \u043a\u0430\u043c\u0435\u0440\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Troisi\u00e8me personne"

    const-string v7, "\u00dc\u00e7\u00fcnc\u00fc \u015fah\u0131s"

    const-string v1, "\u7b2c\u4e09\u4eba\u79f0"

    const-string v2, "Tercera persona"

    const-string v3, "\u0422\u0440\u0435\u0442\u044f \u043e\u0441\u043e\u0431\u0430"

    const-string v4, "\u0645\u0646\u0638\u0648\u0631 \u062b\u0627\u0644\u062b"

    const-string v5, "Trzecia osoba"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0440\u0435\u0442\u044c\u0435 \u043b\u0438\u0446\u043e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Distance cam\u00e9ra (cm)"

    const-string v7, "Kamera mesafesi (cm)"

    const-string v1, "\u76f8\u673a\u8ddd\u79bb (\u5398\u7c73)"

    const-string v2, "Distancia de c\u00e1mara (cm)"

    const-string v3, "\u0412\u0456\u0434\u0441\u0442\u0430\u043d\u044c \u043a\u0430\u043c\u0435\u0440\u0438 (\u0441\u043c)"

    const-string v4, "\u0645\u0633\u0627\u0641\u0629 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    const-string v5, "Odleg\u0142o\u015b\u0107 kamery (cm)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u0438\u0441\u0442\u0430\u043d\u0446\u0438\u044f \u043a\u0430\u043c\u0435\u0440\u044b (\u0441\u043c)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Hauteur cam\u00e9ra (cm)"

    const-string v7, "Kamera y\u00fcksekli\u011fi (cm)"

    const-string v1, "\u76f8\u673a\u9ad8\u5ea6 (\u5398\u7c73)"

    const-string v2, "Altura de c\u00e1mara (cm)"

    const-string v3, "\u0412\u0438\u0441\u043e\u0442\u0430 \u043a\u0430\u043c\u0435\u0440\u0438 (\u0441\u043c)"

    const-string v4, "\u0627\u0631\u062a\u0641\u0627\u0639 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    const-string v5, "Wysoko\u015b\u0107 kamery (cm)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0441\u043e\u0442\u0430 \u043a\u0430\u043c\u0435\u0440\u044b (\u0441\u043c)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "D\u00e9calage \u00e9paule (cm)"

    const-string v7, "Omuz kaymas\u0131 (cm)"

    const-string v1, "\u80a9\u90e8\u504f\u79fb (\u5398\u7c73)"

    const-string v2, "Desplazamiento lateral (cm)"

    const-string v3, "\u0417\u0441\u0443\u0432 \u043f\u043b\u0435\u0447\u0430 (\u0441\u043c)"

    const-string v4, "\u0625\u0632\u0627\u062d\u0629 \u0627\u0644\u0643\u062a\u0641"

    const-string v5, "Przesuni\u0119cie ramienia (cm)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043c\u0435\u0449\u0435\u043d\u0438\u0435 \u043f\u043b\u0435\u0447\u0430 (\u0441\u043c)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Acc\u00e9l\u00e9ration du mouvement"

    const-string v7, "Hareket h\u0131zland\u0131rma"

    const-string v1, "\u79fb\u52a8\u52a0\u901f"

    const-string v2, "Acelerar movimiento"

    const-string v3, "\u041f\u0440\u0438\u0441\u043a\u043e\u0440\u0435\u043d\u043d\u044f \u0440\u0443\u0445\u0443"

    const-string v4, "\u062a\u0633\u0631\u064a\u0639 \u0627\u0644\u062d\u0631\u0643\u0629"

    const-string v5, "Przyspieszenie ruchu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0423\u0441\u043a\u043e\u0440\u0435\u043d\u0438\u0435 \u0434\u0432\u0438\u0436\u0435\u043d\u0438\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vitesse de d\u00e9placement"

    const-string v7, "Y\u00fcr\u00fcme ve ko\u015fma h\u0131z\u0131"

    const-string v1, "\u79fb\u52a8\u901f\u5ea6"

    const-string v2, "Velocidad de movimiento"

    const-string v3, "\u0428\u0432\u0438\u0434\u043a\u0456\u0441\u0442\u044c \u0440\u0443\u0445\u0443"

    const-string v4, "\u0633\u0631\u0639\u0629 \u0627\u0644\u062d\u0631\u0643\u0629"

    const-string v5, "Pr\u0119dko\u015b\u0107 ruchu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u044c \u0445\u043e\u0434\u044c\u0431\u044b \u0438 \u0431\u0435\u0433\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ramassage rapide"

    const-string v7, "H\u0131zl\u0131 toplama"

    const-string v1, "\u5feb\u901f\u62fe\u53d6"

    const-string v2, "Recogida r\u00e1pida"

    const-string v3, "\u0428\u0432\u0438\u0434\u043a\u0438\u0439 \u043f\u0456\u0434\u0431\u0456\u0440"

    const-string v4, "\u0627\u0644\u062a\u0642\u0627\u0637 \u0633\u0631\u064a\u0639"

    const-string v5, "Szybkie zbieranie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u044b\u0441\u0442\u0440\u044b\u0439 \u043f\u043e\u0434\u0431\u043e\u0440"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9colte et ramassage"

    const-string v7, "Toplama ve ganimet"

    const-string v1, "\u91c7\u96c6\u4e0e\u62fe\u53d6"

    const-string v2, "Recolecci\u00f3n y bot\u00edn"

    const-string v3, "\u0424\u0430\u0440\u043c \u0456 \u043f\u0456\u0434\u0431\u0456\u0440"

    const-string v4, "\u0627\u0644\u062c\u0645\u0639 \u0648\u0627\u0644\u0627\u0644\u062a\u0642\u0627\u0637"

    const-string v5, "Zbieranie i \u0142up"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0444\u0430\u0440\u043c\u043e\u043c \u0438 \u043f\u043e\u0434\u0431\u043e\u0440\u043e\u043c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Afficher les coordonn\u00e9es"

    const-string v7, "Koordinatlar\u0131 g\u00f6ster"

    const-string v1, "\u663e\u793a\u5750\u6807"

    const-string v2, "Mostrar coordenadas"

    const-string v3, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u0438 \u043a\u043e\u043e\u0440\u0434\u0438\u043d\u0430\u0442\u0438"

    const-string v4, "\u0639\u0631\u0636 \u0627\u0644\u0625\u062d\u062f\u0627\u062b\u064a\u0627\u062a"

    const-string v5, "Poka\u017c wsp\u00f3\u0142rz\u0119dne"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u043a\u043e\u043e\u0440\u0434\u0438\u043d\u0430\u0442\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Quoi r\u00e9colter"

    const-string v7, "Ne toplans\u0131n"

    const-string v1, "\u91c7\u96c6\u5185\u5bb9"

    const-string v2, "Qu\u00e9 recolectar"

    const-string v3, "\u0429\u043e \u0434\u043e\u0431\u0443\u0432\u0430\u0442\u0438"

    const-string v4, "\u0645\u0648\u0627\u0631\u062f \u0627\u0644\u062c\u0645\u0639"

    const-string v5, "Co zbiera\u0107"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0427\u0442\u043e \u0434\u043e\u0431\u044b\u0432\u0430\u0442\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Soigner si PV sous (%)"

    const-string v7, "HP e\u015fi\u011finde iyile\u015ftir (%)"

    const-string v1, "\u6cbb\u7597\u751f\u547d\u9608\u503c (%)"

    const-string v2, "Curar por debajo de (%)"

    const-string v3, "\u041b\u0456\u043a\u0443\u0432\u0430\u0442\u0438 \u043f\u0440\u0438 HP \u043d\u0438\u0436\u0447\u0435 (%)"

    const-string v4, "\u062d\u062f \u0627\u0644\u0635\u062d\u0629 \u0644\u0644\u0639\u0644\u0627\u062c"

    const-string v5, "Lecz poni\u017cej HP (%)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041b\u0435\u0447\u0438\u0442\u044c \u043f\u0440\u0438 HP \u043d\u0438\u0436\u0435 (%)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Pause entre soins (ms)"

    const-string v7, "\u0130yile\u015fme aral\u0131\u011f\u0131 (ms)"

    const-string v1, "\u6cbb\u7597\u95f4\u9694"

    const-string v2, "Pausa de curaci\u00f3n (ms)"

    const-string v3, "\u041f\u0430\u0443\u0437\u0430 \u043b\u0456\u043a\u0443\u0432\u0430\u043d\u043d\u044f (\u043c\u0441)"

    const-string v4, "\u0641\u0627\u0635\u0644 \u0627\u0644\u0639\u0644\u0627\u062c"

    const-string v5, "Przerwa leczenia (ms)"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0430\u0443\u0437\u0430 \u043c\u0435\u0436\u0434\u0443 \u043b\u0435\u0447\u0435\u043d\u0438\u0435\u043c (\u043c\u0441)"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choisir la trousse"

    const-string v7, "\u0130lk yard\u0131m \u00e7antas\u0131 se\u00e7"

    const-string v1, "\u9009\u62e9\u533b\u7597\u5305"

    const-string v2, "Elegir botiqu\u00edn"

    const-string v3, "\u0412\u0438\u0431\u0440\u0430\u0442\u0438 \u0430\u043f\u0442\u0435\u0447\u043a\u0443"

    const-string v4, "\u0627\u062e\u062a\u0631 \u062d\u0642\u064a\u0628\u0629 \u0627\u0644\u0639\u0644\u0627\u062c"

    const-string v5, "Wybierz apteczk\u0119"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0430\u043f\u0442\u0435\u0447\u043a\u0443"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choisir l\u2019utilisation"

    const-string v7, "Kullan\u0131m d\u00fc\u011fmesi se\u00e7"

    const-string v1, "\u9009\u62e9\u4f7f\u7528\u6309\u94ae"

    const-string v2, "Elegir bot\u00f3n de uso"

    const-string v3, "\u0412\u0438\u0431\u0440\u0430\u0442\u0438 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u0432\u0430\u043d\u043d\u044f"

    const-string v4, "\u0627\u062e\u062a\u0631 \u0632\u0631 \u0627\u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645"

    const-string v5, "Wybierz u\u017cycie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u0438\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choisir le joystick"

    const-string v7, "Kumanda kolunu se\u00e7"

    const-string v1, "\u9009\u62e9\u6447\u6746"

    const-string v2, "Elegir joystick"

    const-string v3, "\u0412\u0438\u0431\u0440\u0430\u0442\u0438 \u0434\u0436\u043e\u0439\u0441\u0442\u0438\u043a"

    const-string v4, "\u0627\u062e\u062a\u0631 \u0639\u0635\u0627 \u0627\u0644\u062a\u062d\u0643\u0645"

    const-string v5, "Wybierz joystick"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0434\u0436\u043e\u0439\u0441\u0442\u0438\u043a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choisir la rotation"

    const-string v7, "D\u00f6n\u00fc\u015f alan\u0131n\u0131 se\u00e7"

    const-string v1, "\u9009\u62e9\u89c6\u89d2\u533a\u57df"

    const-string v2, "Elegir zona de giro"

    const-string v3, "\u0412\u0438\u0431\u0440\u0430\u0442\u0438 \u043f\u043e\u0432\u043e\u0440\u043e\u0442"

    const-string v4, "\u0627\u062e\u062a\u0631 \u0645\u0646\u0637\u0642\u0629 \u0627\u0644\u062f\u0648\u0631\u0627\u0646"

    const-string v5, "Wybierz obr\u00f3t"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043f\u043e\u0432\u043e\u0440\u043e\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choisir l\u2019attaque"

    const-string v7, "Vuru\u015f se\u00e7"

    const-string v1, "\u9009\u62e9\u653b\u51fb\u6309\u94ae"

    const-string v2, "Elegir ataque"

    const-string v3, "\u0412\u0438\u0431\u0440\u0430\u0442\u0438 \u0443\u0434\u0430\u0440"

    const-string v4, "\u0627\u062e\u062a\u0631 \u0627\u0644\u0647\u062c\u0648\u0645"

    const-string v5, "Wybierz atak"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0443\u0434\u0430\u0440"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choisir le bouton de tir"

    const-string v7, "Ate\u015f d\u00fc\u011fmesi se\u00e7"

    const-string v1, "\u9009\u62e9\u5f00\u706b\u6309\u94ae"

    const-string v2, "Elegir bot\u00f3n de disparo"

    const-string v3, "\u0412\u0438\u0431\u0440\u0430\u0442\u0438 \u043a\u043d\u043e\u043f\u043a\u0443 \u0432\u043e\u0433\u043d\u044e"

    const-string v4, "\u0627\u062e\u062a\u0631 \u0632\u0631 \u0627\u0644\u0625\u0637\u0644\u0627\u0642"

    const-string v5, "Wybierz przycisk ognia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043a\u043d\u043e\u043f\u043a\u0443 \u043e\u0433\u043d\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "D\u00e9placer la zone tactile"

    const-string v7, "Dokunmatik AIM alan\u0131n\u0131 ta\u015f\u0131"

    const-string v1, "\u79fb\u52a8\u89e6\u63a7\u7784\u51c6\u533a"

    const-string v2, "Mover zona AIM t\u00e1ctil"

    const-string v3, "\u041f\u0435\u0440\u0435\u043c\u0456\u0441\u0442\u0438\u0442\u0438 \u0437\u043e\u043d\u0443 AIM"

    const-string v4, "\u0627\u0646\u0642\u0644 \u0645\u0646\u0637\u0642\u0629 \u0627\u0644\u0644\u0645\u0633"

    const-string v5, "Przenie\u015b obszar AIM"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0435\u0440\u0435\u043c\u0435\u0441\u0442\u0438\u0442\u044c \u043e\u0431\u043b\u0430\u0441\u0442\u044c \u0442\u0430\u0447 AIM"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Glissez la zone tactile"

    const-string v7, "AIM alan\u0131n\u0131 s\u00fcr\u00fckle"

    const-string v1, "\u62d6\u52a8\u89e6\u63a7\u533a\u57df"

    const-string v2, "Arrastra la zona AIM"

    const-string v3, "\u041f\u0435\u0440\u0435\u0442\u044f\u0433\u043d\u0438 \u0437\u043e\u043d\u0443 AIM"

    const-string v4, "\u0627\u0633\u062d\u0628 \u0645\u0646\u0637\u0642\u0629 \u0627\u0644\u0644\u0645\u0633"

    const-string v5, "Przeci\u0105gnij obszar AIM"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0435\u0440\u0435\u0442\u0430\u0449\u0438 \u043e\u0431\u043b\u0430\u0441\u0442\u044c \u0442\u0430\u0447 AIM"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Sensibilit\u00e9 tactile"

    const-string v7, "Dokunmatik hassasiyet"

    const-string v1, "\u89e6\u63a7\u7075\u654f\u5ea6"

    const-string v2, "Sensibilidad t\u00e1ctil"

    const-string v3, "\u0427\u0443\u0442\u043b\u0438\u0432\u0456\u0441\u0442\u044c \u0442\u0430\u0447 AIM"

    const-string v4, "\u062d\u0633\u0627\u0633\u064a\u0629 \u0627\u0644\u0644\u0645\u0633"

    const-string v5, "Czu\u0142o\u015b\u0107 dotyku"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0427\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0442\u0430\u0447 AIM"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Enregistrer"

    const-string v7, "Ayarlar\u0131 kaydet"

    const-string v1, "\u4fdd\u5b58\u8bbe\u7f6e"

    const-string v2, "Guardar ajustes"

    const-string v3, "\u0417\u0431\u0435\u0440\u0435\u0433\u0442\u0438 \u043d\u0430\u043b\u0430\u0448\u0442\u0443\u0432\u0430\u043d\u043d\u044f"

    const-string v4, "\u062d\u0641\u0638 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    const-string v5, "Zapisz ustawienia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Charger les r\u00e9glages"

    const-string v7, "Ayarlar\u0131 y\u00fckle"

    const-string v1, "\u52a0\u8f7d\u8bbe\u7f6e"

    const-string v2, "Cargar ajustes"

    const-string v3, "\u0417\u0430\u0432\u0430\u043d\u0442\u0430\u0436\u0438\u0442\u0438 \u043d\u0430\u043b\u0430\u0448\u0442\u0443\u0432\u0430\u043d\u043d\u044f"

    const-string v4, "\u062a\u062d\u0645\u064a\u0644 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    const-string v5, "Wczytaj ustawienia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9initialiser"

    const-string v7, "Ayarlar\u0131 s\u0131f\u0131rla"

    const-string v1, "\u91cd\u7f6e\u8bbe\u7f6e"

    const-string v2, "Restablecer ajustes"

    const-string v3, "\u0421\u043a\u0438\u043d\u0443\u0442\u0438 \u043d\u0430\u043b\u0430\u0448\u0442\u0443\u0432\u0430\u043d\u043d\u044f"

    const-string v4, "\u0625\u0639\u0627\u062f\u0629 \u0636\u0628\u0637 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    const-string v5, "Resetuj ustawienia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Profils de r\u00e9glages"

    const-string v7, "Ayar profilleri"

    const-string v1, "\u914d\u7f6e\u6587\u4ef6"

    const-string v2, "Perfiles de ajustes"

    const-string v3, "\u041f\u0440\u043e\u0444\u0456\u043b\u0456 \u043d\u0430\u043b\u0430\u0448\u0442\u0443\u0432\u0430\u043d\u044c"

    const-string v4, "\u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    const-string v5, "Profile ustawie\u0144"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0440\u043e\u0444\u0438\u043b\u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Termin\u00e9"

    const-string v7, "Tamam"

    const-string v1, "\u5b8c\u6210"

    const-string v2, "Listo"

    const-string v3, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v4, "\u062a\u0645"

    const-string v5, "Gotowe"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Annuler"

    const-string v7, "\u0130ptal"

    const-string v1, "\u53d6\u6d88"

    const-string v2, "Cancelar"

    const-string v3, "\u0421\u043a\u0430\u0441\u0443\u0432\u0430\u0442\u0438"

    const-string v4, "\u0625\u0644\u063a\u0627\u0621"

    const-string v5, "Anuluj"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Touchez le point"

    const-string v7, "Noktaya dokun"

    const-string v1, "\u70b9\u51fb\u4f4d\u7f6e"

    const-string v2, "Toca un punto"

    const-string v3, "\u0422\u043e\u0440\u043a\u043d\u0438\u0441\u044c \u0442\u043e\u0447\u043a\u0438"

    const-string v4, "\u0627\u0644\u0645\u0633 \u0627\u0644\u0646\u0642\u0637\u0629"

    const-string v5, "Dotknij punktu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u043e\u0441\u043d\u0438\u0441\u044c \u0442\u043e\u0447\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Masquer le menu"

    const-string v7, "Men\u00fcy\u00fc gizle"

    const-string v1, "\u9690\u85cf\u83dc\u5355"

    const-string v2, "Ocultar men\u00fa"

    const-string v3, "\u0421\u0445\u043e\u0432\u0430\u0442\u0438 \u043c\u0435\u043d\u044e"

    const-string v4, "\u0625\u062e\u0641\u0627\u0621 \u0627\u0644\u0642\u0627\u0626\u0645\u0629"

    const-string v5, "Ukryj menu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043a\u0440\u044b\u0442\u044c \u043c\u0435\u043d\u044e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "D\u00e9s\u00e9lectionner"

    const-string v7, "\u0130\u015fareti kald\u0131r"

    const-string v1, "\u53d6\u6d88\u9009\u62e9"

    const-string v2, "Quitar selecci\u00f3n"

    const-string v3, "\u0417\u043d\u044f\u0442\u0438 \u043f\u043e\u0437\u043d\u0430\u0447\u043a\u0443"

    const-string v4, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062d\u062f\u064a\u062f"

    const-string v5, "Usu\u0144 zaznaczenie"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043d\u044f\u0442\u044c \u043e\u0442\u043c\u0435\u0442\u043a\u0443"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Joueurs disponibles"

    const-string v7, "Y\u00fcklenen oyuncular"

    const-string v1, "\u5df2\u52a0\u8f7d\u73a9\u5bb6"

    const-string v2, "Jugadores cargados"

    const-string v3, "\u0417\u0430\u0432\u0430\u043d\u0442\u0430\u0436\u0435\u043d\u0456 \u0433\u0440\u0430\u0432\u0446\u0456"

    const-string v4, "\u0627\u0644\u0644\u0627\u0639\u0628\u0648\u0646 \u0627\u0644\u0645\u062a\u0627\u062d\u0648\u0646"

    const-string v5, "Dost\u0119pni gracze"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0418\u0433\u0440\u043e\u043a\u0438, \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b\u0435 \u043a\u043b\u0438\u0435\u043d\u0442\u0443"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "T\u00eate"

    const-string v7, "Kafa"

    const-string v1, "\u5934\u90e8"

    const-string v2, "Cabeza"

    const-string v3, "\u0413\u043e\u043b\u043e\u0432\u0430"

    const-string v4, "\u0627\u0644\u0631\u0623\u0633"

    const-string v5, "G\u0142owa"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0413\u043e\u043b\u043e\u0432\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Corps"

    const-string v7, "G\u00f6vde"

    const-string v1, "\u8eaf\u5e72"

    const-string v2, "Cuerpo"

    const-string v3, "\u0422\u0456\u043b\u043e"

    const-string v4, "\u0627\u0644\u062c\u0633\u0645"

    const-string v5, "Tu\u0142\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0435\u043b\u043e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Toujours"

    const-string v7, "Her zaman"

    const-string v1, "\u59cb\u7ec8"

    const-string v2, "Siempre"

    const-string v3, "\u0417\u0430\u0432\u0436\u0434\u0438"

    const-string v4, "\u062f\u0627\u0626\u0645\u0627"

    const-string v5, "Zawsze"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u0441\u0435\u0433\u0434\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "En vis\u00e9e"

    const-string v7, "Ni\u015fan al\u0131rken"

    const-string v1, "\u5f00\u955c\u65f6"

    const-string v2, "Con mira"

    const-string v3, "\u0423 \u043f\u0440\u0438\u0446\u0456\u043b\u0456"

    const-string v4, "\u0639\u0646\u062f \u0627\u0644\u062a\u0635\u0648\u064a\u0628"

    const-string v5, "Przy celowaniu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412 \u043f\u0440\u0438\u0446\u0435\u043b\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Pendant le tir"

    const-string v7, "Ate\u015f ederken"

    const-string v1, "\u5f00\u706b\u65f6"

    const-string v2, "Al disparar"

    const-string v3, "\u041f\u0440\u0438 \u0441\u0442\u0440\u0456\u043b\u044c\u0431\u0456"

    const-string v4, "\u0639\u0646\u062f \u0627\u0644\u0625\u0637\u0644\u0627\u0642"

    const-string v5, "Przy strzelaniu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0440\u0438 \u0441\u0442\u0440\u0435\u043b\u044c\u0431\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "En bas"

    const-string v7, "Alttan"

    const-string v1, "\u5e95\u90e8"

    const-string v2, "Abajo"

    const-string v3, "\u0417\u043d\u0438\u0437\u0443"

    const-string v4, "\u0627\u0644\u0623\u0633\u0641\u0644"

    const-string v5, "Z do\u0142u"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043d\u0438\u0437\u0443"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "En haut"

    const-string v7, "\u00dcstten"

    const-string v1, "\u9876\u90e8"

    const-string v2, "Arriba"

    const-string v3, "\u0417\u0432\u0435\u0440\u0445\u0443"

    const-string v4, "\u0627\u0644\u0623\u0639\u0644\u0649"

    const-string v5, "Z g\u00f3ry"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0432\u0435\u0440\u0445\u0443"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Complet"

    const-string v7, "Tam"

    const-string v1, "\u5b8c\u6574"

    const-string v2, "Completo"

    const-string v3, "\u041f\u043e\u0432\u043d\u0430"

    const-string v4, "\u0643\u0627\u0645\u0644"

    const-string v5, "Pe\u0142na"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043b\u043d\u0430\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Coins"

    const-string v7, "K\u00f6\u015feler"

    const-string v1, "\u89d2\u843d"

    const-string v2, "Esquinas"

    const-string v3, "\u041a\u0443\u0442\u0438"

    const-string v4, "\u0627\u0644\u0632\u0648\u0627\u064a\u0627"

    const-string v5, "Naro\u017cniki"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0423\u0433\u043b\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Complet rempli"

    const-string v7, "Tam dolgulu"

    const-string v1, "\u5b8c\u6574\u586b\u5145"

    const-string v2, "Completo relleno"

    const-string v3, "\u041f\u043e\u0432\u043d\u0430 \u0456\u0437 \u0437\u0430\u043b\u0438\u0432\u043a\u043e\u044e"

    const-string v4, "\u0643\u0627\u0645\u0644 \u0645\u0639 \u062a\u0639\u0628\u0626\u0629"

    const-string v5, "Pe\u0142na z wype\u0142nieniem"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043b\u043d\u0430\u044f \u0441 \u0437\u0430\u043b\u0438\u0432\u043a\u043e\u0439"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Coins remplis"

    const-string v7, "K\u00f6\u015feler dolgulu"

    const-string v1, "\u89d2\u843d\u586b\u5145"

    const-string v2, "Esquinas rellenas"

    const-string v3, "\u041a\u0443\u0442\u0438 \u0456\u0437 \u0437\u0430\u043b\u0438\u0432\u043a\u043e\u044e"

    const-string v4, "\u0632\u0648\u0627\u064a\u0627 \u0645\u0639 \u062a\u0639\u0628\u0626\u0629"

    const-string v5, "Naro\u017cniki z wype\u0142nieniem"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0423\u0433\u043b\u044b \u0441 \u0437\u0430\u043b\u0438\u0432\u043a\u043e\u0439"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ic\u00f4nes"

    const-string v7, "Simgeler"

    const-string v1, "\u56fe\u6807"

    const-string v2, "Iconos"

    const-string v3, "\u0406\u043a\u043e\u043d\u043a\u0438"

    const-string v4, "\u0623\u064a\u0642\u0648\u0646\u0627\u062a"

    const-string v5, "Ikony"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0418\u043a\u043e\u043d\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Texte"

    const-string v7, "Metin"

    const-string v1, "\u6587\u5b57"

    const-string v2, "Texto"

    const-string v3, "\u0422\u0435\u043a\u0441\u0442"

    const-string v4, "\u0646\u0635"

    const-string v5, "Tekst"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0435\u043a\u0441\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Ic\u00f4nes et texte"

    const-string v7, "Simge ve metin"

    const-string v1, "\u56fe\u6807\u4e0e\u6587\u5b57"

    const-string v2, "Iconos y texto"

    const-string v3, "\u0406\u043a\u043e\u043d\u043a\u0438 \u0439 \u0442\u0435\u043a\u0441\u0442"

    const-string v4, "\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0648\u0646\u0635"

    const-string v5, "Ikony i tekst"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0418\u043a\u043e\u043d\u043a\u0438 \u0438 \u0442\u0435\u043a\u0441\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Barre inf\u00e9rieure"

    const-string v7, "Alt \u00e7ubuk"

    const-string v1, "\u5e95\u90e8\u680f"

    const-string v2, "Barra inferior"

    const-string v3, "\u0421\u043c\u0443\u0433\u0430 \u0437\u043d\u0438\u0437\u0443"

    const-string v4, "\u0627\u0644\u0634\u0631\u064a\u0637 \u0627\u0644\u0633\u0641\u0644\u064a"

    const-string v5, "Dolny pasek"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u043b\u043e\u0441\u043a\u0430 \u0441\u043d\u0438\u0437\u0443"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Avatar"

    const-string v7, "Avatar"

    const-string v1, "\u5934\u50cf\u6309\u94ae"

    const-string v2, "Avatar"

    const-string v3, "\u0410\u0432\u0430\u0442\u0430\u0440\u043a\u0430"

    const-string v4, "\u0627\u0644\u0635\u0648\u0631\u0629"

    const-string v5, "Awatar"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0410\u0432\u0430\u0442\u0430\u0440\u043a\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Pr\u00e8s du viseur"

    const-string v7, "Ni\u015fang\u00e2ha yak\u0131n"

    const-string v1, "\u6700\u8fd1\u51c6\u661f"

    const-string v2, "Cerca de la mira"

    const-string v3, "\u0411\u043b\u0438\u0436\u0447\u0435 \u0434\u043e \u043f\u0440\u0438\u0446\u0456\u043b\u0443"

    const-string v4, "\u0627\u0644\u0623\u0642\u0631\u0628 \u0644\u0644\u062a\u0635\u0648\u064a\u0628"

    const-string v5, "Bli\u017cej celownika"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u043b\u0438\u0436\u0435 \u043a \u043f\u0440\u0438\u0446\u0435\u043b\u0443"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Moins de sant\u00e9"

    const-string v7, "Daha az sa\u011fl\u0131k"

    const-string v1, "\u6700\u4f4e\u751f\u547d"

    const-string v2, "Menor salud"

    const-string v3, "\u041c\u0435\u043d\u0448\u0435 \u0437\u0434\u043e\u0440\u043e\u0432\u2019\u044f"

    const-string v4, "\u0623\u0642\u0644 \u0635\u062d\u0629"

    const-string v5, "Mniej zdrowia"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041c\u0435\u043d\u044c\u0448\u0435 \u0437\u0434\u043e\u0440\u043e\u0432\u044c\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Plus proche"

    const-string v7, "Mesafede yak\u0131n"

    const-string v1, "\u6700\u8fd1\u8ddd\u79bb"

    const-string v2, "M\u00e1s cercano"

    const-string v3, "\u0411\u043b\u0438\u0436\u0447\u0435 \u0437\u0430 \u0432\u0456\u0434\u0441\u0442\u0430\u043d\u043d\u044e"

    const-string v4, "\u0627\u0644\u0623\u0642\u0631\u0628 \u0645\u0633\u0627\u0641\u0629"

    const-string v5, "Najbli\u017cszy"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u043b\u0438\u0436\u0435 \u043f\u043e \u0434\u0438\u0441\u0442\u0430\u043d\u0446\u0438\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Cadres 3D des coffres"

    const-string v7, "Sand\u0131k 3D \u00e7er\u00e7eveleri"

    const-string v1, "\u7bb1\u5b50\u4e09\u7ef4\u6846"

    const-string v2, "Cajas 3D de cofres"

    const-string v3, "3D-\u0440\u0430\u043c\u043a\u0438 \u0441\u043a\u0440\u0438\u043d\u044c"

    const-string v4, "\u0625\u0637\u0627\u0631\u0627\u062a \u0627\u0644\u0635\u0646\u0627\u062f\u064a\u0642"

    const-string v5, "Ramki 3D skrzy\u0144"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "3D-\u0440\u0430\u043c\u043a\u0438 \u0441\u0443\u043d\u0434\u0443\u043a\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Cadres 3D des armoires"

    const-string v7, "Dolap 3D \u00e7er\u00e7eveleri"

    const-string v1, "\u67dc\u5b50\u4e09\u7ef4\u6846"

    const-string v2, "Cajas 3D de armarios"

    const-string v3, "3D-\u0440\u0430\u043c\u043a\u0438 \u0448\u0430\u0444"

    const-string v4, "\u0625\u0637\u0627\u0631\u0627\u062a \u0627\u0644\u062e\u0632\u0627\u0626\u0646"

    const-string v5, "Ramki 3D szafek"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "3D-\u0440\u0430\u043c\u043a\u0438 \u0448\u043a\u0430\u0444\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vis\u00e9e avec outils"

    const-string v7, "Aletlerle ni\u015fan"

    const-string v1, "\u5de5\u5177\u7784\u51c6"

    const-string v2, "Apuntado con herramientas"

    const-string v3, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u043d\u044f \u0437 \u0456\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u0430\u043c\u0438"

    const-string v4, "\u062a\u0635\u0648\u064a\u0628 \u0627\u0644\u0623\u062f\u0648\u0627\u062a"

    const-string v5, "Celowanie narz\u0119dziami"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "AIM \u0441 \u0438\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u0430\u043c\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "ESP : derni\u00e8re image"

    const-string v7, "ESP: son kare kay\u0131tl\u0131"

    const-string v1, "\u663e\u793a\u7f13\u5b58\u753b\u9762"

    const-string v2, "ESP: \u00faltimo cuadro guardado"

    const-string v3, "ESP: \u0437\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u043e \u043a\u0430\u0434\u0440"

    const-string v4, "\u0622\u062e\u0631 \u0625\u0637\u0627\u0631 \u0645\u062d\u0641\u0648\u0638"

    const-string v5, "ESP: zapisano klatk\u0119"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "ESP: \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0439 \u043a\u0430\u0434\u0440"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "PV des b\u00e2timents"

    const-string v7, "Yap\u0131 sa\u011fl\u0131\u011f\u0131"

    const-string v1, "\u5efa\u7b51\u751f\u547d\u503c"

    const-string v2, "Salud de edificios"

    const-string v3, "HP \u0441\u043f\u043e\u0440\u0443\u0434"

    const-string v4, "\u0635\u062d\u0629 \u0627\u0644\u0645\u0628\u0627\u0646\u064a"

    const-string v5, "HP budynk\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "HP \u043f\u043e\u0441\u0442\u0440\u043e\u0435\u043a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Effets ESP"

    const-string v7, "ESP efektleri"

    const-string v1, "\u9ad8\u7ea7\u663e\u793a\u6548\u679c"

    const-string v2, "Efectos ESP"

    const-string v3, "\u0415\u0444\u0435\u043a\u0442\u0438 ESP"

    const-string v4, "\u0645\u0624\u062b\u0631\u0627\u062a \u0627\u0644\u0639\u0631\u0636"

    const-string v5, "Efekty ESP"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "VIP-\u044d\u0444\u0444\u0435\u043a\u0442\u044b ESP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Le soin n\u00e9cessite root"

    const-string v7, "Otomatik iyile\u015fme root ister"

    const-string v1, "\u81ea\u52a8\u6cbb\u7597\u9700\u8981 root"

    const-string v2, "La curaci\u00f3n requiere root"

    const-string v3, "\u0410\u0432\u0442\u043e\u043b\u0456\u043a\u0443\u0432\u0430\u043d\u043d\u044f \u043f\u043e\u0442\u0440\u0435\u0431\u0443\u0454 root"

    const-string v4, "\u0627\u0644\u0639\u0644\u0627\u062c \u064a\u062a\u0637\u0644\u0628 \u0631\u0648\u062a"

    const-string v5, "Leczenie wymaga root"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0410\u0432\u0442\u043e\u0445\u0438\u043b\u043b \u0442\u0440\u0435\u0431\u0443\u0435\u0442 root"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Bots sans visibilit\u00e9 confirm\u00e9e ignor\u00e9s."

    const-string v7, "G\u00f6r\u00fcn\u00fcrl\u00fc\u011f\u00fc do\u011frulanmayan botlar atlan\u0131r."

    const-string v1, "\u8df3\u8fc7\u53ef\u89c1\u6027\u672a\u77e5\u7684\u673a\u5668\u4eba"

    const-string v2, "Se omiten bots sin visibilidad confirmada."

    const-string v3, "\u0411\u043e\u0442\u0438 \u0431\u0435\u0437 \u043f\u0456\u0434\u0442\u0432\u0435\u0440\u0434\u0436\u0435\u043d\u043e\u0457 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0456 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430\u044e\u0442\u044c\u0441\u044f."

    const-string v4, "\u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a \u063a\u064a\u0631 \u0627\u0644\u0645\u0631\u0626\u064a\u0629"

    const-string v5, "Pomijaj boty bez potwierdzonej widoczno\u015bci."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0411\u043e\u0442\u044b \u0431\u0435\u0437 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d\u043d\u043e\u0439 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u043f\u0440\u043e\u043f\u0443\u0441\u043a\u0430\u044e\u0442\u0441\u044f."

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Rotation visuelle 360\u00b0"

    const-string v7, "G\u00f6rsel d\u00f6n\u00fc\u015f 360\u00b0"

    const-string v1, "\u6a21\u578b\u65cb\u8f6c 360\u00b0"

    const-string v2, "Rotaci\u00f3n visual 360\u00b0"

    const-string v3, "\u0412\u0456\u0437\u0443\u0430\u043b\u044c\u043d\u0435 \u043e\u0431\u0435\u0440\u0442\u0430\u043d\u043d\u044f 360\u00b0"

    const-string v4, "\u062f\u0648\u0631\u0627\u0646 \u0645\u0631\u0626\u064a"

    const-string v5, "Obr\u00f3t wizualny 360\u00b0"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u0438\u0437\u0443\u0430\u043b\u044c\u043d\u043e\u0435 \u0432\u0440\u0430\u0449\u0435\u043d\u0438\u0435 360\u00b0"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Activez les animaux dans Monde."

    const-string v7, "D\u00fcnya b\u00f6l\u00fcm\u00fcnde hayvanlar\u0131 a\u00e7."

    const-string v1, "\u8bf7\u5728\u4e16\u754c\u4e2d\u542f\u7528\u52a8\u7269"

    const-string v2, "Activa animales en Mundo."

    const-string v3, "\u0423\u0432\u0456\u043c\u043a\u043d\u0438 \u0442\u0432\u0430\u0440\u0438\u043d \u0443 \u0432\u043a\u043b\u0430\u0434\u0446\u0456 \u00ab\u0421\u0432\u0456\u0442\u00bb."

    const-string v4, "\u0641\u0639\u0644 \u0627\u0644\u062d\u064a\u0648\u0627\u0646\u0627\u062a \u0641\u064a \u0627\u0644\u0639\u0627\u0644\u0645"

    const-string v5, "W\u0142\u0105cz zwierz\u0119ta w zak\u0142adce \u015awiat."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0438 \u0436\u0438\u0432\u043e\u0442\u043d\u044b\u0445 \u0432\u043e \u0432\u043a\u043b\u0430\u0434\u043a\u0435 \u00ab\u041c\u0438\u0440\u00bb"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choisissez trousse et utilisation au toucher."

    const-string v7, "\u0130lk yard\u0131m ve kullan\u0131m d\u00fc\u011fmesini dokunarak se\u00e7."

    const-string v1, "\u70b9\u51fb\u9009\u62e9\u533b\u7597\u5305\u548c\u4f7f\u7528\u6309\u94ae"

    const-string v2, "Elige botiqu\u00edn y uso tocando la pantalla."

    const-string v3, "\u0412\u0438\u0431\u0435\u0440\u0438 \u0430\u043f\u0442\u0435\u0447\u043a\u0443 \u0439 \u0437\u0430\u0441\u0442\u043e\u0441\u0443\u0432\u0430\u043d\u043d\u044f \u0434\u043e\u0442\u0438\u043a\u043e\u043c."

    const-string v4, "\u0627\u062e\u062a\u0631 \u0627\u0644\u0639\u0644\u0627\u062c \u0648\u0627\u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0628\u0627\u0644\u0644\u0645\u0633"

    const-string v5, "Wybierz apteczk\u0119 i u\u017cycie dotykiem."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u0435\u0440\u0438 \u0430\u043f\u0442\u0435\u0447\u043a\u0443 \u0438 \u043a\u043d\u043e\u043f\u043a\u0443 \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u043a\u0430\u0441\u0430\u043d\u0438\u0435\u043c \u044d\u043a\u0440\u0430\u043d\u0430."

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Choisissez un joueur dans la liste."

    const-string v7, "Listeden oyuncu se\u00e7."

    const-string v1, "\u4ece\u4e0b\u65b9\u5217\u8868\u9009\u62e9\u73a9\u5bb6"

    const-string v2, "Elige un jugador de la lista."

    const-string v3, "\u0412\u0438\u0431\u0435\u0440\u0438 \u0433\u0440\u0430\u0432\u0446\u044f \u0437\u0456 \u0441\u043f\u0438\u0441\u043a\u0443."

    const-string v4, "\u0627\u062e\u062a\u0631 \u0644\u0627\u0639\u0628\u0627 \u0645\u0646 \u0627\u0644\u0642\u0627\u0626\u0645\u0629"

    const-string v5, "Wybierz gracza z listy."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0412\u044b\u0431\u0435\u0440\u0438 \u0438\u0433\u0440\u043e\u043a\u0430 \u0438\u0437 \u0441\u043f\u0438\u0441\u043a\u0430 \u043d\u0438\u0436\u0435"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "En b\u00eata choisissez Toujours."

    const-string v7, "Beta i\u00e7in Her zaman se\u00e7."

    const-string v1, "\u6d4b\u8bd5\u7248\u8bf7\u9009\u62e9\u59cb\u7ec8\u6fc0\u6d3b"

    const-string v2, "En beta elige Siempre."

    const-string v3, "\u0414\u043b\u044f \u0431\u0435\u0442\u0438 \u0432\u0438\u0431\u0435\u0440\u0438 \u00ab\u0417\u0430\u0432\u0436\u0434\u0438\u00bb."

    const-string v4, "\u0641\u064a \u0628\u064a\u062a\u0627 \u0627\u062e\u062a\u0631 \u062f\u0627\u0626\u0645\u0627"

    const-string v5, "W becie wybierz Zawsze."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u043b\u044f \u0431\u0435\u0442\u044b: \u0432\u044b\u0431\u0435\u0440\u0438 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044e \u00ab\u0412\u0441\u0435\u0433\u0434\u0430\u00bb."

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9colter le m\u00e9tal de qualit\u00e9"

    const-string v7, "Kaliteli metal topla"

    const-string v1, "\u91c7\u96c6\u4f18\u8d28\u91d1\u5c5e"

    const-string v2, "Recolectar metal de calidad"

    const-string v3, "\u0414\u043e\u0431\u0443\u0432\u0430\u0442\u0438 \u044f\u043a\u0456\u0441\u043d\u0438\u0439 \u043c\u0435\u0442\u0430\u043b"

    const-string v4, "\u062c\u0645\u0639 \u0645\u0639\u062f\u0646 \u0639\u0627\u0644\u064a \u0627\u0644\u062c\u0648\u062f\u0629"

    const-string v5, "Zbieraj metal wysokiej jako\u015bci"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u043e\u0431\u044b\u0432\u0430\u0442\u044c \u041c\u0412\u041a"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9colter les barils"

    const-string v7, "Varil topla"

    const-string v1, "\u91c7\u96c6\u6cb9\u6876"

    const-string v2, "Recolectar barriles"

    const-string v3, "\u0414\u043e\u0431\u0443\u0432\u0430\u0442\u0438 \u0431\u043e\u0447\u043a\u0438"

    const-string v4, "\u062c\u0645\u0639 \u0627\u0644\u0628\u0631\u0627\u0645\u064a\u0644"

    const-string v5, "Zbieraj beczki"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u043e\u0431\u044b\u0432\u0430\u0442\u044c \u0431\u043e\u0447\u043a\u0438"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9colter le bois"

    const-string v7, "Odun topla"

    const-string v1, "\u91c7\u96c6\u6728\u6750"

    const-string v2, "Recolectar madera"

    const-string v3, "\u0414\u043e\u0431\u0443\u0432\u0430\u0442\u0438 \u0434\u0435\u0440\u0435\u0432\u043e"

    const-string v4, "\u062c\u0645\u0639 \u0627\u0644\u062e\u0634\u0628"

    const-string v5, "Zbieraj drewno"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u043e\u0431\u044b\u0432\u0430\u0442\u044c \u0434\u0435\u0440\u0435\u0432\u043e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9colter la pierre"

    const-string v7, "Ta\u015f topla"

    const-string v1, "\u91c7\u96c6\u77f3\u5934"

    const-string v2, "Recolectar piedra"

    const-string v3, "\u0414\u043e\u0431\u0443\u0432\u0430\u0442\u0438 \u043a\u0430\u043c\u0456\u043d\u044c"

    const-string v4, "\u062c\u0645\u0639 \u0627\u0644\u062d\u062c\u0631"

    const-string v5, "Zbieraj kamie\u0144"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u043e\u0431\u044b\u0432\u0430\u0442\u044c \u043a\u0430\u043c\u0435\u043d\u044c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9colter le m\u00e9tal"

    const-string v7, "Metal topla"

    const-string v1, "\u91c7\u96c6\u91d1\u5c5e"

    const-string v2, "Recolectar metal"

    const-string v3, "\u0414\u043e\u0431\u0443\u0432\u0430\u0442\u0438 \u043c\u0435\u0442\u0430\u043b"

    const-string v4, "\u062c\u0645\u0639 \u0627\u0644\u0645\u0639\u062f\u0646"

    const-string v5, "Zbieraj metal"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u043e\u0431\u044b\u0432\u0430\u0442\u044c \u043c\u0435\u0442\u0430\u043b\u043b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "R\u00e9colter le soufre"

    const-string v7, "K\u00fck\u00fcrt topla"

    const-string v1, "\u91c7\u96c6\u786b\u78fa"

    const-string v2, "Recolectar azufre"

    const-string v3, "\u0414\u043e\u0431\u0443\u0432\u0430\u0442\u0438 \u0441\u0456\u0440\u043a\u0443"

    const-string v4, "\u062c\u0645\u0639 \u0627\u0644\u0643\u0628\u0631\u064a\u062a"

    const-string v5, "Zbieraj siark\u0119"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0414\u043e\u0431\u044b\u0432\u0430\u0442\u044c \u0441\u0435\u0440\u0443"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Contour du butin"

    const-string v7, "Ganimet d\u0131\u015f \u00e7izgisi"

    const-string v1, "\u6389\u843d\u7269\u8f6e\u5ed3"

    const-string v2, "Contorno del bot\u00edn"

    const-string v3, "\u041a\u043e\u043d\u0442\u0443\u0440 \u043c\u0456\u0448\u043a\u0456\u0432"

    const-string v4, "\u062d\u062f\u0648\u062f \u0627\u0644\u063a\u0646\u0627\u0626\u0645"

    const-string v5, "Obrys \u0142upu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u043e\u043d\u0442\u0443\u0440 \u043c\u0435\u0448\u043a\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Contour du joueur"

    const-string v7, "Oyuncu d\u0131\u015f \u00e7izgisi"

    const-string v1, "\u73a9\u5bb6\u8f6e\u5ed3"

    const-string v2, "Contorno del jugador"

    const-string v3, "\u041a\u043e\u043d\u0442\u0443\u0440 \u0433\u0440\u0430\u0432\u0446\u044f"

    const-string v4, "\u062d\u062f\u0648\u062f \u0627\u0644\u0644\u0627\u0639\u0628"

    const-string v5, "Obrys gracza"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041a\u043e\u043d\u0442\u0443\u0440 \u0441\u0438\u043b\u0443\u044d\u0442\u0430 \u0438\u0433\u0440\u043e\u043a\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vis\u00e9e dans toutes les directions, sans FOV."

    const-string v7, "Her y\u00f6ne ni\u015fan, FOV s\u0131n\u0131r\u0131 yok."

    const-string v1, "\u5f00\u706b\u65f6\u5168\u65b9\u5411\u7784\u51c6\u73a9\u5bb6\u548c\u673a\u5668\u4eba\uff0c\u4e0d\u53d7\u89c6\u91ce\u5708\u9650\u5236"

    const-string v2, "Apunta en todas direcciones al disparar. Sin l\u00edmite FOV."

    const-string v3, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u043d\u044f \u043f\u0440\u0438 \u0441\u0442\u0440\u0456\u043b\u044c\u0431\u0456 \u0432 \u0443\u0441\u0456 \u0431\u043e\u043a\u0438. \u0411\u0435\u0437 FOV."

    const-string v4, "\u062a\u0635\u0648\u064a\u0628 \u0641\u064a \u0643\u0644 \u0627\u0644\u0627\u062a\u062c\u0627\u0647\u0627\u062a \u062f\u0648\u0646 \u0645\u062c\u0627\u0644 \u0645\u062d\u062f\u0648\u062f"

    const-string v5, "Celowanie we wszystkich kierunkach. Bez FOV."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041d\u0430\u0432\u0435\u0434\u0435\u043d\u0438\u0435 \u043d\u0430 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0438 \u0431\u043e\u0442\u043e\u0432 \u043f\u0440\u0438 \u0441\u0442\u0440\u0435\u043b\u044c\u0431\u0435 \u0432\u043e \u0432\u0441\u0435\u0445 \u043d\u0430\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f\u0445. FOV \u043d\u0435 \u043f\u0440\u0438\u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f."

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Mode ind\u00e9pendant, sans cam\u00e9ra libre ni troisi\u00e8me personne."

    const-string v7, "Ba\u011f\u0131ms\u0131z mod. Serbest kamera ve \u00fc\u00e7\u00fcnc\u00fc \u015fah\u0131sla kullan\u0131lamaz."

    const-string v1, "\u72ec\u7acb\u6a21\u5f0f\u3002\u4e0d\u80fd\u4e0e\u81ea\u7531\u89c6\u89d2\u6216\u7b2c\u4e09\u4eba\u79f0\u540c\u65f6\u4f7f\u7528"

    const-string v2, "Modo independiente. No usar con c\u00e1mara libre ni tercera persona."

    const-string v3, "\u041e\u043a\u0440\u0435\u043c\u0438\u0439 \u0440\u0435\u0436\u0438\u043c. \u041d\u0435\u0441\u0443\u043c\u0456\u0441\u043d\u0438\u0439 \u0437 \u0432\u0456\u043b\u044c\u043d\u043e\u044e \u043a\u0430\u043c\u0435\u0440\u043e\u044e \u0456 \u0442\u0440\u0435\u0442\u044c\u043e\u044e \u043e\u0441\u043e\u0431\u043e\u044e."

    const-string v4, "\u0648\u0636\u0639 \u0645\u0633\u062a\u0642\u0644 \u062f\u0648\u0646 \u0643\u0627\u0645\u064a\u0631\u0627 \u062d\u0631\u0629 \u0623\u0648 \u0645\u0646\u0638\u0648\u0631 \u062b\u0627\u0644\u062b"

    const-string v5, "Osobny tryb. Bez wolnej kamery i trzeciej osoby."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0442\u0434\u0435\u043b\u044c\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c. \u041d\u0435 \u0442\u0440\u0435\u0431\u0443\u0435\u0442 \u043e\u0431\u044b\u0447\u043d\u043e\u0433\u043e AIM. \u041d\u0435\u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c \u0441 \u0444\u0440\u0438\u043a\u0430\u043c\u043e\u043c \u0438 \u0442\u0440\u0435\u0442\u044c\u0438\u043c \u043b\u0438\u0446\u043e\u043c."

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Aucun b\u00e2timent du joueur \u00e0 proximit\u00e9."

    const-string v7, "Yak\u0131nda oyuncu yap\u0131s\u0131 bulunamad\u0131."

    const-string v1, "\u9644\u8fd1\u672a\u53d1\u73b0\u73a9\u5bb6\u5efa\u7b51"

    const-string v2, "No hay edificios del jugador cerca."

    const-string v3, "\u0421\u043f\u043e\u0440\u0443\u0434\u0438 \u0433\u0440\u0430\u0432\u0446\u044f \u043f\u043e\u0440\u0443\u0447 \u043d\u0435 \u0437\u043d\u0430\u0439\u0434\u0435\u043d\u0456."

    const-string v4, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0628\u0627\u0646\u064a \u0642\u0631\u064a\u0628\u0629"

    const-string v5, "Nie znaleziono budynk\u00f3w gracza."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u043e\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0438\u0433\u0440\u043e\u043a\u0430 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u044b \u0440\u044f\u0434\u043e\u043c"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Roquettes"

    const-string v7, "Roketler"

    const-string v1, "\u706b\u7bad"

    const-string v2, "Cohetes"

    const-string v3, "\u0420\u0430\u043a\u0435\u0442\u0438"

    const-string v4, "\u0627\u0644\u0635\u0648\u0627\u0631\u064a\u062e"

    const-string v5, "Rakiety"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0420\u0430\u043a\u0435\u0442\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Lueur des cadres"

    const-string v7, "\u00c7er\u00e7eve par\u0131lt\u0131s\u0131"

    const-string v1, "\u65b9\u6846\u53d1\u5149"

    const-string v2, "Brillo de recuadros"

    const-string v3, "\u0421\u0432\u0456\u0442\u0456\u043d\u043d\u044f \u0440\u0430\u043c\u043e\u043a"

    const-string v4, "\u062a\u0648\u0647\u062c \u0627\u0644\u0625\u0637\u0627\u0631\u0627\u062a"

    const-string v5, "Po\u015bwiata ramek"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0432\u0435\u0447\u0435\u043d\u0438\u0435 \u0440\u0430\u043c\u043e\u043a ESP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Lueur des mod\u00e8les"

    const-string v7, "Model par\u0131lt\u0131s\u0131"

    const-string v1, "\u6a21\u578b\u53d1\u5149"

    const-string v2, "Brillo de siluetas"

    const-string v3, "\u0421\u0432\u0456\u0442\u0456\u043d\u043d\u044f \u0447\u0430\u043c\u0441\u0456\u0432"

    const-string v4, "\u062a\u0648\u0647\u062c \u0627\u0644\u0646\u0645\u0627\u0630\u062c"

    const-string v5, "Po\u015bwiata modeli"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u0432\u0435\u0447\u0435\u043d\u0438\u0435 \u0447\u0430\u043c\u0441\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Vitesse de rotation"

    const-string v7, "D\u00f6n\u00fc\u015f h\u0131z\u0131"

    const-string v1, "\u65cb\u8f6c\u901f\u5ea6"

    const-string v2, "Velocidad de giro"

    const-string v3, "\u0428\u0432\u0438\u0434\u043a\u0456\u0441\u0442\u044c \u043e\u0431\u0435\u0440\u0442\u0430\u043d\u043d\u044f"

    const-string v4, "\u0633\u0631\u0639\u0629 \u0627\u0644\u062f\u0648\u0631\u0627\u0646"

    const-string v5, "Pr\u0119dko\u015b\u0107 obrotu"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u044c \u0432\u0440\u0430\u0449\u0435\u043d\u0438\u044f"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Endormi"

    const-string v7, "Uyuyor"

    const-string v1, "\u7761\u7720\u4e2d"

    const-string v2, "Durmiendo"

    const-string v3, "\u0421\u043f\u0438\u0442\u044c"

    const-string v4, "\u0646\u0627\u0626\u0645"

    const-string v5, "\u015api"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043f\u0438\u0442"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "La vis\u00e9e tactile n\u00e9cessite un lancement externe root."

    const-string v7, "Dokunmatik AIM d\u0131\u015f root \u00e7al\u0131\u015ft\u0131rmas\u0131 ister."

    const-string v1, "\u89e6\u63a7\u7784\u51c6\u9700\u8981\u5916\u90e8 root \u542f\u52a8"

    const-string v2, "AIM t\u00e1ctil requiere ejecuci\u00f3n externa con root."

    const-string v3, "\u0422\u0430\u0447 AIM \u043f\u043e\u0442\u0440\u0435\u0431\u0443\u0454 \u0437\u043e\u0432\u043d\u0456\u0448\u043d\u044c\u043e\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0443 \u0437 root."

    const-string v4, "\u0627\u0644\u062a\u0635\u0648\u064a\u0628 \u0628\u0627\u0644\u0644\u0645\u0633 \u064a\u062a\u0637\u0644\u0628 \u0631\u0648\u062a"

    const-string v5, "Dotykowy AIM wymaga root."

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0422\u0430\u0447 AIM \u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u0442\u043e\u043b\u044c\u043a\u043e \u043f\u0440\u0438 \u0432\u043d\u0435\u0448\u043d\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u0441 root."

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Couleur des bots"

    const-string v7, "Bot rengi"

    const-string v1, "\u673a\u5668\u4eba\u989c\u8272"

    const-string v2, "Color de bots"

    const-string v3, "\u041a\u043e\u043b\u0456\u0440 \u0431\u043e\u0442\u0456\u0432"

    const-string v4, "\u0644\u0648\u0646 \u0627\u0644\u0631\u0648\u0628\u0648\u062a\u0627\u062a"

    const-string v5, "Kolor bot\u00f3w"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0426\u0432\u0435\u0442 \u0431\u043e\u0442\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Couleur du ciel"

    const-string v7, "G\u00f6ky\u00fcz\u00fc rengi"

    const-string v1, "\u5929\u7a7a\u989c\u8272"

    const-string v2, "Color del cielo"

    const-string v3, "\u041a\u043e\u043b\u0456\u0440 \u043d\u0435\u0431\u0430"

    const-string v4, "\u0644\u0648\u0646 \u0627\u0644\u0633\u0645\u0627\u0621"

    const-string v5, "Kolor nieba"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0426\u0432\u0435\u0442 \u043d\u0435\u0431\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Couleur de tra\u00e7ante"

    const-string v7, "\u0130z rengi"

    const-string v1, "\u5f39\u9053\u989c\u8272"

    const-string v2, "Color del trazo"

    const-string v3, "\u041a\u043e\u043b\u0456\u0440 \u0442\u0440\u0430\u0441\u0435\u0440\u0430"

    const-string v4, "\u0644\u0648\u0646 \u062e\u0637 \u0627\u0644\u0637\u0644\u0642\u0629"

    const-string v5, "Kolor smugi"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0426\u0432\u0435\u0442 \u0442\u0440\u0430\u0441\u0441\u0435\u0440\u0430"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Couleur des mod\u00e8les"

    const-string v7, "Model rengi"

    const-string v1, "\u6a21\u578b\u989c\u8272"

    const-string v2, "Color de siluetas"

    const-string v3, "\u041a\u043e\u043b\u0456\u0440 \u0447\u0430\u043c\u0441\u0456\u0432"

    const-string v4, "\u0644\u0648\u0646 \u0627\u0644\u0646\u0645\u0627\u0630\u062c"

    const-string v5, "Kolor modeli"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0426\u0432\u0435\u0442 \u0447\u0430\u043c\u0441\u043e\u0432"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    const-string v6, "Mod\u00e8les"

    const-string v7, "Model vurgusu"

    const-string v1, "\u6a21\u578b\u9ad8\u4eae"

    const-string v2, "Siluetas"

    const-string v3, "\u0427\u0430\u043c\u0441\u0438"

    const-string v4, "\u0625\u0628\u0631\u0627\u0632 \u0627\u0644\u0646\u0645\u0627\u0630\u062c"

    const-string v5, "Modele"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0427\u0430\u043c\u0441\u044b"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static selected(I)I
    .registers 12

    .line 5
    const/4 v0, 0x0

    const/16 v1, 0x9

    if-eq p0, v1, :cond_10

    const/16 v1, 0x8

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_10
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    const-string v9, "fr"

    const-string v10, "tr"

    const-string v2, "ru"

    const-string v3, "en"

    const-string v4, "zh"

    const-string v5, "es"

    const-string v6, "uk"

    const-string v7, "ar"

    const-string v8, "pl"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    :goto_2e
    if-ge v0, v1, :cond_3c

    aget-object v3, v2, v0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    return v0

    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    :cond_3c
    const/4 p0, 0x1

    return p0
.end method

.method static text(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 222
    invoke-static {p2}, Lcom/dofamine/oxide/LocaleStrings;->selected(I)I

    move-result p2

    if-nez p2, :cond_7

    return-object p0

    :cond_7
    const/4 v0, 0x1

    if-ne p2, v0, :cond_b

    return-object p1

    :cond_b
    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->WORDS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    if-nez p0, :cond_16

    goto :goto_1a

    :cond_16
    add-int/lit8 p2, p2, -0x2

    aget-object p1, p0, p2

    :goto_1a
    return-object p1
.end method
