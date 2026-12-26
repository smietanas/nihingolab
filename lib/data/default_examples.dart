import '../models/lesson.dart';

const Map<String, List<LessonExample>> defaultExamples = {
  'particles': [
    LessonExample(
      japanese: 'わたしは がくせいです。',
      romaji: 'Watashi wa gakusei desu.',
      translation: 'Jestem studentem.',
    ),
    LessonExample(
      japanese: 'やまださんは にほんじんです。',
      romaji: 'Yamada san wa nihonjin desu.',
      translation: 'Pan Yamada jest Japończykiem.',
    ),
    LessonExample(
      japanese: 'わたしは せんせいです。',
      romaji: 'Watashi wa sensei desu.',
      translation: 'Jestem nauczycielem.',
    ),
    LessonExample(
      japanese: 'これは わたしの ほんです。',
      romaji: 'Kore wa watashi no hon desu.',
      translation: 'To jest moja książka.',
    ),
    LessonExample(
      japanese: 'とうきょうだいがくの せんせいです。',
      romaji: 'Toukyou daigaku no sensei desu.',
      translation: 'Jest nauczycielem Uniwersytetu Tokijskiego.',
    ),
    LessonExample(
      japanese: 'これは コンピューターの ほんです。',
      romaji: 'Kore wa konpyuutaa no hon desu.',
      translation: 'To jest książka o komputerach.',
    ),
    LessonExample(
      japanese: 'AMC の しゃいん',
      romaji: 'AMC no shain',
      translation: 'Pracownik AMC.',
    ),
    LessonExample(
      japanese: 'これは あいこさんの ほんです。',
      romaji: 'Kore wa Aiko san no hon desu.',
      translation: 'To jest książka Aiko.',
    ),
    LessonExample(
      japanese: 'わたしも いきます。',
      romaji: 'Watashi mo ikimasu.',
      translation: 'Ja też idę.',
    ),
    LessonExample(
      japanese: 'おかあさんも にほんじんです。',
      romaji: 'Okaasan mo nihonjin desu.',
      translation: 'Mama też jest Japonką.',
    ),
    LessonExample(
      japanese: 'おとうさんは にほんじんです。',
      romaji: 'Otoousan wa nihonjin desu.',
      translation: 'Ojciec jest Japończykiem.',
    ),
    LessonExample(
      japanese: 'しちじに おきます。',
      romaji: 'Shichiji ni okimasu.',
      translation: 'Wstaję o siódmej.',
    ),
    LessonExample(
      japanese: 'しちじに あさごはんを たべます。',
      romaji: 'Shichiji ni asagohan o tabemasu.',
      translation: 'Jem śniadanie o 7:00.',
    ),
    LessonExample(
      japanese: 'としょかんに いきます。',
      romaji: 'Toshokan ni ikimasu.',
      translation: 'Idę do biblioteki.',
    ),
    LessonExample(
      japanese: 'がっこうに いきます。',
      romaji: 'Gakkou ni ikimasu.',
      translation: 'Idę do szkoły.',
    ),
    LessonExample(
      japanese: 'バスで いきます。',
      romaji: 'Basu de ikimasu.',
      translation: 'Jadę autobusem.',
    ),
    LessonExample(
      japanese: 'としょかんで べんきょうします。',
      romaji: 'Toshokan de benkyou shimasu.',
      translation: 'Uczę się w bibliotece.',
    ),
    LessonExample(
      japanese: 'はしで すしを たべます。',
      romaji: 'Hashi de sushi o tabemasu.',
      translation: 'Jem sushi pałeczkami.',
    ),
    LessonExample(
      japanese: 'わたしは でんしゃで ならに いきます。',
      romaji: 'Watashi wa densha de Nara ni ikimasu.',
      translation: 'Jadę pociągiem do Nary.',
    ),
    LessonExample(
      japanese: 'がっこうで ほんを よみます。',
      romaji: 'Gakkou de hon o yomimasu.',
      translation: 'Czytam książkę w szkole.',
    ),
    LessonExample(
      japanese: 'へやで ゲームを します。',
      romaji: 'Heya de geemu o shimasu.',
      translation: 'Gram w gry w pokoju.',
    ),
    LessonExample(
      japanese: 'たまごと パンを たべました。',
      romaji: 'Tamago to pan o tabemashita.',
      translation: 'Zjadłem jajko i chleb.',
    ),
    LessonExample(
      japanese: 'かぞくと にほんへ きました。',
      romaji: 'Kazoku to Nihon e kimashita.',
      translation: 'Przyjechałam do Japonii z rodziną.',
    ),
    LessonExample(
      japanese: 'りんごと バナナが すきです。',
      romaji: 'Ringo to banana ga suki desu.',
      translation: 'Lubię jabłka i banany.',
    ),
    LessonExample(
      japanese: 'ねこと いえに います。',
      romaji: 'Neko to ie ni imasu.',
      translation: 'Jestem w domu z kotem.',
    ),
    LessonExample(
      japanese: 'ねこが います。',
      romaji: 'Neko ga imasu.',
      translation: 'Jest kot.',
    ),
    LessonExample(
      japanese: 'わたしは コーヒーが すきです。',
      romaji: 'Watashi wa koohii ga suki desu.',
      translation: 'Lubię kawę.',
    ),
    LessonExample(
      japanese: 'にほんごが わかります。',
      romaji: 'Nihongo ga wakarimasu.',
      translation: 'Rozumiem japoński.',
    ),
    LessonExample(
      japanese: 'にほんへ いきます。',
      romaji: 'Nihon e ikimasu.',
      translation: 'Jadę do Japonii.',
    ),
    LessonExample(
      japanese: 'がっこうへ いきます。',
      romaji: 'Gakkou e ikimasu.',
      translation: 'Idę do szkoły.',
    ),
    LessonExample(
      japanese: 'じゅうじから はたらきます。',
      romaji: 'Juuji kara hatarakimasu.',
      translation: 'Pracuję od dziesiątej.',
    ),
    LessonExample(
      japanese: 'ここから いきます。',
      romaji: 'Koko kara ikimasu.',
      translation: 'Idziemy stąd.',
    ),
    LessonExample(
      japanese: '９じから はたらきます。',
      romaji: 'Kuji kara hatarakimasu.',
      translation: 'Pracuję od dziewiątej.',
    ),
    LessonExample(
      japanese: 'じかんが ありませんから、しんぶんを よみません。',
      romaji: 'Jikan ga arimasen kara, shinbun o yomimasen.',
      translation: 'Ponieważ nie mam czasu, nie czytam gazety.',
    ),
    LessonExample(
      japanese: 'ほんを よみます。',
      romaji: 'Hon o yomimasu.',
      translation: 'Czytam książkę.',
    ),
    LessonExample(
      japanese: 'おちゃを のみます。',
      romaji: 'Ocha o nomimasu.',
      translation: 'Piję herbatę.',
    ),
    LessonExample(
      japanese: 'わたしは ひるごはんを たべました。',
      romaji: 'Watashi wa hirugohan o tabemashita.',
      translation: 'Zjadłem obiad.',
    ),
  ],
  'verbs': [
    LessonExample(
      japanese: 'まいにち にほんごを べんきょうします。',
      romaji: 'Mainichi nihongo o benkyou shimasu.',
      translation: 'Codziennie uczę się japońskiego.',
    ),
    LessonExample(
      japanese: 'すしを たべます。',
      romaji: 'Sushi o tabemasu.',
      translation: 'Jem sushi.',
    ),
    LessonExample(
      japanese: 'みずを のみます。',
      romaji: 'Mizu o nomimasu.',
      translation: 'Piję wodę.',
    ),
    LessonExample(
      japanese: 'ともだちと はなします。',
      romaji: 'Tomodachi to hanashimasu.',
      translation: 'Rozmawiam z przyjacielem.',
    ),
    LessonExample(
      japanese: 'たなかさんは ほんを よみます。',
      romaji: 'Tanaka san wa hon o yomimasu.',
      translation: 'Tanaka czyta książkę.',
    ),
    LessonExample(
      japanese: 'たなかさんは ラジオを ききます。',
      romaji: 'Tanaka san wa rajio o kikimasu.',
      translation: 'Tanaka słucha radia.',
    ),
    LessonExample(
      japanese: 'たなかさんは テニスを します。',
      romaji: 'Tanaka san wa tenisu o shimasu.',
      translation: 'Tanaka gra w tenisa.',
    ),
    LessonExample(
      japanese: 'アジアさんは チョコレートを たべます。',
      romaji: 'Ajia san wa chokoreeto o tabemasu.',
      translation: 'Asia je czekoladę.',
    ),
  ],
  'adjectives': [
    LessonExample(
      japanese: 'たかい やまです。',
      romaji: 'Takai yama desu.',
      translation: 'To wysoka góra.',
    ),
    LessonExample(
      japanese: 'しずかな へやです。',
      romaji: 'Shizukana heya desu.',
      translation: 'To cichy pokój.',
    ),
    LessonExample(
      japanese: 'この ほんは たかくないです。',
      romaji: 'Kono hon wa takakunai desu.',
      translation: 'Ta książka nie jest droga.',
    ),
    LessonExample(
      japanese: 'へやは しずかじゃないです。',
      romaji: 'Heya wa shizuka ja nai desu.',
      translation: 'Pokój nie jest cichy.',
    ),
    LessonExample(
      japanese: 'この みずは つめたいです。',
      romaji: 'Kono mizu wa tsumetai desu.',
      translation: 'Ta woda jest zimna.',
    ),
    LessonExample(
      japanese: 'この かばんは おもいです。',
      romaji: 'Kono kaban wa omoi desu.',
      translation: 'Ta torba jest ciężka.',
    ),
    LessonExample(
      japanese: 'あの みせは ちいさいです。',
      romaji: 'Ano mise wa chiisai desu.',
      translation: 'Tamten sklep jest mały.',
    ),
    LessonExample(
      japanese: 'この ケーキは あまいです。',
      romaji: 'Kono kēki wa amai desu.',
      translation: 'To ciasto jest słodkie.',
    ),
    LessonExample(
      japanese: 'きょうは いそがしいです。',
      romaji: 'Kyō wa isogashii desu.',
      translation: 'Dzisiaj jestem zajęty.',
    ),
    LessonExample(
      japanese: 'この えいがは おもしろいです。',
      romaji: 'Kono eiga wa omoshiroi desu.',
      translation: 'Ten film jest interesujący.',
    ),
  ],
  'tenses': [
    LessonExample(
      japanese: 'きのう、えいがを みました。',
      romaji: 'Kinou, eiga o mimashita.',
      translation: 'Wczoraj obejrzałem film.',
    ),
    LessonExample(
      japanese: 'あさごはんを たべました。',
      romaji: 'Asagohan o tabemashita.',
      translation: 'Zjadłem śniadanie.',
    ),
    LessonExample(
      japanese: 'いま、ほんを よんでいます。',
      romaji: 'Ima, hon o yonde imasu.',
      translation: 'Teraz czytam książkę.',
    ),
    LessonExample(
      japanese: 'あした、がっこうへ いきます。',
      romaji: 'Ashita, gakkou e ikimasu.',
      translation: 'Jutro idę do szkoły.',
    ),
  ],
  'tatari': [
    LessonExample(
      japanese: 'どようびに　いえをそうじしたり、べんきょうしたり　しました。',
      romaji: 'Doyoubi ni ie o souji shitari, benkyou shitari shimashita.',
      translation: 'W sobotę między innymi sprzątałam dom i uczyłam się.',
    ),
    LessonExample(
      japanese: 'にほんごをべんきょうしたり、サッカーのれんしゅうをしたり　しました。',
      romaji:
          'Nihongo o benkyou shitari, sakkaa no renshuu o shitari shimashita.',
      translation:
          'Między innymi uczyłam się japońskiego i ćwiczyłam piłkę nożną.',
    ),
    LessonExample(
      japanese: 'きのう、しんぶんを よんだり、おんがくを きいたり しました。',
      romaji: 'kinou, shinbunwo yondari, ongakuwo kiitari shimashita.',
      translation: 'Wczoraj między innymi czytałem gazetę i słuchałem muzyki.',
    ),
    LessonExample(
      japanese: 'うちで テレビを みたり、ほんを よんだり します。',
      romaji: 'uchide terebiwo mitari, honwo yondari shimasu.',
      translation: 'W domu między innymi oglądam telewizję i czytam książki.',
    ),
    LessonExample(
      japanese: 'しゅうまつに さんぽしたり、カフェに いったり します。',
      romaji: 'shuumatsuni sanposhitari, kafe ni ittari shimasu.',
      translation: 'W weekend między innymi spaceruję i chodzę do kawiarni.',
    ),
    LessonExample(
      japanese: 'たべたり、のんだり しました。',
      romaji: 'tabetari, nondari shimashita.',
      translation: 'Między innymi jedliśmy i piliśmy.',
    ),
    LessonExample(
      japanese: 'りょうりを つくったり、そうじを したり しました。',
      romaji: 'ryouriwo tsukuttari, soujiwo shitari shimashita.',
      translation: 'Między innymi gotowałam i sprzątałam.',
    ),
    LessonExample(
      japanese: 'ともだちと はなしたり、ゲームを したり しました。',
      romaji: 'tomodachi to hanashitari, geemuwo shitari shimashita.',
      translation: 'Między innymi rozmawiałam z przyjacielem i grałam w gry.',
    ),
    LessonExample(
      japanese: 'あさ はしったり、プールで およいだり します。',
      romaji: 'asa hashittari, puurude oyoidari shimasu.',
      translation: 'Rano między innymi biegam i pływam w basenie.',
    ),
    LessonExample(
      japanese: 'しゃしんを とったり、かいものを したり しました。',
      romaji: 'shashinwo tottari, kaimonwo shitari shimashita.',
      translation: 'Między innymi robiłam zdjęcia i robiłam zakupy.',
    ),
  ],
  'doswiadczenie': [
    LessonExample(
      japanese: 'うまにのった　ことが　あります。',
      romaji: 'Uma ni notta koto ga arimasu.',
      translation: 'Jeździłam kiedyś konno.',
    ),
    LessonExample(
      japanese: 'にほんに いった ことが あります。',
      romaji: 'nihon ni itta koto ga arimasu.',
      translation: 'Byłem kiedyś w Japonii.',
    ),
    LessonExample(
      japanese: 'すしを たべた ことが あります。',
      romaji: 'sushiwo tabeta koto ga arimasu.',
      translation: 'Jadłem kiedyś sushi.',
    ),
    LessonExample(
      japanese: 'やまださんに あった ことが あります。',
      romaji: 'yamadasan ni atta koto ga arimasu.',
      translation: 'Spotkałem kiedyś Yamadę.',
    ),
    LessonExample(
      japanese: 'プールで およいだ ことが あります。',
      romaji: 'puurude oyoida koto ga arimasu.',
      translation: 'Pływałem kiedyś w basenie.',
    ),
    LessonExample(
      japanese: 'えいがを みた ことが ありますか。',
      romaji: 'eigawo mita koto ga arimasu ka.',
      translation: 'Oglądałeś kiedyś film?',
    ),
    LessonExample(
      japanese: 'おちゃを のんだ ことが あります。',
      romaji: 'ochawo nonda koto ga arimasu.',
      translation: 'Piłem kiedyś herbatę.',
    ),
    LessonExample(
      japanese: 'にほんごを べんきょうした ことが あります。',
      romaji: 'nihongowo benkyoushita koto ga arimasu.',
      translation: 'Uczyłem się kiedyś japońskiego.',
    ),
    LessonExample(
      japanese: 'おおさかへ いった ことが あります。',
      romaji: 'oosakahe itta koto ga arimasu.',
      translation: 'Byłem kiedyś w Osace.',
    ),
    LessonExample(
      japanese: 'この えいがを みた ことが あります。',
      romaji: 'kono eigawo mita koto ga arimasu.',
      translation: 'Oglądałem ten film.',
    ),
    LessonExample(
      japanese: 'うたを うたった ことが あります。',
      romaji: 'utawo utatta koto ga arimasu.',
      translation: 'Śpiewałem kiedyś piosenkę.',
    ),
  ],
  'imasuArimasu': [
    LessonExample(
      japanese: 'つくえが あります。',
      romaji: 'tsukuega arimasu.',
      translation: 'Jest biurko.',
    ),
    LessonExample(
      japanese: 'ほんが あります。',
      romaji: 'honga arimasu.',
      translation: 'Jest książka.',
    ),
    LessonExample(
      japanese: 'くるまが あります。',
      romaji: 'kurumaga arimasu.',
      translation: 'Jest samochód.',
    ),
    LessonExample(
      japanese: 'こうえんが あります。',
      romaji: 'kouenga arimasu.',
      translation: 'Jest park.',
    ),
    LessonExample(
      japanese: 'へやに つくえが あります。',
      romaji: 'heyani tsukuega arimasu.',
      translation: 'W pokoju jest biurko.',
    ),
    LessonExample(
      japanese: 'かばんに ほんが あります。',
      romaji: 'kabanni honga arimasu.',
      translation: 'W torbie jest książka.',
    ),
    LessonExample(
      japanese: 'ねこが います。',
      romaji: 'nekoga imasu.',
      translation: 'Jest kot.',
    ),
    LessonExample(
      japanese: 'せんせいが います。',
      romaji: 'senseiga imasu.',
      translation: 'Jest nauczyciel.',
    ),
    LessonExample(
      japanese: 'ともだちが います。',
      romaji: 'tomodachiga imasu.',
      translation: 'Jest przyjaciel.',
    ),
    LessonExample(
      japanese: 'へやに ねこが います。',
      romaji: 'heyani nekoga imasu.',
      translation: 'W pokoju jest kot.',
    ),
    LessonExample(
      japanese: 'がっこうに せんせいが います。',
      romaji: 'gakouni senseiga imasu.',
      translation: 'W szkole jest nauczyciel.',
    ),
  ],
  'pytania': [
    LessonExample(
      japanese: 'なんですか。',
      romaji: 'nandesuka.',
      translation: 'Co to jest?',
    ),
    LessonExample(
      japanese: 'なんのほんですか。',
      romaji: 'nannohondesuka.',
      translation: 'Jaka to książka?',
    ),
    LessonExample(
      japanese: 'なんで いきますか。',
      romaji: 'nande ikimasuka.',
      translation: 'Dlaczego idziesz?',
    ),
    LessonExample(
      japanese: 'だれですか。',
      romaji: 'daredesuka.',
      translation: 'Kto to?',
    ),
    LessonExample(
      japanese: 'どなたですか。',
      romaji: 'donatadesuka.',
      translation: 'Kto to? (grzecznie)',
    ),
    LessonExample(
      japanese: 'どこですか。',
      romaji: 'dokodesuka.',
      translation: 'Gdzie to jest?',
    ),
    LessonExample(
      japanese: 'いつですか。',
      romaji: 'itsudesuka.',
      translation: 'Kiedy?',
    ),
    LessonExample(
      japanese: 'どうですか。',
      romaji: 'doudesuka.',
      translation: 'Jak?',
    ),
    LessonExample(
      japanese: 'どんなですか。',
      romaji: 'donnadesuka.',
      translation: 'Jaki to jest?',
    ),
    LessonExample(
      japanese: 'いくつですか。',
      romaji: 'ikutsudesuka.',
      translation: 'Ile?',
    ),
    LessonExample(
      japanese: 'いくらですか。',
      romaji: 'ikuradesuka.',
      translation: 'Ile kosztuje?',
    ),
    LessonExample(
      japanese: 'どのぐらい かかりましたか。',
      romaji: 'donogurai kakarimashitaka.',
      translation: 'Ile to zajęło?',
    ),
  ],
  'days': [
    LessonExample(
      japanese: 'きょうは げつようびです。',
      romaji: 'youha getsuyoubidesu.',
      translation: 'Dziś jest poniedziałek.',
    ),
    LessonExample(
      japanese: 'きょうは かようびです。',
      romaji: 'youha kayoubidesu.',
      translation: 'Dziś jest wtorek.',
    ),
    LessonExample(
      japanese: 'きょうは すいようびです。',
      romaji: 'youha suiyoubidesu.',
      translation: 'Dziś jest środa.',
    ),
    LessonExample(
      japanese: 'きょうは もくようびです。',
      romaji: 'youha mokuyoubidesu.',
      translation: 'Dziś jest czwartek.',
    ),
    LessonExample(
      japanese: 'きょうは きんようびです。',
      romaji: 'youha kinyoubidesu.',
      translation: 'Dziś jest piątek.',
    ),
    LessonExample(
      japanese: 'きょうは どようびです。',
      romaji: 'youha doyoubidesu.',
      translation: 'Dziś jest sobota.',
    ),
    LessonExample(
      japanese: 'きょうは にちようびです。',
      romaji: 'youha nichiyoubidesu.',
      translation: 'Dziś jest niedziela.',
    ),
    LessonExample(
      japanese: 'しゅうまつは どようびと にちようびです。',
      romaji: 'shuumatsuha doyoubito nichiyoubidesu.',
      translation: 'Weekend to sobota i niedziela.',
    ),
    LessonExample(
      japanese: 'がっこうは げつようびから きんようびまで です。',
      romaji: 'gakouha getsuyoubikara kinyoubimade desu.',
      translation: 'Szkoła jest od poniedziałku do piątku.',
    ),
  ],
  'months': [
    LessonExample(
      japanese: 'いちがつは いちばん さむい つきです。',
      romaji: 'ichigatsuha ichiban samui tsukidesu.',
      translation: 'Styczeń jest najzimniejszym miesiącem.',
    ),
    LessonExample(
      japanese: 'にがつは ふゆです。',
      romaji: 'nigatsuha fuyudesu.',
      translation: 'Luty to zima.',
    ),
    LessonExample(
      japanese: 'さんがつに はなが さきます。',
      romaji: 'sangatsuni hanaga sakimasu.',
      translation: 'W marcu kwitną kwiaty.',
    ),
    LessonExample(
      japanese: 'しがつに はなが さきます。',
      romaji: 'shigatsuni hanaga sakimasu.',
      translation: 'W kwietniu kwitną kwiaty.',
    ),
    LessonExample(
      japanese: 'ごがつに うみに いきます。',
      romaji: 'gogatsuni umini ikimasu.',
      translation: 'W maju jadę nad morze.',
    ),
    LessonExample(
      japanese: 'ろくがつは あめが おおいです。',
      romaji: 'rokugatsuha amega ooidesu.',
      translation: 'W czerwcu dużo pada.',
    ),
    LessonExample(
      japanese: 'しちがつは なつやすみです。',
      romaji: 'shichigatsuha natsuyasumidesu.',
      translation: 'Lipiec to wakacje letnie.',
    ),
    LessonExample(
      japanese: 'はちがつも なつやすみです。',
      romaji: 'hachigatsumo natsuyasumidesu.',
      translation: 'Sierpień też jest wakacjami.',
    ),
    LessonExample(
      japanese: 'くがつに がっこうが はじまります。',
      romaji: 'kugatsuni gakouga hajimarimasu.',
      translation: 'We wrześniu zaczyna się szkoła.',
    ),
    LessonExample(
      japanese: 'じゅうがつは あきです。',
      romaji: 'juugatsuha akidesu.',
      translation: 'Październik to jesień.',
    ),
    LessonExample(
      japanese: 'じゅういちがつは さむいです。',
      romaji: 'juuichigatsuha samuidesu.',
      translation: 'Listopad jest zimny.',
    ),
    LessonExample(
      japanese: 'じゅうにがつは クリスマスです。',
      romaji: 'juunigatsuha kurisumasudesu.',
      translation: 'Grudzień to Boże Narodzenie.',
    ),
  ],
  'demonstratives': [
    LessonExample(
      japanese: 'これは じしょですか。',
      romaji: 'korehashodesuka.',
      translation: 'Czy to jest słownik?',
    ),
    LessonExample(
      japanese: 'これは つくえです。',
      romaji: 'koreha tsukuedesu.',
      translation: 'To jest biurko.',
    ),
    LessonExample(
      japanese: 'これは あかい くるまです。',
      romaji: 'koreha akai kurumadesu.',
      translation: 'To jest czerwony samochód.',
    ),
    LessonExample(
      japanese: 'この くるまは あかいです。',
      romaji: 'kono kurumaha akaidesu.',
      translation: 'Ten samochód jest czerwony.',
    ),
    LessonExample(
      japanese: 'この えんぴつは ろくじゅうえんです。',
      romaji: 'kono enpitsuha rojuuendesu.',
      translation: 'Ten ołówek kosztuje 60 jenów.',
    ),
    LessonExample(
      japanese: 'これは わたしの ほんです。',
      romaji: 'kore wa watashi no hon desu.',
      translation: 'To jest moja książka.',
    ),
    LessonExample(
      japanese: 'それは あなたの かばんですか。',
      romaji: 'sore wa anata no kaban desu ka.',
      translation: 'Czy to jest twoja torba?',
    ),
    LessonExample(
      japanese: 'あれは がっこうです。',
      romaji: 'are wa gakkou desu.',
      translation: 'Tamto jest szkołą.',
    ),
    LessonExample(
      japanese: 'この ほんは おもしろいです。',
      romaji: 'kono hon wa omoshiroi desu.',
      translation: 'Ta książka jest interesująca.',
    ),
    LessonExample(
      japanese: 'その みせは ちいさいです。',
      romaji: 'sono mise wa chiisai desu.',
      translation: 'Ten sklep jest mały.',
    ),
    LessonExample(
      japanese: 'あの ひとだれですか。',
      romaji: 'ano hito dare desu ka.',
      translation: 'Kim jest tamta osoba?',
    ),
  ],
  'numbers': [
    LessonExample(
      japanese: 'りんごを ふたつ ください。',
      romaji: 'ringowo futatsu kudasai.',
      translation: 'Proszę dwa jabłka.',
    ),
    LessonExample(
      japanese: 'いちじに あいます。',
      romaji: 'ichijini aimasu.',
      translation: 'Spotykamy się o pierwszej.',
    ),
    LessonExample(
      japanese: 'りんごが ひとつ あります。',
      romaji: 'ringoga hitotsu arimasu。',
      translation: 'Jest jedno jabłko',
    ),
    LessonExample(
      japanese: 'りんごが ふたつ あります。',
      romaji: 'ringoga futatsu arimasu。',
      translation: 'Jest dwa jabłka',
    ),
    LessonExample(
      japanese: 'りんごが みっつ あります。',
      romaji: 'ringoga mitsu arimasu。',
      translation: 'Jest trzy jabłka',
    ),
    LessonExample(
      japanese: 'りんごが よっつ あります。',
      romaji: 'ringoga yotsu arimasu。',
      translation: 'Jest cztery jabłka',
    ),
    LessonExample(
      japanese: 'りんごが いつつ あります。',
      romaji: 'ringoga itsutsu arimasu。',
      translation: 'Jest pięć jabłek',
    ),
    LessonExample(
      japanese: 'りんごが むっつ あります。',
      romaji: 'ringoga mutsu arimasu。',
      translation: 'Jest sześć jabłek',
    ),
    LessonExample(
      japanese: 'りんごが ななつ あります。',
      romaji: 'ringoga nanatsu arimasu。',
      translation: 'Jest siedem jabłek',
    ),
    LessonExample(
      japanese: 'りんごが やっつ あります。',
      romaji: 'ringoga yatsu arimasu。',
      translation: 'Jest osiem jabłek',
    ),
    LessonExample(
      japanese: 'りんごが ここのつ あります。',
      romaji: 'ringoga kokonotsu arimasu。',
      translation: 'Jest dziewięć jabłek',
    ),
    LessonExample(
      japanese: 'りんごが とお あります。',
      romaji: 'ringoga too arimasu。',
      translation: 'Jest dziesięć jabłek',
    ),
  ],
  'age': [
    LessonExample(
      japanese: 'わたしは じゅうはっさいです。',
      romaji: 'watashihajuuhasaidesu.',
      translation: 'Mam 18 lat.',
    ),
    LessonExample(
      japanese: 'わたしは いっさいです。',
      romaji: 'watashiha issaidesu。',
      translation: 'Mam 1 rok.',
    ),
    LessonExample(
      japanese: 'わたしは にさいです。',
      romaji: 'watashiha nisaidesu。',
      translation: 'Mam 2 lata.',
    ),
    LessonExample(
      japanese: 'わたしは さんさいです。',
      romaji: 'watashiha sansaidesu。',
      translation: 'Mam 3 lata.',
    ),
    LessonExample(
      japanese: 'わたしは よんさいです。',
      romaji: 'watashiha yonsaidesu。',
      translation: 'Mam 4 lata.',
    ),
    LessonExample(
      japanese: 'わたしは ごさいです。',
      romaji: 'watashiha gosaidesu。',
      translation: 'Mam 5 lat.',
    ),
    LessonExample(
      japanese: 'わたしは ろくさいです。',
      romaji: 'watashiha rokusaidesu。',
      translation: 'Mam 6 lat.',
    ),
    LessonExample(
      japanese: 'わたしは ななさいです。',
      romaji: 'watashiha nanasaidesu。',
      translation: 'Mam 7 lat.',
    ),
    LessonExample(
      japanese: 'わたしは はちさいです。',
      romaji: 'watashiha hachisaidesu。',
      translation: 'Mam 8 lat.',
    ),
    LessonExample(
      japanese: 'わたしは きゅうさいです。',
      romaji: 'watashiha kyuusaidesu。',
      translation: 'Mam 9 lat.',
    ),
    LessonExample(
      japanese: 'わたしは じゅうさいです。',
      romaji: 'watashihajuusaidesu。',
      translation: 'Mam 10 lat.',
    ),
  ],
  'hours': [
    LessonExample(
      japanese: 'いま なんじですか。',
      romaji: 'ima nanjidesuka.',
      translation: 'Która jest godzina?',
    ),
    LessonExample(
      japanese: 'くじです。',
      romaji: 'kujidesu.',
      translation: 'Jest dziewiąta.',
    ),
    LessonExample(
      japanese: 'いま いちじです。',
      romaji: 'ima ichijidesu。',
      translation: 'Jest godzina pierwsza.',
    ),
    LessonExample(
      japanese: 'いま にじです。',
      romaji: 'ima nijidesu。',
      translation: 'Jest godzina druga.',
    ),
    LessonExample(
      japanese: 'いま さんじです。',
      romaji: 'ima sanjidesu。',
      translation: 'Jest godzina trzecia.',
    ),
    LessonExample(
      japanese: 'いま よじです。',
      romaji: 'ima yojidesu。',
      translation: 'Jest godzina czwarta.',
    ),
    LessonExample(
      japanese: 'いま ごじです。',
      romaji: 'ima gojidesu。',
      translation: 'Jest godzina piąta.',
    ),
    LessonExample(
      japanese: 'いま ろくじです。',
      romaji: 'ima rokujidesu。',
      translation: 'Jest godzina szósta.',
    ),
    LessonExample(
      japanese: 'いま しちじです。',
      romaji: 'ima shichijidesu。',
      translation: 'Jest godzina siódma.',
    ),
    LessonExample(
      japanese: 'いま はちじです。',
      romaji: 'ima hachijidesu。',
      translation: 'Jest godzina ósma.',
    ),
    LessonExample(
      japanese: 'いま じゅうじです。',
      romaji: 'imajuujidesu。',
      translation: 'Jest godzina dziesiąta.',
    ),
    LessonExample(
      japanese: 'いま じゅうにじです。',
      romaji: 'imajuunijidesu。',
      translation: 'Jest godzina dwunasta.',
    ),
  ],
  'minutes': [
    LessonExample(
      japanese: 'じゅっぷん まって ください。',
      romaji: 'jupun mate kudasai.',
      translation: 'Proszę poczekać dziesięć minut.',
    ),
    LessonExample(
      japanese: 'いっぷん まって ください。',
      romaji: 'ipun mate kudasai。',
      translation: 'Proszę poczekać jedną minutę.',
    ),
    LessonExample(
      japanese: 'にふん まって ください。',
      romaji: 'nifun mate kudasai。',
      translation: 'Proszę poczekać dwie minuty.',
    ),
    LessonExample(
      japanese: 'さんぷん まって ください。',
      romaji: 'sanpun mate kudasai。',
      translation: 'Proszę poczekać trzy minuty.',
    ),
    LessonExample(
      japanese: 'よんぷん まって ください。',
      romaji: 'yonpun mate kudasai。',
      translation: 'Proszę poczekać cztery minuty.',
    ),
    LessonExample(
      japanese: 'ごふん まって ください。',
      romaji: 'gofun mate kudasai。',
      translation: 'Proszę poczekać pięć minut.',
    ),
    LessonExample(
      japanese: 'ろっぷん まって ください。',
      romaji: 'ropun mate kudasai。',
      translation: 'Proszę poczekać sześć minut.',
    ),
    LessonExample(
      japanese: 'ななふん まって ください。',
      romaji: 'nanafun mate kudasai。',
      translation: 'Proszę poczekać siedem minut.',
    ),
    LessonExample(
      japanese: 'はっぷん まって ください。',
      romaji: 'hapun mate kudasai。',
      translation: 'Proszę poczekać osiem minut.',
    ),
    LessonExample(
      japanese: 'きゅうふん まって ください。',
      romaji: 'yuufun mate kudasai。',
      translation: 'Proszę poczekać dziewięć minut.',
    ),
    LessonExample(
      japanese: 'じゅうごふん まって ください。',
      romaji: 'juugofun mate kudasai。',
      translation: 'Proszę poczekać piętnaście minut.',
    ),
  ],
  'hourCount': [
    LessonExample(
      japanese: 'にじかん かかりました。',
      romaji: 'nijikan kakarimashita.',
      translation: 'Zajęło to dwie godziny.',
    ),
    LessonExample(
      japanese: 'いちじかん かかりました。',
      romaji: 'ichijikan kakarimashita。',
      translation: 'Zajęło to jedną godzinę.',
    ),
    LessonExample(
      japanese: 'さんじかん かかりました。',
      romaji: 'sanjikan kakarimashita。',
      translation: 'Zajęło to trzy godziny.',
    ),
    LessonExample(
      japanese: 'よじかん かかりました。',
      romaji: 'yojikan kakarimashita。',
      translation: 'Zajęło to cztery godziny.',
    ),
    LessonExample(
      japanese: 'ごじかん かかりました。',
      romaji: 'gojikan kakarimashita。',
      translation: 'Zajęło to pięć godzin.',
    ),
    LessonExample(
      japanese: 'ろくじかん かかりました。',
      romaji: 'rokujikan kakarimashita。',
      translation: 'Zajęło to sześć godzin.',
    ),
    LessonExample(
      japanese: 'ななじかん かかりました。',
      romaji: 'nanajikan kakarimashita。',
      translation: 'Zajęło to siedem godzin.',
    ),
    LessonExample(
      japanese: 'はちじかん かかりました。',
      romaji: 'hachijikan kakarimashita。',
      translation: 'Zajęło to osiem godzin.',
    ),
    LessonExample(
      japanese: 'くじかん かかりました。',
      romaji: 'kujikan kakarimashita。',
      translation: 'Zajęło to dziewięć godzin.',
    ),
    LessonExample(
      japanese: 'じゅうじかん かかりました。',
      romaji: 'juujikan kakarimashita。',
      translation: 'Zajęło to dziesięć godzin.',
    ),
    LessonExample(
      japanese: 'じゅういちじかん かかりました。',
      romaji: 'juuichijikan kakarimashita。',
      translation: 'Zajęło to jedenaście godzin.',
    ),
  ],
  'monthDay': [
    LessonExample(
      japanese: 'きょうは みっかです。',
      romaji: 'youha mikadesu.',
      translation: 'Dziś jest trzeci dzień miesiąca.',
    ),
    LessonExample(
      japanese: 'きょうは ついたちです。',
      romaji: 'youha tsuitachidesu。',
      translation: 'Dziś jest pierwszy.',
    ),
    LessonExample(
      japanese: 'きょうは ふつかです。',
      romaji: 'youha futsukadesu。',
      translation: 'Dziś jest drugi.',
    ),
    LessonExample(
      japanese: 'きょうは よっかです。',
      romaji: 'youha yokadesu。',
      translation: 'Dziś jest czwarty.',
    ),
    LessonExample(
      japanese: 'きょうは いつかです。',
      romaji: 'youha itsukadesu。',
      translation: 'Dziś jest piąty.',
    ),
    LessonExample(
      japanese: 'きょうは むいかです。',
      romaji: 'youha muikadesu。',
      translation: 'Dziś jest szósty.',
    ),
    LessonExample(
      japanese: 'きょうは なのかです。',
      romaji: 'youha nanokadesu。',
      translation: 'Dziś jest siódmy.',
    ),
    LessonExample(
      japanese: 'きょうは ようかです。',
      romaji: 'youha youkadesu。',
      translation: 'Dziś jest ósmy.',
    ),
    LessonExample(
      japanese: 'きょうは ここのかです。',
      romaji: 'youha kokonokadesu。',
      translation: 'Dziś jest dziewiąty.',
    ),
    LessonExample(
      japanese: 'きょうは とおかです。',
      romaji: 'youha tookadesu。',
      translation: 'Dziś jest dziesiąty.',
    ),
    LessonExample(
      japanese: 'きょうは じゅういちにちです。',
      romaji: 'youhajuuichinichidesu。',
      translation: 'Dziś jest jedenasty.',
    ),
  ],
  'dayCount': [
    LessonExample(
      japanese: 'いちにち かかりました。',
      romaji: 'ichinichi kakarimashita.',
      translation: 'Zajęło to jeden dzień.',
    ),
    LessonExample(
      japanese: 'ふつか かかりました。',
      romaji: 'futsuka kakarimashita。',
      translation: 'Zajęło to dwa dni.',
    ),
    LessonExample(
      japanese: 'みっか かかりました。',
      romaji: 'mika kakarimashita。',
      translation: 'Zajęło to trzy dni.',
    ),
    LessonExample(
      japanese: 'よっか かかりました。',
      romaji: 'yoka kakarimashita。',
      translation: 'Zajęło to cztery dni.',
    ),
    LessonExample(
      japanese: 'いつか かかりました。',
      romaji: 'itsuka kakarimashita。',
      translation: 'Zajęło to pięć dni.',
    ),
    LessonExample(
      japanese: 'むいか かかりました。',
      romaji: 'muika kakarimashita。',
      translation: 'Zajęło to sześć dni.',
    ),
    LessonExample(
      japanese: 'なのか かかりました。',
      romaji: 'nanoka kakarimashita。',
      translation: 'Zajęło to siedem dni.',
    ),
    LessonExample(
      japanese: 'ようか かかりました。',
      romaji: 'youka kakarimashita。',
      translation: 'Zajęło to osiem dni.',
    ),
    LessonExample(
      japanese: 'ここのか かかりました。',
      romaji: 'kokonoka kakarimashita。',
      translation: 'Zajęło to dziewięć dni.',
    ),
    LessonExample(
      japanese: 'とおか かかりました。',
      romaji: 'tooka kakarimashita。',
      translation: 'Zajęło to dziesięć dni.',
    ),
    LessonExample(
      japanese: 'じゅういちにち かかりました。',
      romaji: 'juuichinichi kakarimashita。',
      translation: 'Zajęło to jedenaście dni.',
    ),
  ],
  'weekCount': [
    LessonExample(
      japanese: 'いっしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita.',
      translation: 'Zajęło to jeden tydzień.',
    ),
    LessonExample(
      japanese: 'にしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita。',
      translation: 'Zajęło to dwa tygodnie.',
    ),
    LessonExample(
      japanese: 'さんしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita。',
      translation: 'Zajęło to trzy tygodnie.',
    ),
    LessonExample(
      japanese: 'よんしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita。',
      translation: 'Zajęło to cztery tygodnie.',
    ),
    LessonExample(
      japanese: 'ごしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita。',
      translation: 'Zajęło to pięć tygodni.',
    ),
    LessonExample(
      japanese: 'ろくしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita。',
      translation: 'Zajęło to sześć tygodni.',
    ),
    LessonExample(
      japanese: 'ななしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita。',
      translation: 'Zajęło to siedem tygodni.',
    ),
    LessonExample(
      japanese: 'はっしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita。',
      translation: 'Zajęło to osiem tygodni.',
    ),
    LessonExample(
      japanese: 'きゅうしゅうかん かかりました。',
      romaji: 'yshuukan kakarimashita。',
      translation: 'Zajęło to dziewięć tygodni.',
    ),
    LessonExample(
      japanese: 'じゅっしゅうかん かかりました。',
      romaji: 'shuukan kakarimashita。',
      translation: 'Zajęło to dziesięć tygodni.',
    ),
    LessonExample(
      japanese: 'じゅういっしゅうかん かかりました。',
      romaji: 'jushuukan kakarimashita。',
      translation: 'Zajęło to jedenaście tygodni.',
    ),
  ],
  'monthName': [
    LessonExample(
      japanese: 'たんじょうびは しがつです。',
      romaji: 'tajoubiha shigatsudesu.',
      translation: 'Urodziny są w kwietniu.',
    ),
    LessonExample(
      japanese: 'たんじょうびは いちがつです。',
      romaji: 'tajoubiha ichigatsudesu。',
      translation: 'Urodziny są w styczniu.',
    ),
    LessonExample(
      japanese: 'たんじょうびは にがつです。',
      romaji: 'tajoubiha nigatsudesu。',
      translation: 'Urodziny są w lutym.',
    ),
    LessonExample(
      japanese: 'たんじょうびは さんがつです。',
      romaji: 'tajoubiha sangatsudesu。',
      translation: 'Urodziny są w marcu.',
    ),
    LessonExample(
      japanese: 'たんじょうびは ごがつです。',
      romaji: 'tajoubiha gogatsudesu。',
      translation: 'Urodziny są w maju.',
    ),
    LessonExample(
      japanese: 'たんじょうびは ろくがつです。',
      romaji: 'tajoubiha rokugatsudesu。',
      translation: 'Urodziny są w czerwcu.',
    ),
    LessonExample(
      japanese: 'たんじょうびは しちがつです。',
      romaji: 'tajoubiha shichigatsudesu。',
      translation: 'Urodziny są w lipcu.',
    ),
    LessonExample(
      japanese: 'たんじょうびは はちがつです。',
      romaji: 'tajoubiha hachigatsudesu。',
      translation: 'Urodziny są w sierpniu.',
    ),
    LessonExample(
      japanese: 'たんじょうびは くがつです。',
      romaji: 'tajoubiha kugatsudesu。',
      translation: 'Urodziny są w wrześniu.',
    ),
    LessonExample(
      japanese: 'たんじょうびは じゅうがつです。',
      romaji: 'tajoubihajuugatsudesu。',
      translation: 'Urodziny są w październiku.',
    ),
    LessonExample(
      japanese: 'たんじょうびは じゅういちがつです。',
      romaji: 'tajoubihajuuichigatsudesu。',
      translation: 'Urodziny są w listopadzie.',
    ),
    LessonExample(
      japanese: 'たんじょうびは じゅうにがつです。',
      romaji: 'tajoubihajuunigatsudesu。',
      translation: 'Urodziny są w grudniu.',
    ),
  ],
  'monthCount': [
    LessonExample(
      japanese: 'にかげつ かかりました。',
      romaji: 'nikagetsu kakarimashita.',
      translation: 'Zajęło to dwa miesiące.',
    ),
    LessonExample(
      japanese: 'いっかげつ かかりました。',
      romaji: 'ikagetsu kakarimashita。',
      translation: 'Zajęło to jeden miesiąc.',
    ),
    LessonExample(
      japanese: 'さんかげつ かかりました。',
      romaji: 'sankagetsu kakarimashita。',
      translation: 'Zajęło to trzy miesiące.',
    ),
    LessonExample(
      japanese: 'よんかげつ かかりました。',
      romaji: 'yonkagetsu kakarimashita。',
      translation: 'Zajęło to cztery miesiące.',
    ),
    LessonExample(
      japanese: 'ごかげつ かかりました。',
      romaji: 'gokagetsu kakarimashita。',
      translation: 'Zajęło to pięć miesięcy.',
    ),
    LessonExample(
      japanese: 'ろくかげつ かかりました。',
      romaji: 'rokukagetsu kakarimashita。',
      translation: 'Zajęło to sześć miesięcy.',
    ),
    LessonExample(
      japanese: 'ななかげつ かかりました。',
      romaji: 'nanakagetsu kakarimashita。',
      translation: 'Zajęło to siedem miesięcy.',
    ),
    LessonExample(
      japanese: 'はちかげつ かかりました。',
      romaji: 'hachikagetsu kakarimashita。',
      translation: 'Zajęło to osiem miesięcy.',
    ),
    LessonExample(
      japanese: 'きゅうかげつ かかりました。',
      romaji: 'yuukagetsu kakarimashita。',
      translation: 'Zajęło to dziewięć miesięcy.',
    ),
    LessonExample(
      japanese: 'じゅっかげつ かかりました。',
      romaji: 'jukagetsu kakarimashita。',
      translation: 'Zajęło to dziesięć miesięcy.',
    ),
    LessonExample(
      japanese: 'じゅういちかげつ かかりました。',
      romaji: 'juuichikagetsu kakarimashita。',
      translation: 'Zajęło to jedenaście miesięcy.',
    ),
  ],
  'yearCount': [
    LessonExample(
      japanese: 'にねん かかりました。',
      romaji: 'ninen kakarimashita.',
      translation: 'Zajęło to dwa lata.',
    ),
    LessonExample(
      japanese: 'いちねん かかりました。',
      romaji: 'ichinen kakarimashita。',
      translation: 'Zajęło to jeden rok.',
    ),
    LessonExample(
      japanese: 'さんねん かかりました。',
      romaji: 'sannen kakarimashita。',
      translation: 'Zajęło to trzy lata.',
    ),
    LessonExample(
      japanese: 'よねん かかりました。',
      romaji: 'yonen kakarimashita。',
      translation: 'Zajęło to cztery lata.',
    ),
    LessonExample(
      japanese: 'ごねん かかりました。',
      romaji: 'gonen kakarimashita。',
      translation: 'Zajęło to pięć lat.',
    ),
    LessonExample(
      japanese: 'ろくねん かかりました。',
      romaji: 'rokunen kakarimashita。',
      translation: 'Zajęło to sześć lat.',
    ),
    LessonExample(
      japanese: 'ななねん かかりました。',
      romaji: 'nananen kakarimashita。',
      translation: 'Zajęło to siedem lat.',
    ),
    LessonExample(
      japanese: 'はちねん かかりました。',
      romaji: 'hachinen kakarimashita。',
      translation: 'Zajęło to osiem lat.',
    ),
    LessonExample(
      japanese: 'きゅうねん かかりました。',
      romaji: 'yuunen kakarimashita。',
      translation: 'Zajęło to dziewięć lat.',
    ),
    LessonExample(
      japanese: 'じゅうねん かかりました。',
      romaji: 'juunen kakarimashita。',
      translation: 'Zajęło to dziesięć lat.',
    ),
    LessonExample(
      japanese: 'じゅういちねん かかりました。',
      romaji: 'juuichinen kakarimashita。',
      translation: 'Zajęło to jedenaście lat.',
    ),
  ],
  'ordinal': [
    LessonExample(
      japanese: '一人目が こどもです。',
      romaji: 'hitorimega kodomodesu。',
      translation: 'Pierwsza osoba to dziecko.',
    ),
    LessonExample(
      japanese: '二人目が こどもです。',
      romaji: 'futarimega kodomodesu。',
      translation: 'Druga osoba to dziecko.',
    ),
    LessonExample(
      japanese: '三人目が こどもです。',
      romaji: 'sanninmega kodomodesu。',
      translation: 'Trzecia osoba to dziecko.',
    ),
    LessonExample(
      japanese: '四人目が こどもです。',
      romaji: 'yoninmega kodomodesu。',
      translation: 'Czwarta osoba to dziecko.',
    ),
    LessonExample(
      japanese: '五人目が こどもです。',
      romaji: 'goninmega kodomodesu。',
      translation: 'Piąta osoba to dziecko.',
    ),
    LessonExample(
      japanese: '一台目が くるまです。',
      romaji: 'ichidaimega kurumadesu。',
      translation: 'Pierwsza maszyna to samochód.',
    ),
    LessonExample(
      japanese: '二台目が くるまです。',
      romaji: 'nidaimega kurumadesu。',
      translation: 'Druga maszyna to samochód.',
    ),
    LessonExample(
      japanese: '三台目が くるまです。',
      romaji: 'sandaimega kurumadesu。',
      translation: 'Trzecia maszyna to samochód.',
    ),
    LessonExample(
      japanese: '七杯目が コーヒーです。',
      romaji: 'nanahaimega koohiidesu。',
      translation: 'Siódma kawa to kawa.',
    ),
    LessonExample(
      japanese: '三回目が しけんです。',
      romaji: 'sankaimega shikendesu。',
      translation: 'Trzeci raz to egzamin.',
    ),
  ],
  'classMachines': [
    LessonExample(
      japanese: 'くるまを いちだい かいました。',
      romaji: 'kurumawo ichidai kaimashita.',
      translation: 'Kupiłem jeden samochód.',
    ),
    LessonExample(
      japanese: 'くるまを にだい かいました。',
      romaji: 'kurumawo nidai kaimashita。',
      translation: 'Kupiłem dwa samochodów.',
    ),
    LessonExample(
      japanese: 'くるまを さんだい かいました。',
      romaji: 'kurumawo sandai kaimashita。',
      translation: 'Kupiłem trzy samochodów.',
    ),
    LessonExample(
      japanese: 'くるまを よんだい かいました。',
      romaji: 'kurumawo yondai kaimashita。',
      translation: 'Kupiłem cztery samochodów.',
    ),
    LessonExample(
      japanese: 'くるまを ごだい かいました。',
      romaji: 'kurumawo godai kaimashita。',
      translation: 'Kupiłem pięć samochodów.',
    ),
    LessonExample(
      japanese: 'くるまを ろくだい かいました。',
      romaji: 'kurumawo rokudai kaimashita。',
      translation: 'Kupiłem sześć samochodów.',
    ),
    LessonExample(
      japanese: 'くるまを ななだい かいました。',
      romaji: 'kurumawo nanadai kaimashita。',
      translation: 'Kupiłem siedem samochodów.',
    ),
    LessonExample(
      japanese: 'くるまを はちだい かいました。',
      romaji: 'kurumawo hachidai kaimashita。',
      translation: 'Kupiłem osiem samochodów.',
    ),
    LessonExample(
      japanese: 'くるまを きゅうだい かいました。',
      romaji: 'kurumawo yuudai kaimashita。',
      translation: 'Kupiłem dziewięć samochodów.',
    ),
    LessonExample(
      japanese: 'くるまを じゅうだい かいました。',
      romaji: 'kurumawojuudai kaimashita。',
      translation: 'Kupiłem dziesięć samochodów.',
    ),
  ],
  'classPeople': [
    LessonExample(
      japanese: 'ひとが ふたり います。',
      romaji: 'hitoga futari imasu.',
      translation: 'Są dwie osoby.',
    ),
    LessonExample(
      japanese: 'ひとが ひとり います。',
      romaji: 'hitoga hitori imasu。',
      translation: 'Jest jedna osób.',
    ),
    LessonExample(
      japanese: 'ひとが さんにん います。',
      romaji: 'hitoga sannin imasu。',
      translation: 'Jest trzy osób.',
    ),
    LessonExample(
      japanese: 'ひとが よにん います。',
      romaji: 'hitoga yonin imasu。',
      translation: 'Jest cztery osób.',
    ),
    LessonExample(
      japanese: 'ひとが ごにん います。',
      romaji: 'hitoga gonin imasu。',
      translation: 'Jest pięć osób.',
    ),
    LessonExample(
      japanese: 'ひとが ろくにん います。',
      romaji: 'hitoga rokunin imasu。',
      translation: 'Jest sześć osób.',
    ),
    LessonExample(
      japanese: 'ひとが ななにん います。',
      romaji: 'hitoga nananin imasu。',
      translation: 'Jest siedem osób.',
    ),
    LessonExample(
      japanese: 'ひとが はちにん います。',
      romaji: 'hitoga hachinin imasu。',
      translation: 'Jest osiem osób.',
    ),
    LessonExample(
      japanese: 'ひとが きゅうにん います。',
      romaji: 'hitoga yuunin imasu。',
      translation: 'Jest dziewięć osób.',
    ),
    LessonExample(
      japanese: 'ひとが じゅうにん います。',
      romaji: 'hitogajuunin imasu。',
      translation: 'Jest dziesięć osób.',
    ),
    LessonExample(
      japanese: 'ひとが じゅういちにん います。',
      romaji: 'hitogajuuichinin imasu。',
      translation: 'Jest jedenaście osób.',
    ),
  ],
  'classFlat': [
    LessonExample(
      japanese: 'しんぶんを いちまい ください。',
      romaji: 'shinbunwo ichimai kudasai.',
      translation: 'Proszę o jedną gazetę.',
    ),
    LessonExample(
      japanese: 'しゃしんを さんまい とりました。',
      romaji: 'shashinwo sanmai torimashita.',
      translation: 'Zrobiłem trzy zdjęcia.',
    ),
    LessonExample(
      japanese: 'ぱんを にまい たべました。',
      romaji: 'panwo nimai tabemashita.',
      translation: 'Zjadłem dwa kawałki chleba.',
    ),
    LessonExample(
      japanese: 'しんぶんを よんまい ください。',
      romaji: 'shinbunwo yonmai kudasai。',
      translation: 'Proszę cztery gazet.',
    ),
    LessonExample(
      japanese: 'しんぶんを ごまい ください。',
      romaji: 'shinbunwo gomai kudasai。',
      translation: 'Proszę pięć gazet.',
    ),
    LessonExample(
      japanese: 'しんぶんを ろくまい ください。',
      romaji: 'shinbunwo rokumai kudasai。',
      translation: 'Proszę sześć gazet.',
    ),
    LessonExample(
      japanese: 'しんぶんを ななまい ください。',
      romaji: 'shinbunwo nanamai kudasai。',
      translation: 'Proszę siedem gazet.',
    ),
    LessonExample(
      japanese: 'しんぶんを はちまい ください。',
      romaji: 'shinbunwo hachimai kudasai。',
      translation: 'Proszę osiem gazet.',
    ),
    LessonExample(
      japanese: 'しんぶんを きゅうまい ください。',
      romaji: 'shinbunwo yuumai kudasai。',
      translation: 'Proszę dziewięć gazet.',
    ),
    LessonExample(
      japanese: 'しんぶんを じゅうまい ください。',
      romaji: 'shinbunwojuumai kudasai。',
      translation: 'Proszę dziesięć gazet.',
    ),
    LessonExample(
      japanese: 'しんぶんを じゅういちまい ください。',
      romaji: 'shinbunwojuuichimai kudasai。',
      translation: 'Proszę jedenaście gazet.',
    ),
  ],
  'classRound': [
    LessonExample(
      japanese: 'りんごを ひとつ ください。',
      romaji: 'ringowo hitotsu kudasai.',
      translation: 'Proszę o jedno jabłko.',
    ),
    LessonExample(
      japanese: 'たまごを みっつ かいました。',
      romaji: 'tamagowo mitsu kaimashita.',
      translation: 'Kupiłem trzy jajka.',
    ),
    LessonExample(
      japanese: 'おちゃを ふたつ のみました。',
      romaji: 'chawo futatsu nomimashita.',
      translation: 'Wypiłem dwie herbaty.',
    ),
    LessonExample(
      japanese: 'りんごを よっつ ください。',
      romaji: 'ringowo yotsu kudasai。',
      translation: 'Proszę cztery jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを いつつ ください。',
      romaji: 'ringowo itsutsu kudasai。',
      translation: 'Proszę pięć jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを むっつ ください。',
      romaji: 'ringowo mutsu kudasai。',
      translation: 'Proszę sześć jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを ななつ ください。',
      romaji: 'ringowo nanatsu kudasai。',
      translation: 'Proszę siedem jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを やっつ ください。',
      romaji: 'ringowo yatsu kudasai。',
      translation: 'Proszę osiem jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを ここのつ ください。',
      romaji: 'ringowo kokonotsu kudasai。',
      translation: 'Proszę dziewięć jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを とお ください。',
      romaji: 'ringowo too kudasai。',
      translation: 'Proszę dziesięć jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを じゅういち ください。',
      romaji: 'ringowojuuichi kudasai。',
      translation: 'Proszę jedenaście jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを じゅうに ください。',
      romaji: 'ringowojuuni kudasai。',
      translation: 'Proszę dwanaście jabłek.',
    ),
    LessonExample(
      japanese: 'りんごを じゅうさん ください。',
      romaji: 'ringowojuusan kudasai。',
      translation: 'Proszę trzynaście jabłek.',
    ),
  ],
  'classSquare': [
    LessonExample(
      japanese: 'はこを いっこ ください。',
      romaji: 'hakowo iko kudasai.',
      translation: 'Proszę o jedno pudełko.',
    ),
    LessonExample(
      japanese: 'チョコレートを にこ かいました。',
      romaji: 'chokoreetowo niko kaimashita.',
      translation: 'Kupiłem dwa batony czekolady.',
    ),
    LessonExample(
      japanese: 'ドリンクを さんこ かいました。',
      romaji: 'dorinkuwo sanko kaimashita.',
      translation: 'Kupiłem trzy napoje.',
    ),
    LessonExample(
      japanese: 'はこを よんこ ください。',
      romaji: 'hakowo yonko kudasai。',
      translation: 'Proszę cztery pudełek.',
    ),
    LessonExample(
      japanese: 'はこを ごこ ください。',
      romaji: 'hakowo goko kudasai。',
      translation: 'Proszę pięć pudełek.',
    ),
    LessonExample(
      japanese: 'はこを ろっこ ください。',
      romaji: 'hakowo roko kudasai。',
      translation: 'Proszę sześć pudełek.',
    ),
    LessonExample(
      japanese: 'はこを ななこ ください。',
      romaji: 'hakowo nanako kudasai。',
      translation: 'Proszę siedem pudełek.',
    ),
    LessonExample(
      japanese: 'はこを はっこ ください。',
      romaji: 'hakowo hako kudasai。',
      translation: 'Proszę osiem pudełek.',
    ),
    LessonExample(
      japanese: 'はこを きゅうこ ください。',
      romaji: 'hakowo yuuko kudasai。',
      translation: 'Proszę dziewięć pudełek.',
    ),
    LessonExample(
      japanese: 'はこを じゅっこ ください。',
      romaji: 'hakowojuko kudasai。',
      translation: 'Proszę dziesięć pudełek.',
    ),
    LessonExample(
      japanese: 'はこを じゅういっこ ください。',
      romaji: 'hakowojuuiko kudasai。',
      translation: 'Proszę jedenaście pudełek.',
    ),
    LessonExample(
      japanese: 'はこを じゅうにこ ください。',
      romaji: 'hakowojuuniko kudasai。',
      translation: 'Proszę dwanaście pudełek.',
    ),
    LessonExample(
      japanese: 'はこを じゅうさんこ ください。',
      romaji: 'hakowojuusanko kudasai。',
      translation: 'Proszę trzynaście pudełek.',
    ),
  ],
  'classDrinks': [
    LessonExample(
      japanese: 'おちゃを いっぱい のみました。',
      romaji: 'chawo ipai nomimashita.',
      translation: 'Wypiłem jedną herbatę.',
    ),
    LessonExample(
      japanese: 'コーヒーを にはい ください。',
      romaji: 'koohiiwo nihai kudasai.',
      translation: 'Proszę o dwie kawy.',
    ),
    LessonExample(
      japanese: 'みずを さんばい のみました。',
      romaji: 'mizuwo sanbai nomimashita.',
      translation: 'Wypiłem trzy szklanki wody.',
    ),
    LessonExample(
      japanese: 'おちゃを よんはい ください。',
      romaji: 'chawo yonhai kudasai。',
      translation: 'Proszę cztery herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを ごはい ください。',
      romaji: 'chawo gohai kudasai。',
      translation: 'Proszę pięć herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを ろくはい ください。',
      romaji: 'chawo rokuhai kudasai。',
      translation: 'Proszę sześć herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを ななはい ください。',
      romaji: 'chawo nanahai kudasai。',
      translation: 'Proszę siedem herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを はちはい ください。',
      romaji: 'chawo hachihai kudasai。',
      translation: 'Proszę osiem herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを きゅうはい ください。',
      romaji: 'chawo yuuhai kudasai。',
      translation: 'Proszę dziewięć herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを じゅっぱい ください。',
      romaji: 'chawojupai kudasai。',
      translation: 'Proszę dziesięć herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを じゅういっぱい ください。',
      romaji: 'chawojuuipai kudasai。',
      translation: 'Proszę jedenaście herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを じゅうにはい ください。',
      romaji: 'chawojuunihai kudasai。',
      translation: 'Proszę dwanaście herbat.',
    ),
    LessonExample(
      japanese: 'おちゃを じゅうさんはい ください。',
      romaji: 'chawojuusanhai kudasai。',
      translation: 'Proszę trzynaście herbat.',
    ),
  ],
  'classLong': [
    LessonExample(
      japanese: 'ほんを いっぽん ください。',
      romaji: 'honwo ipon kudasai.',
      translation: 'Proszę jedną książkę.',
    ),
    LessonExample(
      japanese: 'ほんを にほん ください。',
      romaji: 'honwo nihon kudasai。',
      translation: 'Proszę dwie książek.',
    ),
    LessonExample(
      japanese: 'ほんを さんぼん ください。',
      romaji: 'honwo sanbon kudasai。',
      translation: 'Proszę trzy książek.',
    ),
    LessonExample(
      japanese: 'ほんを よんほん ください。',
      romaji: 'honwo yonhon kudasai。',
      translation: 'Proszę cztery książek.',
    ),
    LessonExample(
      japanese: 'ほんを ごほん ください。',
      romaji: 'honwo gohon kudasai。',
      translation: 'Proszę pięć książek.',
    ),
    LessonExample(
      japanese: 'ほんを ろっぽん ください。',
      romaji: 'honwo ropon kudasai。',
      translation: 'Proszę sześć książek.',
    ),
    LessonExample(
      japanese: 'ほんを ななほん ください。',
      romaji: 'honwo nanahon kudasai。',
      translation: 'Proszę siedem książek.',
    ),
    LessonExample(
      japanese: 'ほんを はっぽん ください。',
      romaji: 'honwo hapon kudasai。',
      translation: 'Proszę osiem książek.',
    ),
    LessonExample(
      japanese: 'ほんを きゅうほん ください。',
      romaji: 'honwo yuuhon kudasai。',
      translation: 'Proszę dziewięć książek.',
    ),
    LessonExample(
      japanese: 'ほんを じゅっぽん ください。',
      romaji: 'honwojupon kudasai。',
      translation: 'Proszę dziesięć książek.',
    ),
  ],
  'nai': [
    LessonExample(japanese: 'たべない', romaji: 'tabenai', translation: 'nie jeść'),
    LessonExample(japanese: 'みない', romaji: 'minai', translation: 'nie oglądać'),
    LessonExample(
      japanese: 'おきない',
      romaji: 'okinai',
      translation: 'nie wstawać',
    ),
    LessonExample(
      japanese: 'よまない',
      romaji: 'yomanai',
      translation: 'nie czytać',
    ),
    LessonExample(
      japanese: 'かえらない',
      romaji: 'kaeranai',
      translation: 'nie wracać',
    ),
    LessonExample(japanese: 'のまない', romaji: 'nomanai', translation: 'nie pić'),
    LessonExample(
      japanese: 'かかない',
      romaji: 'kakanai',
      translation: 'nie pisać',
    ),
    LessonExample(
      japanese: 'およがない',
      romaji: 'oyoganai',
      translation: 'nie pływać',
    ),
    LessonExample(
      japanese: 'かわない',
      romaji: 'kawanai',
      translation: 'nie kupować',
    ),
    LessonExample(japanese: 'しない', romaji: 'shinai', translation: 'nie robić'),
    LessonExample(
      japanese: 'こない',
      romaji: 'konai',
      translation: 'nie przychodzić',
    ),
  ],
  'nakereba': [
    LessonExample(
      japanese: 'たべなければなりません',
      romaji: 'tabenakerebanarimasen',
      translation: 'muszę zjeść',
    ),
    LessonExample(
      japanese: 'よまなければなりません',
      romaji: 'yomanakerebanarimasen',
      translation: 'muszę czytać',
    ),
    LessonExample(
      japanese: 'しなければなりません',
      romaji: 'shinakerebanarimasen',
      translation: 'muszę zrobić',
    ),
    LessonExample(
      japanese: 'こなければなりません',
      romaji: 'konakerebanarimasen',
      translation: 'muszę przyjść',
    ),
    LessonExample(
      japanese: 'きょうじゅうに レポートを おくらなければなりません。',
      romaji: 'yojuuni repootowo okuranakerebanarimasen.',
      translation: 'Muszę wysłać raport jeszcze dzisiaj.',
    ),
    LessonExample(
      japanese: 'がっこうに いかなければなりません。',
      romaji: 'gakouni ikanakerebanarimasu.',
      translation: 'Muszę iść do szkoły.',
    ),
    LessonExample(
      japanese: 'くすりを のまなければなりません。',
      romaji: 'kusuriwo nomakerebanarimasu.',
      translation: 'Muszę wziąć lekarstwo.',
    ),
    LessonExample(
      japanese: 'レポートを かかなければなりません。',
      romaji: 'repootowo kakanakerebanarimasu.',
      translation: 'Muszę napisać raport.',
    ),
    LessonExample(
      japanese: 'てつだわなければなりません。',
      romaji: 'tetsudawanakerebanarimasu.',
      translation: 'Muszę pomóc.',
    ),
    LessonExample(
      japanese: 'まどを しめなければなりません。',
      romaji: 'madowo shimenakerebanarimasu.',
      translation: 'Muszę zamknąć okno.',
    ),
  ],
  'nakutemo': [
    LessonExample(
      japanese: 'たべなくてもいいです',
      romaji: 'tabenakutemoiidesu',
      translation: 'nie muszę jeść',
    ),
    LessonExample(
      japanese: 'つくらなくてもいいです',
      romaji: 'tsukuranakutemoiidesu',
      translation: 'nie muszę robić',
    ),
    LessonExample(
      japanese: 'しなくてもいいです',
      romaji: 'shinakutemoiidesu',
      translation: 'nie muszę tego robić',
    ),
    LessonExample(
      japanese: 'こなくてもいいです',
      romaji: 'konakutemoiidesu',
      translation: 'nie muszę przychodzić',
    ),
    LessonExample(
      japanese: 'あした こなくてもいいです。',
      romaji: 'ashita konakutemoiidesu.',
      translation: 'Jutro nie musisz przychodzić.',
    ),
  ],
  'teKara': [
    LessonExample(
      japanese: 'しごとが おわってから、かいものに いきます。',
      romaji: 'shigotoga owatekara, kaimononi ikimasu.',
      translation: 'Zaraz po tym, jak skończę pracę, pójdę na zakupy.',
    ),
    LessonExample(
      japanese: 'コーヒーを のんでから、さんぽに いきます。',
      romaji: 'koohiiwo nondekara, sanponi ikimasu.',
      translation: 'Jak wypiję kawę, pójdę na spacer.',
    ),
    LessonExample(
      japanese: 'きのう、おきてから、はしりました。',
      romaji: 'kinou, okitekara, hashirimashita.',
      translation: 'Wczoraj, zaraz po przebudzeniu, poszłam biegać.',
    ),
    LessonExample(
      japanese: 'はを みがいてから、ねます。',
      romaji: 'hawo migaitekara, nemasu.',
      translation: 'Po umyciu zębów idę spać.',
    ),
    LessonExample(
      japanese: 'がっこうに いってから、べんきょうします。',
      romaji: 'gakouni ittekara, benkyoushimasu.',
      translation: 'Po przyjściu do szkoły uczę się.',
    ),
    LessonExample(
      japanese: 'しごとを おえてから、うちに かえります。',
      romaji: 'shigotowo oetekara, uchini kaerimasu.',
      translation: 'Po skończeniu pracy wracam do domu.',
    ),
    LessonExample(
      japanese: 'あさごはんを たべてから、でかけます。',
      romaji: 'asagohanwo tabetekara, dekakemasu.',
      translation: 'Po śniadaniu wychodzę z domu.',
    ),
  ],
  'teRenyuu': [
    LessonExample(
      japanese: 'あさ おきて、コーヒーを のみます。',
      romaji: 'asa okite, koohiiwo nomimasu.',
      translation: 'Wstaję rano i piję kawę.',
    ),
    LessonExample(
      japanese: 'あさごはんを たべて、しごとに いきます。',
      romaji: 'asagohanwo tabete, shigotoni ikimasu.',
      translation: 'Jem śniadanie i idę do pracy.',
    ),
    LessonExample(
      japanese: 'うちに かえって、ゲームを します。',
      romaji: 'uchini kaete, geemuwo shimasu.',
      translation: 'Wracam do domu i gram.',
    ),
    LessonExample(
      japanese: 'シャワーを あびて、ねます。',
      romaji: 'shawaawo abite, nemasu.',
      translation: 'Biorę prysznic i idę spać.',
    ),
  ],
  'forma_te': [
    LessonExample(japanese: 'たべて', romaji: 'tabete', translation: 'たべる (jeść)'),
    LessonExample(japanese: 'みて', romaji: 'mite', translation: 'みる (oglądać)'),
    LessonExample(
      japanese: 'つくって',
      romaji: 'tsukutte',
      translation: 'つくる (robić)',
    ),
    LessonExample(japanese: 'まって', romaji: 'matte', translation: 'まつ (czekać)'),
    LessonExample(
      japanese: 'つかって',
      romaji: 'tsukatte',
      translation: 'つかう (używać)',
    ),
    LessonExample(japanese: 'かいて', romaji: 'kaite', translation: 'かく (pisać)'),
    LessonExample(
      japanese: 'およいで',
      romaji: 'oyoide',
      translation: 'およぐ (pływać)',
    ),
    LessonExample(japanese: 'よんで', romaji: 'yonde', translation: 'よぶ (wołać)'),
    LessonExample(japanese: 'のんで', romaji: 'nonde', translation: 'のむ (pić)'),
    LessonExample(
      japanese: 'しんで',
      romaji: 'shinde',
      translation: 'しぬ (umierać)',
    ),
    LessonExample(
      japanese: 'はなして',
      romaji: 'hanashite',
      translation: 'はなす (mówić)',
    ),
    LessonExample(japanese: 'して', romaji: 'shite', translation: 'する (robić)'),
    LessonExample(
      japanese: 'きて',
      romaji: 'kite',
      translation: 'くる (przychodzić)',
    ),
    LessonExample(japanese: 'いって', romaji: 'itte', translation: 'いく (iść)'),
  ],
  'teImasu': [
    LessonExample(
      japanese: 'いま にほんごを べんきょうしています。',
      romaji: 'ima nihongowo benyoushiteimasu.',
      translation: 'Teraz uczę się japońskiego.',
    ),
    LessonExample(
      japanese: 'いま、おちゃを のんでいます。',
      romaji: 'imachawo nondeimasu.',
      translation: 'Teraz piję herbatę.',
    ),
    LessonExample(
      japanese: 'けっこん しています。',
      romaji: 'kekon shiteimasu.',
      translation: 'Jestem żonaty / zamężna.',
    ),
    LessonExample(
      japanese: 'ならに すんでいます。',
      romaji: 'narani sundeimasu.',
      translation: 'Mieszkam w Narze.',
    ),
    LessonExample(
      japanese: 'やまださんは ふとっていません。',
      romaji: 'yamadasanha futoteimasen.',
      translation: 'Yamada nie jest gruby.',
    ),
    LessonExample(
      japanese: 'よしかわさんは Tシャツを きています。',
      romaji: 'yoshikawasanhashatsuwo kiteimasu.',
      translation: 'Yoshikawa jest ubrany w koszulkę.',
    ),
  ],
  'teMoi': [
    LessonExample(
      japanese: 'たばこを すっても いいです。',
      romaji: 'tabakowo sutemo iidesu.',
      translation: 'Można palić papierosy.',
    ),
    LessonExample(
      japanese: 'ここに すわっても いいです。',
      romaji: 'kokoni suwatemo iidesu.',
      translation: 'Można tutaj usiąść.',
    ),
    LessonExample(
      japanese: 'すみません。でんわを つかっても いいですか。',
      romaji: 'sumimasen.denwawo tsukatemo iidesuka.',
      translation: 'Przepraszam, czy mogę skorzystać z telefonu?',
    ),
    LessonExample(
      japanese: 'ええ、いいですよ。どうぞ。',
      romaji: 'ee, iidesuyo.douzo.',
      translation: 'Tak, oczywiście. Proszę.',
    ),
  ],
  'teIkenai': [
    LessonExample(
      japanese: 'ここで しゃしんを とっては いけません。',
      romaji: 'kokoshashinwo toteha ikemasen.',
      translation: 'Nie wolno tutaj robić zdjęć.',
    ),
    LessonExample(
      japanese: 'ここで サッカーを しては いけません。',
      romaji: 'kokode sakaawo shiteha ikemasen.',
      translation: 'Nie wolno tutaj grać w piłkę nożną.',
    ),
    LessonExample(
      japanese: 'ここに はいっては いけません。',
      romaji: 'kokoni haiteha ikemasen.',
      translation: 'Nie można tutaj wchodzić.',
    ),
    LessonExample(
      japanese: 'ここで たばこを すっては いけません。',
      romaji: 'kokode tabakowo sutteha ikemasen.',
      translation: 'Nie wolno tutaj palić.',
    ),
    LessonExample(
      japanese: 'この プールで およいでは いけません。',
      romaji: 'kono puurude oyoideha ikemasen.',
      translation: 'Nie wolno pływać w tym basenie.',
    ),
    LessonExample(
      japanese: 'よる うるさく しては いけません。',
      romaji: 'yoru urusaku shiteha ikemasen.',
      translation: 'Nie wolno hałasować w nocy.',
    ),
    LessonExample(
      japanese: 'ドアを あけては いけません。',
      romaji: 'doawo aketeha ikemasen.',
      translation: 'Nie wolno otwierać drzwi.',
    ),
  ],
  'teKudasai': [
    LessonExample(
      japanese: 'ここで しゃしんを とって ください。',
      romaji: 'kokoshashinwo tote kudasai.',
      translation: 'Proszę zrobić tutaj zdjęcie.',
    ),
    LessonExample(
      japanese: 'ここに すわって ください。',
      romaji: 'kokoni suwate kudasai.',
      translation: 'Proszę tutaj usiąść.',
    ),
    LessonExample(
      japanese: 'ちょっと まって ください。',
      romaji: 'choto mate kudasai.',
      translation: 'Proszę chwilę poczekać.',
    ),
    LessonExample(
      japanese: 'ドアを あけて ください。',
      romaji: 'doawo akete kudasai.',
      translation: 'Proszę otworzyć drzwi.',
    ),
    LessonExample(
      japanese: 'もういちど いって ください。',
      romaji: 'mouichido ite kudasai.',
      translation: 'Proszę powiedzieć jeszcze raz.',
    ),
  ],
  'naideKudasai': [
    LessonExample(
      japanese: 'ここで しゃしんを とらないで ください。',
      romaji: 'kokoshashinwo toranaide kudasai.',
      translation: 'Proszę tutaj nie robić zdjęć.',
    ),
    LessonExample(
      japanese: 'たべないで ください。',
      romaji: 'tabenaide kudasai.',
      translation: 'Proszę nie jeść.',
    ),
    LessonExample(
      japanese: 'ここに すわらないで ください。',
      romaji: 'kokoni suwaranaide kudasai.',
      translation: 'Proszę tutaj nie siadać.',
    ),
    LessonExample(
      japanese: 'ドアを あけないで ください。',
      romaji: 'doawo akenaide kudasai.',
      translation: 'Proszę nie otwierać drzwi.',
    ),
    LessonExample(
      japanese: 'おちゃを のまないで ください。',
      romaji: 'ochawo nomanaide kudasai.',
      translation: 'Proszę nie pić herbaty.',
    ),
    LessonExample(
      japanese: 'ここで サッカーを しないで ください。',
      romaji: 'kokode sakkaawo shinaide kudasai.',
      translation: 'Proszę tutaj nie grać w piłkę.',
    ),
  ],
  'maeni': [
    LessonExample(
      japanese: 'テストのまえに べんきょうします。',
      romaji: 'tesutonomaeni benyoushimasu.',
      translation: 'Przed egzaminem pouczę się.',
    ),
    LessonExample(
      japanese: 'あさごはんのまえに、にもつを かくにんします。',
      romaji: 'asagohannomaeni, nimotsuwo kakuninshimasu.',
      translation: 'Przed śniadaniem sprawdzę bagaże.',
    ),
    LessonExample(
      japanese: 'がっこうに いくまえに あさごはんを たべます。',
      romaji: 'gakouni ikumaeni asagohanwo tabemasu.',
      translation: 'Przed pójściem do szkoły jem śniadanie.',
    ),
    LessonExample(
      japanese: 'ねるまえに、シャワーを あびます。',
      romaji: 'nerumaeshawaawo abimasu.',
      translation: 'Przed pójściem spać biorę prysznic.',
    ),
  ],
  'toki': [
    LessonExample(
      japanese: 'こどものとき、プールで およぎたくなかったです。',
      romaji: 'kodomonotoki, puurude oyogitakunakatadesu.',
      translation: 'Kiedy byłem dzieckiem, nie chciałem pływać w basenie.',
    ),
    LessonExample(
      japanese: 'さむいとき、あつい おちゃを のみたいです。',
      romaji: 'samuitoki, atsuichawo nomitaidesu.',
      translation: 'Kiedy jest zimno, chcę pić gorącą herbatę.',
    ),
    LessonExample(
      japanese: 'ひまなとき、はたらきたくないです。',
      romaji: 'himanatoki, hatarakitakunaidesu.',
      translation: 'Kiedy mam wolny czas, nie chcę pracować.',
    ),
  ],
  'kata': [
    LessonExample(
      japanese: 'ATMのつかいかた',
      romaji: 'ATMnotsukaikata',
      translation: 'Sposób użycia bankomatu.',
    ),
    LessonExample(
      japanese: 'かんじのよみかた',
      romaji: 'kanjinoyomikata',
      translation: 'Sposób czytania kanji.',
    ),
    LessonExample(
      japanese: 'きっぷのかいかた',
      romaji: 'kipunokaikata',
      translation: 'Sposób kupienia biletu.',
    ),
    LessonExample(
      japanese: 'ドアの あけかた',
      romaji: 'doa no akekata',
      translation: 'Sposób otwarcia drzwi.',
    ),
    LessonExample(
      japanese: 'でんわの つかいかた',
      romaji: 'denwa no tsukaikata',
      translation: 'Sposób użycia telefonu.',
    ),
    LessonExample(
      japanese: 'ごはんの つくりかた',
      romaji: 'gohan no tsukurikata',
      translation: 'Sposób przygotowania ryżu.',
    ),
    LessonExample(
      japanese: 'この ことばの いいかた',
      romaji: 'kono kotoba no iikata',
      translation: 'Sposób powiedzenia tego słowa.',
    ),
    LessonExample(
      japanese: 'パソコンの なおしかた',
      romaji: 'pasokon no naoshikata',
      translation: 'Sposób naprawy komputera.',
    ),
  ],
  'kute': [
    LessonExample(
      japanese: 'これは たなかさんの はやくて、あたらしい くるま です。',
      romaji: 'koreha tanakasanno hayakute, atarashii kuruma desu.',
      translation: 'To jest szybki i nowy samochód Tanaki.',
    ),
    LessonExample(
      japanese: 'なばらさんは きれいで しずか です。',
      romaji: 'nabarasanha kireide shizuka desu.',
      translation: 'Nabara jest piękna i cicha.',
    ),
    LessonExample(
      japanese: 'この ケーキは おいしくて、やすいです。',
      romaji: 'kono keekiwa oishikute, yasui desu.',
      translation: 'To ciasto jest smaczne i tanie.',
    ),
    LessonExample(
      japanese: 'きょうは さむくて、あめです。',
      romaji: 'kyouha samukute, ame desu.',
      translation: 'Dziś jest zimno i pada deszcz.',
    ),
    LessonExample(
      japanese: 'やまださんは たかくて、かっこいいです。',
      romaji: 'yamadasanha takakute, kakkoii desu.',
      translation: 'Yamada jest wysoki i przystojny.',
    ),
    LessonExample(
      japanese: 'この へやは ひろくて、あかるいです。',
      romaji: 'kono heyaha hirokute, akarui desu.',
      translation: 'Ten pokój jest przestronny i jasny.',
    ),
    LessonExample(
      japanese: 'なばらさんは やさしくて、きれいです。',
      romaji: 'nabarasanha yasashikute, kirei desu.',
      translation: 'Nabara jest miła i ładna.',
    ),
  ],
  'sukiKirai': [
    LessonExample(
      japanese: 'だいすきです。',
      romaji: 'daisukidesu.',
      translation: 'Uwielbiam sushi.',
    ),
    LessonExample(
      japanese: 'とてもすきです。',
      romaji: 'totemosukidesu.',
      translation: 'Bardzo lubię sushi.',
    ),
    LessonExample(
      japanese: 'すきです。',
      romaji: 'sukidesu.',
      translation: 'Lubię sushi.',
    ),
    LessonExample(
      japanese: 'まあまあすきです。',
      romaji: 'maamaasukidesu.',
      translation: 'Tak sobie lubię sushi / Raczej lubię sushi.',
    ),
    LessonExample(
      japanese: 'ふつうです。',
      romaji: 'futsuudesu.',
      translation: 'Jest mi obojętne / Jest normalne.',
    ),
    LessonExample(
      japanese: 'あまりすきじゃありません。',
      romaji: 'amarisujaarimasen.',
      translation: 'Niezbyt lubię sushi.',
    ),
    LessonExample(
      japanese: 'すきじゃありません。',
      romaji: 'sujaarimasen.',
      translation: 'Nie lubię sushi.',
    ),
    LessonExample(
      japanese: 'ぜんぜんすきじゃありません。',
      romaji: 'zenzensujaarimasen.',
      translation: 'W ogóle nie lubię sushi.',
    ),
    LessonExample(
      japanese: 'きらいです。',
      romaji: 'kiraidesu.',
      translation: 'Nie cierpię sushi / Nie lubię sushi.',
    ),
    LessonExample(
      japanese: 'だいきらいです。',
      romaji: 'daikiraidesu.',
      translation: 'Wręcz nienawidzę sushi.',
    ),
  ],
  'totemoAmari': [
    LessonExample(
      japanese: 'ペキンは とても さむいです。',
      romaji: 'pekinha totemo samuidesu.',
      translation: 'W Pekinie jest bardzo zimno.',
    ),
    LessonExample(
      japanese: 'これは とても ゆうめいな えいがです。',
      romaji: 'koreha totemo yuumeina eigadesu.',
      translation: 'To bardzo znany film.',
    ),
    LessonExample(
      japanese: 'シャンハイは あまり さむくないです。',
      romaji: 'shanhaiha amari samukunaidesu.',
      translation: 'W Szanghaju nie jest zbyt zimno.',
    ),
    LessonExample(
      japanese: 'さくらだいがくは あまり ゆうめいな だいがくじゃ ありません。',
      romaji: 'sakuradaigakuha amari yuumeina daigaja arimasen.',
      translation: 'Uniwersytet Sakura nie jest zbyt znanym uniwersytetem.',
    ),
    LessonExample(
      japanese: 'この ケーキは とても おいしいです。',
      romaji: 'kono keeki wa totemo oishii desu.',
      translation: 'To ciasto jest bardzo smaczne.',
    ),
    LessonExample(
      japanese: 'きょうは とても いそがしいです。',
      romaji: 'kyou wa totemo isogashii desu.',
      translation: 'Dziś jestem bardzo zajęty.',
    ),
    LessonExample(
      japanese: 'あの えいがは あまり おもしろくないです。',
      romaji: 'ano eiga wa amari omoshirokunaidesu.',
      translation: 'Tamten film nie jest zbyt interesujący.',
    ),
    LessonExample(
      japanese: 'この みずは とても つめたいです。',
      romaji: 'kono mizu wa totemo tsumetai desu.',
      translation: 'Ta woda jest bardzo zimna.',
    ),
    LessonExample(
      japanese: 'わたしは あまり コーヒーを のみません。',
      romaji: 'watashi wa amari koohii o nomimasen.',
      translation: 'Nie piję zbyt często kawy.',
    ),
  ],
  'cosKiedys': [
    LessonExample(
      japanese: 'どようび、どこかに いきます。',
      romaji: 'doyoubi, dokokani ikimasu.',
      translation: 'W sobotę gdzieś sobie pójdę.',
    ),
    LessonExample(
      japanese: 'なにか のみますか。',
      romaji: 'nanika nomimasuka.',
      translation: 'Czy się czegoś napijesz?',
    ),
    LessonExample(
      japanese: 'だれか ほんを よみます。',
      romaji: 'dareka honwo yomimasu.',
      translation: 'Ktoś czyta książkę.',
    ),
    LessonExample(
      japanese: 'いつか にほんに いきます。',
      romaji: 'itsuka nihonni ikimasu.',
      translation: 'Kiedyś pojadę do Japonii.',
    ),
    LessonExample(
      japanese: 'あした どこも いきません。',
      romaji: 'ashita dokomo ikimasen.',
      translation: 'Jutro donikąd nie idę.',
    ),
    LessonExample(
      japanese: 'あさごはんに なにも たべませんでした。',
      romaji: 'asagohanni nanimo tabemasendeshita.',
      translation: 'Na śniadanie nic nie zjadłem.',
    ),
    LessonExample(
      japanese: 'だれも きょうとに いきません。',
      romaji: 'daremo youtoni ikimasen.',
      translation: 'Nikt nie jedzie do Kioto.',
    ),
    LessonExample(
      japanese: 'いつも くるまに のります。',
      romaji: 'itsumo kurumani norimasu.',
      translation: 'Zawsze jeżdżę samochodem.',
    ),
  ],
  'ichiban': [
    LessonExample(
      japanese: 'にほん のなかで なにが いちばん すきですか。',
      romaji: 'nihon nonakade naniga ichiban sukidesuka.',
      translation: 'Co lubisz najbardziej w Japonii?',
    ),
    LessonExample(
      japanese: 'アニメと たべものは いちばん すきです。',
      romaji: 'animeto tabemonoha ichiban sukidesu.',
      translation: 'Anime i jedzenie lubię najbardziej.',
    ),
  ],
  'yori': [
    LessonExample(
      japanese: 'にほんは ポーランドより おおきいです。',
      romaji: 'nihonha poorandoyori ookiidesu.',
      translation: 'Japonia jest większa niż Polska.',
    ),
    LessonExample(
      japanese: 'すしは ラーメンより おいしいです。',
      romaji: 'sushiha raamenyori oishiidesu.',
      translation: 'Sushi jest smaczniejsze niż ramen.',
    ),
    LessonExample(
      japanese: 'いちごは りんごより ちいさいです。',
      romaji: 'ichigoha ringoyori chiisaidesu.',
      translation: 'Truskawka jest mniejsza niż jabłko.',
    ),
    LessonExample(
      japanese: 'きょうは きのうより あたたかいです。',
      romaji: 'youha kinouyori atatakaidesu.',
      translation: 'Dziś jest cieplej niż wczoraj.',
    ),
    LessonExample(
      japanese: 'コーヒーのほうが すきです。',
      romaji: 'koohiinohouga sukidesu.',
      translation: 'Bardziej lubię kawę.',
    ),
    LessonExample(
      japanese: 'ポップの ほうが すきです。',
      romaji: 'popuno houga sukidesu.',
      translation: 'Bardziej lubię pop.',
    ),
    LessonExample(
      japanese: 'すしと ラーメンと どちらが すきですか。',
      romaji: 'sushito raamento dochiraga sukidesuka.',
      translation: 'Które lubisz bardziej: sushi czy ramen?',
    ),
    LessonExample(
      japanese: 'コーヒーより おちゃのほうが すきです。',
      romaji: 'koohiiyorichanohouga sukidesu.',
      translation: 'Bardziej lubię herbatę niż kawę.',
    ),
    LessonExample(
      japanese: 'いぬより ねこのほうが すきです。',
      romaji: 'inuyori nekonohouga sukidesu.',
      translation: 'Bardziej lubię koty niż psy.',
    ),
    LessonExample(
      japanese: 'なつより ふゆのほうが すきです。',
      romaji: 'natsuyori fuyunohouga sukidesu.',
      translation: 'Bardziej lubię zimę niż lato.',
    ),
    LessonExample(
      japanese: 'あさのほうが すきです。',
      romaji: 'asanohouga sukidesu.',
      translation: 'Bardziej lubię poranki.',
    ),
    LessonExample(
      japanese: 'ひとりのほうが すきです。',
      romaji: 'hitorinohouga sukidesu.',
      translation: 'Wolę być sam.',
    ),
    LessonExample(
      japanese: 'うちにいるほうが すきです。',
      romaji: 'uchiniiruhouga sukidesu.',
      translation: 'Wolę być w domu.',
    ),
  ],
  'tai': [
    LessonExample(
      japanese: 'わたしは りんごを たべたいです。',
      romaji: 'watashiha ringowo tabetaidesu.',
      translation: 'Chcę zjeść jabłko.',
    ),
    LessonExample(
      japanese: 'わたしは りんごを たべたくないです。',
      romaji: 'watashiha ringowo tabetakunaidesu.',
      translation: 'Nie chcę jeść jabłka.',
    ),
    LessonExample(
      japanese: 'とうきょうに いるとき、あたらしい かばんを かいたいです。',
      romaji: 'touyouni irutoki, atarashii kabanwo kaitaidesu.',
      translation: 'Chcę kupić nową torbę, kiedy będę w Tokio.',
    ),
    LessonExample(
      japanese: 'もんだいが あるとき、せんせいに あいたいです。',
      romaji: 'mondaiga arutoki, senseini aitaidesu.',
      translation: 'Chcę spotkać nauczyciela, kiedy mam problem.',
    ),
    LessonExample(
      japanese: 'くるまが ほしいです。',
      romaji: 'kurumaga hoshiidesu.',
      translation: 'Chcę samochód.',
    ),
    LessonExample(
      japanese: 'ゲームが ほしいです。',
      romaji: 'geemuga hoshiidesu.',
      translation: 'Chcę grę.',
    ),
    LessonExample(
      japanese: 'おかねが ほしいです。',
      romaji: 'okanega hoshiidesu.',
      translation: 'Chcę pieniądze.',
    ),
    LessonExample(
      japanese: 'コンピューターが ほしくないです。',
      romaji: 'konyuutaaga hoshikunaidesu.',
      translation: 'Nie chcę komputera.',
    ),
    LessonExample(
      japanese: 'あたらしい かばんが ほしいです。',
      romaji: 'atarashii kaban ga hoshiidesu.',
      translation: 'Chcę nową torbę.',
    ),
    LessonExample(
      japanese: 'この ほんが ほしいです。',
      romaji: 'kono hon ga hoshiidesu.',
      translation: 'Chcę tę książkę.',
    ),
    LessonExample(
      japanese: 'わたしは ねこが ほしいです。',
      romaji: 'watashi wa neko ga hoshiidesu.',
      translation: 'Chcę kota.',
    ),
    LessonExample(
      japanese: 'なにが ほしいですか。',
      romaji: 'nani ga hoshiidesu ka.',
      translation: 'Czego chcesz?',
    ),
    LessonExample(
      japanese: 'やすい とけいが ほしいです。',
      romaji: 'yasui tokei ga hoshiidesu.',
      translation: 'Chcę tani zegarek.',
    ),
  ],
  'mashou': [
    LessonExample(
      japanese: 'たべに いきましょう。',
      romaji: 'tabeni ishou.',
      translation: 'Chodźmy zjeść.',
    ),
    LessonExample(
      japanese: 'いきましょう。',
      romaji: 'ikimashou.',
      translation: 'Chodźmy.',
    ),
    LessonExample(
      japanese: 'はじめましょう。',
      romaji: 'hajimemashou.',
      translation: 'Zacznijmy.',
    ),
    LessonExample(
      japanese: 'いっしょに べんきょうしましょう。',
      romaji: 'isshoni benkyoushimashou.',
      translation: 'Uczmy się razem.',
    ),
    LessonExample(
      japanese: 'おちゃを のみましょう。',
      romaji: 'ochawo nomimashou.',
      translation: 'Wypijmy herbatę.',
    ),
    LessonExample(
      japanese: 'あした えいがを みましょう。',
      romaji: 'ashita eigawo mimashou.',
      translation: 'Jutro obejrzyjmy film.',
    ),
    LessonExample(
      japanese: 'おすしを たべに いきませんか。',
      romaji: 'osushiwo tabeni ikimasenka.',
      translation: 'Może pójdziemy zjeść sushi?',
    ),
    LessonExample(
      japanese: 'いっしょに べんきょうしませんか。',
      romaji: 'isshoni benkyoushimasenka.',
      translation: 'Może uczyć się razem?',
    ),
    LessonExample(
      japanese: 'おちゃを のみませんか。',
      romaji: 'ochawo nomimasenka.',
      translation: 'Może wypijemy herbatę?',
    ),
    LessonExample(
      japanese: 'えいがを みませんか。',
      romaji: 'eigawo mimasenka.',
      translation: 'Może obejrzymy film?',
    ),
    LessonExample(
      japanese: 'さんぽしませんか。',
      romaji: 'sanposhimasenka.',
      translation: 'Może pójdziemy na spacer?',
    ),
    LessonExample(
      japanese: 'この しごとを しませんか。',
      romaji: 'kono shigoto wo shimasenka.',
      translation: 'Może podejmiesz tę pracę?',
    ),
  ],
  'poniewazKara': [
    LessonExample(
      japanese: 'じかんが ありませんから、しんぶんを よみません。',
      romaji: 'jikanga arimasenkara, shinbunwo yomimasen.',
      translation: 'Ponieważ nie mam czasu, nie czytam gazet.',
    ),
    LessonExample(
      japanese: 'そとが さむいですから、どこも いきません。',
      romaji: 'sotoga samuidesukara, dokomo ikimasen.',
      translation: 'Ponieważ jest zimno na dworze, donikąd nie wychodzę.',
    ),
    LessonExample(
      japanese: 'まいあさ、しんぶんを よみますか。',
      romaji: 'maiasa, shinbunwo yomimasuka.',
      translation: 'Czy codziennie rano czytasz gazety?',
    ),
    LessonExample(
      japanese: 'いいえ、よみません。じかんが ありませんから。',
      romaji: 'iie, yomimasen.jikanga arimasenkara.',
      translation: 'Nie, nie czytam. Ponieważ nie mam czasu.',
    ),
    LessonExample(
      japanese: 'あめが ふっているので、うちに います。',
      romaji: 'ame ga futte iru node, uchi ni imasu.',
      translation: 'Ponieważ pada deszcz, jestem w domu.',
    ),
    LessonExample(
      japanese: 'おなかが いたいから、くすりを のみました。',
      romaji: 'onaka ga itai kara, kusuri o nomimashita.',
      translation: 'Ponieważ bolał mnie brzuch, wziąłem lekarstwo.',
    ),
    LessonExample(
      japanese: 'つかれたから、はやく ねます。',
      romaji: 'tsukareta kara, hayaku nemasu.',
      translation: 'Ponieważ jestem zmęczony, wcześnie idę spać.',
    ),
    LessonExample(
      japanese: 'この ほんは おもしろいから、よんでみてください。',
      romaji: 'kono hon wa omoshiroi kara, yonde mite kudasai.',
      translation: 'Ponieważ ta książka jest interesująca, przeczytaj ją.',
    ),
    LessonExample(
      japanese: 'えいがが はじまるから、いそぎましょう。',
      romaji: 'eiga ga hajimaru kara, isogimashou.',
      translation: 'Ponieważ film się zaczyna, pośpieszmy się.',
    ),
    LessonExample(
      japanese: 'しごとが おわったから、ともだちと あいました。',
      romaji: 'shigoto ga owatta kara, tomodachi to aimashita.',
      translation: 'Ponieważ skończyłem pracę, spotkałem się z przyjacielem.',
    ),
  ],
  'karaMade': [
    LessonExample(
      japanese: 'しちじ から じゅうじ まで',
      romaji: 'Shichi-ji kara juu-ji made',
      translation: 'Od 7 do 10.',
    ),
    LessonExample(
      japanese: 'くじ から ごじ まで です。',
      romaji: 'kuji kara goji made desu.',
      translation: 'Od 9 do 5.',
    ),
    LessonExample(
      japanese: 'じゅうじ さんじゅっぷん から しちじ さんじゅっぷん まで です。',
      romaji: 'juuji sajupun kara shichiji sajupun made desu.',
      translation: 'Od 10:30 do 7:30.',
    ),
    LessonExample(
      japanese: 'くじ から ろくじ さんじゅっぷん まで です。',
      romaji: 'kuji kara rokuji sajupun made desu.',
      translation: 'Od 9 do 6:30.',
    ),
    LessonExample(
      japanese: 'くじ じゅうごふん から ごじ よんじゅうごふん まで です。',
      romaji: 'kujijuugofun kara goji yojuugofun made desu.',
      translation: 'Od 9:15 do 5:45.',
    ),
    LessonExample(
      japanese: 'ぎんこう は なんじ から なんじ まで ですか。',
      romaji: 'ginkou ha nanji kara nanji made desuka.',
      translation: 'Od której do której jest otwarty bank?',
    ),
    LessonExample(
      japanese: 'ゆうびんきょく は なんじ から なんじ まで ですか。',
      romaji: 'yuubinyoku ha nanji kara nanji made desuka.',
      translation: 'Od której do której jest otwarta poczta?',
    ),
    LessonExample(
      japanese: 'デパート は なんじ から なんじ まで ですか。',
      romaji: 'depaato ha nanji kara nanji made desuka.',
      translation: 'Od której do której jest otwarty dom handlowy?',
    ),
    LessonExample(
      japanese: 'としょかん は なんじ から なんじ まで ですか。',
      romaji: 'shokan ha nanji kara nanji made desuka.',
      translation: 'Od której do której jest otwarta biblioteka?',
    ),
    LessonExample(
      japanese: 'かいしゃ は なんじ から なんじ まで ですか。',
      romaji: 'sha ha nanji kara nanji made desuka.',
      translation: 'Od której do której jest otwarta firma?',
    ),
    LessonExample(
      japanese: 'じゅう ページ から にじゅう ページ まで よんで ください。',
      romaji: 'Juu peeji kara nijuu peeji made yonde kudasai.',
      translation: 'Proszę przeczytać od strony 10 do 20.',
    ),
    LessonExample(
      japanese: 'おおさか から しぶや まで',
      romaji: 'Osaka kara shibuya made',
      translation: 'Z Osaki do Shibuyi.',
    ),
    LessonExample(
      japanese: 'かいしゃの ひるやすみ は じゅうにじ から いちじ まで です。',
      romaji: 'Kaisha no hiruyasumi wa juu-ni-ji kara ichi-ji made desu.',
      translation: 'Przerwa obiadowa w pracy jest od 12 do 1.',
    ),
    LessonExample(
      japanese: 'きょうと から なら まで でんしゃで にじかん かかります。',
      romaji: 'Kyouto kara Nara made densha de ni-jikan kakarimasu.',
      translation: 'Podróż z Kioto do Nary trwa 2 godziny.',
    ),
  ],
  'pozycja': [
    LessonExample(
      japanese: 'レストランは スーパーの となり です。',
      romaji: 'resutoranha suupaano tonari desu.',
      translation: 'Restauracja jest koło marketu.',
    ),
    LessonExample(
      japanese: 'テレビは テーブルの まえ です。',
      romaji: 'terebiha teeburuno mae desu.',
      translation: 'Telewizor jest przed stołem.',
    ),
    LessonExample(
      japanese: 'ほんは つくえの うえ です。',
      romaji: 'honha tsukueno ue desu.',
      translation: 'Książka jest na biurku.',
    ),
    LessonExample(
      japanese: 'いすは つくえの まえ です。',
      romaji: 'isuha tsukueno mae desu.',
      translation: 'Krzesło jest przed biurkiem.',
    ),
    LessonExample(
      japanese: 'ぞうは ほんの うしろ です。',
      romaji: 'zouha honno ushiro desu.',
      translation: 'Słoń jest za książką.',
    ),
    LessonExample(
      japanese: 'キリンは つくえと いすの あいだ です。',
      romaji: 'kirinha tsukueto isuno aida desu.',
      translation: 'Żyrafa jest pomiędzy biurkiem a krzesłem.',
    ),
    LessonExample(
      japanese: 'じてんしゃは いすの となり です。',
      romaji: 'jishaha isuno tonari desu.',
      translation: 'Rower jest obok krzesła.',
    ),
    LessonExample(
      japanese: 'えんぴつは ノートの うえ です。',
      romaji: 'enpitsuha nootono ue desu.',
      translation: 'Ołówek jest na notesie.',
    ),
    LessonExample(
      japanese: 'いすは つくえと ベッドの あいだ です。',
      romaji: 'isuha tsukueto bedono aida desu.',
      translation: 'Krzesło jest pomiędzy biurkiem a łóżkiem.',
    ),
    LessonExample(
      japanese: 'ボールは いすの みぎ です。',
      romaji: 'booruha isuno migi desu.',
      translation: 'Piłka jest na prawo od krzesła.',
    ),
    LessonExample(
      japanese: 'さいは ほんと ぞうの あいだ です。',
      romaji: 'saiha honto zouno aida desu.',
      translation: 'Kość jest pomiędzy książką a słoniem.',
    ),
    LessonExample(
      japanese: 'しゃしんは ベッドの うしろ です。',
      romaji: 'shashinha bedono ushiro desu.',
      translation: 'Fotografia jest za łóżkiem.',
    ),
  ],
  'miecCos': [
    LessonExample(
      japanese: 'ペンを もっています。',
      romaji: 'penwo moteimasu.',
      translation: 'Mam długopis.',
    ),
    LessonExample(
      japanese: 'くるまを もっています。',
      romaji: 'kurumawo moteimasu.',
      translation: 'Mam samochód.',
    ),
    LessonExample(
      japanese: 'かばんを もっています。',
      romaji: 'kabanwo moteimasu.',
      translation: 'Mam torbę.',
    ),
    LessonExample(
      japanese: 'スマホを もっています。',
      romaji: 'sumahowo moteimasu.',
      translation: 'Mam smartfona.',
    ),
    LessonExample(
      japanese: 'おかねを もっています。',
      romaji: 'okanewo moteimasu.',
      translation: 'Mam pieniądze.',
    ),
    LessonExample(
      japanese: 'いぬを もっています。',
      romaji: 'inuwo moteimasu.',
      translation: 'Mam psa.',
    ),
    LessonExample(
      japanese: 'パソコンを もっています。',
      romaji: 'pasokonwo moteimasu.',
      translation: 'Mam komputer.',
    ),
    LessonExample(
      japanese: 'きょうだいを もっています。',
      romaji: 'youdaiwo moteimasu.',
      translation: 'Mam rodzeństwo.',
    ),
    LessonExample(
      japanese: 'かさを もっています。',
      romaji: 'kasawo moteimasu.',
      translation: 'Mam przy sobie parasol.',
    ),
  ],
  'dawanieOtrzymywanie': [
    LessonExample(
      japanese: 'わたしは せんせいに コーヒーを あげました。',
      romaji: 'watashiha senseini koohiiwo agemashita.',
      translation: 'Dałem nauczycielowi kawę.',
    ),
    LessonExample(
      japanese: 'イーさんに ほんを かしました。',
      romaji: 'iisanni honwo kashimashita.',
      translation: 'Pożyczyłem książkę panu Lee.',
    ),
    LessonExample(
      japanese: 'たろうくんに えいごを おしえます。',
      romaji: 'taroukunni eigowo oshiemasu.',
      translation: 'Uczę Taro języka angielskiego.',
    ),
    LessonExample(
      japanese: 'かいしゃに でんわを かけます。',
      romaji: 'shani denwawo kakemasu.',
      translation: 'Zadzwonię do biura.',
    ),
    LessonExample(
      japanese: 'きむらさんは やまださんに ほんを もらいました。',
      romaji: 'kimurasanha yamadasanni honwo moraimashita.',
      translation: 'Pan Kimura dostał od pana Yamady książkę.',
    ),
    LessonExample(
      japanese: 'わたしは カリナさんに CDを かりました。',
      romaji: 'watashiha karinasanni CDwo karimashita.',
      translation: 'Pożyczyłam CD od Kariny.',
    ),
    LessonExample(
      japanese: 'わたしは ワンさんに ちゅうごくごを ならいました。',
      romaji: 'watashiha wansanchuugokugowo naraimashita.',
      translation: 'Uczę się chińskiego od pana Wanga.',
    ),
    LessonExample(
      japanese: 'きむらさんは やまださんから はなを もらいました。',
      romaji: 'kimurasanha yamadasankara hanawo moraimashita.',
      translation: 'Pan Kimura dostał kwiaty od pana Yamady.',
    ),
    LessonExample(
      japanese: 'ぎんこうから おかねを かりました。',
      romaji: 'ginkoukara okanewo karimashita.',
      translation: 'Pożyczyłam pieniądze z banku.',
    ),
  ],
  'nominalizacja': [
    LessonExample(
      japanese: 'しゅみは およぐことです。',
      romaji: 'shumiha oyogukotodesu.',
      translation: 'Moim hobby jest pływanie.',
    ),
    LessonExample(
      japanese: 'うみで およぐのが すきです。',
      romaji: 'umide oyogunoga sukidesu.',
      translation: 'Lubię pływać w morzu.',
    ),
    LessonExample(
      japanese: 'コーヒーを つくるのが すきです。',
      romaji: 'koohiiwo tsukurunoga sukidesu.',
      translation: 'Lubię robić kawę.',
    ),
    LessonExample(
      japanese: 'わたしは まつのが すきじゃないです。',
      romaji: 'watashiha matsunoga sujanaidesu.',
      translation: 'Nie lubię czekać.',
    ),
    LessonExample(
      japanese: 'わたしは すしを つくるのが とくいです。',
      romaji: 'watashiha sushiwo tsukurunoga tokuidesu.',
      translation: 'Jestem dobry w robieniu sushi.',
    ),
    LessonExample(
      japanese: 'なまえを おぼえるのが にがてです。',
      romaji: 'namaewo oboerunoga nigatedesu.',
      translation: 'Trudno mi zapamiętywać imiona.',
    ),
    LessonExample(
      japanese: 'ねるまえに ほんを よむのが だいすきです。',
      romaji: 'nerumaeni honwo yomunoga daisukidesu.',
      translation: 'Najbardziej lubię czytać przed snem.',
    ),
    LessonExample(
      japanese: 'いもうとは くるまを うんてんするのが こわいです。',
      romaji: 'imoutoha kurumawo untensurunoga kowaidesu.',
      translation: 'Moja siostra boi się jeździć samochodem.',
    ),
    LessonExample(
      japanese: 'ちちは りょうりを つくるのが じょうずです。',
      romaji: 'chichiha youriwo tsukurunogajouzudesu.',
      translation: 'Mój tata dobrze gotuje.',
    ),
    LessonExample(
      japanese: 'こどもたちは そとで あそぶのが すきです。',
      romaji: 'kodomotachiha sotode asobunoga sukidesu.',
      translation: 'Dzieci lubią bawić się na dworze.',
    ),
    LessonExample(
      japanese: 'にほんごを はなすのが いちばん むずかしいです。',
      romaji: 'nihongowo hanasunoga ichiban muzukashiidesu.',
      translation: 'Najtrudniejsze jest mówienie po japońsku.',
    ),
    LessonExample(
      japanese: 'あめの おとを きくのが すきです。',
      romaji: 'ameno otowo kikunoga sukidesu.',
      translation: 'Lubię słuchać deszczu.',
    ),
    LessonExample(
      japanese: 'にほんごを べんきょうすることが すきです。',
      romaji: 'nihongowo benkyousurukotoga sukidesu.',
      translation: 'Lubię uczyć się japońskiego.',
    ),
    LessonExample(
      japanese: 'えいがを みることが すきです。',
      romaji: 'eigawo mirukotoga sukidesu.',
      translation: 'Lubię oglądać filmy.',
    ),
    LessonExample(
      japanese: 'ここで はたらくことが できます。',
      romaji: 'kokode hatarakukotoga dekimasu.',
      translation: 'Można tu pracować.',
    ),
    LessonExample(
      japanese: 'やくそくを わすれることは よくないです。',
      romaji: 'yakusokuwo wasurerukotoha yokunaidesu.',
      translation: 'Zapominanie o obietnicach jest złe.',
    ),
    LessonExample(
      japanese: 'くるまを うんてんすることが じょうずです。',
      romaji: 'kurumawo untensurukotoga jouzudesu.',
      translation: 'Dobrze umiem prowadzić samochód.',
    ),
  ],
  'komentowanie': [
    LessonExample(
      japanese: 'たなかさんは　かみが　ながいです。',
      romaji: 'tanakasanha　kamiga　nagaidesu.',
      translation: 'Pan Tanaka ma długie włosy.',
    ),
    LessonExample(
      japanese: 'ポーランドは　りょうりが　おいしいです。',
      romaji: 'poorandoha　youriga　oishiidesu.',
      translation: 'Polska kuchnia jest smaczna.',
    ),
  ],
  'narimasu': [
    LessonExample(
      japanese: 'くらくなりました。',
      romaji: 'kurakunarimashita.',
      translation: 'Zrobiło się ciemno.',
    ),
    LessonExample(
      japanese: 'つよくなりました。',
      romaji: 'tsuyokunarimashita.',
      translation: 'Stał się silny.',
    ),
    LessonExample(
      japanese: 'ねむくなりました。',
      romaji: 'nemukunarimashita.',
      translation: 'Zrobiło się senno.',
    ),
    LessonExample(
      japanese: 'きれいになりました。',
      romaji: 'kireininarimashita.',
      translation: 'Stało się ładne.',
    ),
    LessonExample(
      japanese: 'じょうずになりました。',
      romaji: 'jouzuninarimashita.',
      translation: 'Stał się lepszy / biegły.',
    ),
    LessonExample(
      japanese: 'ぶちょうになりました。',
      romaji: 'buchouninarimashita.',
      translation: 'Został managerem.',
    ),
    LessonExample(
      japanese: 'さむくなりました。',
      romaji: 'samukunarimashita.',
      translation: 'Zrobiło się zimno.',
    ),
  ],
  'opisywanie_stanu': [
    LessonExample(
      japanese: 'よしかわさんは　めがねをかけていません。',
      romaji: 'yoshikawasanha　meganewokaketeimasen.',
      translation: 'Yoshikawa-san ma założone okulary.',
    ),
    LessonExample(
      japanese: 'やまださんは　シャツを　きていません。',
      romaji: 'yamadasanshatsuwo　kiteimasen.',
      translation: 'Yamada nie ma założonej koszuli.',
    ),
    LessonExample(
      japanese: 'やまださんは　かさを　もっています。',
      romaji: 'yamadasanha　kasawo　moteimasu.',
      translation: 'Yamada-san trzyma parasol.',
    ),
    LessonExample(
      japanese: 'たなかさんは めがねを かけています。',
      romaji: 'tanakasanha meganewo kaketeimasu.',
      translation: 'Tanaka ma założone okulary.',
    ),
    LessonExample(
      japanese: 'りさんは ねています。',
      romaji: 'risanha neteimasu.',
      translation: 'Pan Li śpi.',
    ),
    LessonExample(
      japanese: 'ドアが あいています。',
      romaji: 'doaga aiteimasu.',
      translation: 'Drzwi są otwarte.',
    ),
    LessonExample(
      japanese: 'しょくどうで たべています。',
      romaji: 'shokudoude tabeteimasu.',
      translation: 'Je w stołówce.',
    ),
  ],
};
