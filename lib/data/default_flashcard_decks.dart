import '../utils/anki_import.dart';

class DefaultFlashcardDeck {
  const DefaultFlashcardDeck({
    required this.id,
    required this.name,
    required this.source,
  });

  final String id;
  final String name;
  final String source;

  List<({String word, String translation})> items() {
    try {
      return parseAnkiExport(source)
          .map((item) => (word: item.translation, translation: item.word))
          .toList();
    } on FormatException {
      return const <({String word, String translation})>[];
    }
  }
}

const List<DefaultFlashcardDeck> defaultFlashcardDecks = [
  DefaultFlashcardDeck(
    id: 'deck_lekcje_japonski',
    name: 'Lekcje Japoński',
    source: '''
Lekcje Japoński
#separator:tab
#html:false
ta osoba,    on , ona\tano hito あの ひと  (ano kata) あの かた
sufiks dodawany do nazw krajów, tworzący narodowość\t~jin  じん
nauczyciel, instruktor (nie używa się jak się mówi o sobie)\tsensei せんせい
nauczyciel, instruktor\tkyoushi  きょうし
uczeń, student\tgakusei   がくせい
pracownik firmy\tkaishain かいしゃいん
lekarz\tisha  いしゃ
ile lat\tnansai なんさい
tak\thai はい
nie\tiie  いいえ
Przepraszam, ale ...\tshitsurei desuga   しつれい ですが
Jak się masz? (Spotykam Ciebie po raz pierwszy. Używa się na początku przedstawiania się )\thajimemashite  はじめまして
Miło mi poznać. (Proszę o dobry kontakt w przyszłości, proszę być dla mnie miły. Używa się na koniec  przedstawiania się)\tdōzo yoroshiku onegaishimasu  -  どうぞ よろしく おねがいします
To jest pan/pani\tKore wa ~  ~ san desu.  これ わ ~   ~さん です
Uczelnia, Uniwersytet\tDaigaku  だいがく
Ameryka\tAmerica
Anglia\tIgirisu
Indie\tIndo
Indonezja\tIndoneshia
Korea południowa\tKankoku
Chiny\tChūgoku
Niemcy\tDoitsu
Japonia\tNihon
Francja\tFuransu
Brazylia\tBurajiru
Polska\tPōrando
Tajlandia\tTai
sala, klasa\tきょうしつ kyoushitsu
stołówka\tしょくどう shokudou
biuro\tじむしょ  jimusho
sala konferencyjna, sala spotkań\tかいぎしつ - kaigishitsu
recepcja, sekretariat\tうけつけ  uketsuke
lobby\tろびー - robi
pokój\tへや  -　heya
schody\tかいだん  kaidan
otearai/toire - toaleta\tおてあらい   /  といれ
winda\tえれべーたー - erebeetaa
schody ruchome\tえすかれーたー - Esukarētā
kraj\t[お] くに  - o kuni
firma\tかいしゃ - kaisha
dom (odpowiednik home z angielskiego)\tうち  - uchi
dom (odpowiednij house), dom jako budynek\tいえ – ie
telefon\tでんわ – denwa
buty\tくつ – kutsu
krawat\tねくたい  - nekutai
wino\tわいん – wain
papierosy\tたばこ – tabako
wysepka, sklep, stoisko\tうりば – uriba
Gazeta kolorowa, magazyn\t(ざっし) Zasshi
Książka\t(ほん) Hon
Kaseta\tTēpu
Samochód\tKuruma  /   jidōsha  くるま      じどうしゃ
Komputer\tkonpyūtā
Kamera\tAparat
Język japoński\t(にほんご) Nihongo
Notes, zeszyt\tNōto
Notesik mały\tTechō
Parasol\t(かさ) Kasa
Biurko\t(つくえ) Tsukue
Ołówek\t(えんぴつ) Enpitsu
Czekolada\tChokorēto
Długopis kulkowy\tBōrupen
Karta telefoniczna\tTelehon kādo
Kawa\tKōhī
Klucze\t(かぎ) Kagi
Radio\tRajio　ラジオ
Słownik\t(じしょ) Jisho
Gazeta (czarno-biała)\t(しんぶん) Shinbun
Tanaka jest uczniem.  Zdanie ktoś / ja jest czymś tworzenie\tたなかさんは　がくせいです。 |Tanaka-san wa | gakusei |  desu.
Nie jestem lekarzem.   Tworzenie przeczenia\tわたしは　いしゃじゃない　です。| Watashi wa | isha | ja nai desu|
Tanaka san jest lekarzem? Tworzenie pytania\tTanaks san wa Isha desu ka?
Zaimki wskazujące to te tamto tamte\tKore - blisko mówiącego  Sore blisko słuchającego Are daleko od obu
Pytanie czyj jest notes? Blisko mówcy\tKore wa dare no nooto desu ka?   /  Kono nooto wa dare no desu ka?
nad, ponad, na\tUe
Pod, poniżej, dół\tShita した
Lewo, na lewo\tHidari
Prawo, na prawo\tMigi
Z tyłu, zza\tUshiro
Z przodu, przed\tMae
W, w środku\tNaka
Pomiędzy\tAida
W pobliżu\tTonari
Blisko przysłówek\tChikaku ちかく
W okolicy\tMawari
terazniejszy\tmasu
terazniejszy przeczenie\tmasen
przeszly\tmashita
przeczenie przeszlego\tmasen + deshita
centrum handlowe\tdepāto
bank\tginkō
poczta\tyūbinkyoku  ゆうびんきょく
Biblioteka\ttoshokan
Galeria sztuki\tbijutsukan
Teraz\tima
połowa\than
która godzina\tnan-ji
ile minut\tNan-pun
przed południem\tgozen
po poługniu\tgogo
rano\tasa
południe\thiru
wieczór\tban (yoru)
Przedwczoraj\tototoi
Wczoraj\tkinō
Dziś\tkyō
Jutro\tashita あした（明日）
Pojutrze\tasatte
Dziś rano\tkesa
Dziś wieczorem\tkonban
Wolne, wakacje\tyasumi
Przerwa śniadaniowa, lunch\thiruyasumi
Każdego ranka, co rano\tmaiasa
Każdego wieczora, co wieczór\tmaiban
Codziennie\tMainichi
Numer\tBangō
Jaki numer\tnan-ban
Ale to jest ciężkie! Straszne, prawda? Ojej, ale ciężko. (używa się, żeby wyrazić sympatię w stosunku do rozmówcy)\tTaihen desu ne.
po tym, potem\tsore kara
i\tそして
lekarstwa, medycyna\tkusuri くすり
tak samo\tissho　いっしょ
tutaj\tkoko ここ
dobrze?\tii   いい？
od dzisiaj\tきょうから (kyou kara)
naprawde\tほんと
droga\tみち
urodziny\tたんじょうび
w zeszłym roku\tきょねん
nie wiem\tshiranai   しらない
mieć wolne\tひまが　ある　　ひまが　あります　ありません
pogoda\ttenki てんき
festiwal\tomatsuri 　　おまつり
zima\tfuyu  ふゆ
przyjąłem/zrozumiałem\tりょうかい　です
ma to sens, rozumiem\tなるほど
fotograf\tshashinka しゃしんか
posiłek\tshokuji  しょくじ
taki sam\tonaji   おなじ
osoba\tkata　かた　　方
własna żona\ttsuma つま
zawsze\tいつ も
być w czymś dobry\tjouzu　じょうず
styl życia\tseikatsu  せいかつ
dużo - przysłówek np dużo jeść\ttakusan たくさん
proszę chwileczkę poczekaj\tchiotto matte kudasai  ちょっとまってください
w takim razie...\tJa  じゃ
miasto\tmachi  まち
nie przeszkadza mi to\tiiyo   いいよ
za zewnątrz\tsoto そと
w przyszłym miesiącu\traigetsu らいげつ
obietnica\tjakusoku やくそく  yokusoku ga aru  やくそくが　ある　umówiłem sie z kimś
kwiaciarnia\thanaya はなや zazwyczaj dodanie ya や oznacza sklep specjalistyczny czegoś
być w czymś beznadziejnym (najczęściej o sobie)\tへた　na przymiotnik 　下手
ktoś nie jest w czymś rewelacyjny\tjouzu janai じょうず じゃない
mój mąż\totto おっと
czyjś mąż\tだんなさん
czyjaś żona\tokusan おくさん
zeszły, obecny, przyszły np (tydzień)\t先週　せんしゅう　・　今週　こんしゅう　・　来週　らいしゅう
sprawa do załatwienia / zajęcie / coś do zrobienia\tyouji ようじ
czasami\ttokidoki ときどき
w ogóle / wcale\tzenzen  ぜんぜん
często\tyoku  よく
podręcznik\tきょうかしょ  教科書
wrona\tカラス
dzbanek na wodę\tみずさし 水差し
kamień\tいし　石
tam\tsoko  そこ　　　そこに
zazwyczaj\tたいてい
bagaże torby, kartony, paczki\tにもつ
jej / jego\tかのじょ kanojo   /  かれの kareno
bliski, niedalegi przymiotnik\t近い　ちかい
u ciebie / po twojej stronie\tsochira   そちら
pomoc / pomagać\ttetsudai てつだい　手伝い　　手伝いをします　　  czasownik てつだう
dziwny\tへん　　hen
ogolnie pora deszczowa\tうき
pora roku\tきせつ
duszno\tむしあつい
temperatura\tきおん
kropka\tてん
stopnie\tど
pamiętnik\tにっき
przyszłość\tみらい
razem\tisshoni いっしょに
dźwięk\tおと oto  音
pociąg\tでんしゃ
autobus\tバス
rower\tじてんしゃ
taxówka\tタクシー
samolot\tひこうき
statek, łódka\tふね
metro\tちかてつ
bullet pociąg\tしんかんせん
motor\tバイク
koń\tうま
królik\tうさぎ
krowa\tうし
świnia\tぶた
owca\tひつじ
małpa\tさる
niedźwiedź\tくま
wilk\tookami おおかみ
lis\tきつね
jeleń\tしか
panda\tぱんだ
krewni\tしんるい
zakupy\tかいもの kaimono
rodzice\tりょうしん
pytanie\tしつもん
dokumenty\tしょるい
prosto (np ide prosto)\tまっすぐ
spodobać się\tきにいる
słonecznie\tはれ
zrobić się słoneczenie\tはれる
niebezpieczny\tあぶない　abunai
miejsca (siedzenia itp)\tせき
inne miejsce\tちがう ところ
przewodnik\tガイド
robić pranie\tせんたくする
naczynia, talerze\tおさら
pamiątki\tおみやげ
to wszystko - na zakonczenie pytań rozmowy\tいじょう です
chory\tびょうきな
spotkanie\tかいぎ
krajobraz\tけしき
gorączka\tねつ netsu
od teraz\tこれから
miejsce\tところ
zadanie domowe\tしゅくだい　ー　する
jednakże\tしかし
ale\tでも
wtedy\tそれから
na przykład\tたとえば
w związku z tym\tそのため
wojna\tせんそう
mało\tsukunai すくない
król\tousama おうさま
owoc\tくだもの kudamono
mandarynka\tみかん
brzuch żołądek\tおなか
głowa\tあたま
adres\tじゅうしょ
nadal\tまだ
broń\tぶき
to wszystko\tいじょう　です
obcokrajowiec\tがいこくじん
zagranica, obcy kraj, państwo zagraniczne.\tがいこく
gdzieś\tどこ　 か
coś\tなに　か
ktoś\tだれ　か　・と
kiedyś\tいつ  か
nigdzie\tどこ　 も
nic\tなに　も
nikt\tだれ　も
odpowiedź\tこたえ
córka\tむすめ
syn\tむすこ
zmartwienie\tしんぱい
klient\tおきゃくさん
kalkulator\tdentaku でんたく
twarz\tかお
włosy\tかみ
oko / oczy\tめ
uszy\tみみ
nos\tはな
usta\tくち
zęby\tは
szyja\tくび
ręka\tうで
dłoń\tて
palec\tゆび
klatka piersiowa\tむね
plecy\tせなか
noga / stopa\tあし
powoli\tyukkuri  ゆっくり
egzamin\tしけん
jeszcze jedno (jeszcze 1 sztuka np)\tもう mou
brakowac\ttariru たりる
pudełko\thako はこ
bateria\tでんち  denchi
obecne (obecne の coś)\tげんざい  gennzai
''',
  ),
  DefaultFlashcardDeck(
    id: 'deck_przymiotniki',
    name: 'przymiotniki',
    source: '''
przymiotniki
#separator:tab
#html:false
przystojny\tハンサム な  hansamu na
Piękny, czysty\tきれい   な  kirei na
Tłoczno, dużo ludzi, zatłoczony, gwarny\tにぎやか   な nigiyaka na
cichy, spokojny\tしずか   な shizuka na
Popularny\tゆうめい    な     ei  yuumei na
Miły     bo coś zrobił\tしんせつ   な   shinsetsu na
Zdrowy, żywiołowy, radosny\tげんき   な   genki na
Wolny (czas) -> free time, nie zajęty\tひま    な  hima na
Przydatny, wygodny\tべんり   な   benri na
Cudowny, wspaniały, super\tすてき   な   suteki na
Duży, wielki   rozmiar\tおおきい  ookii
Mały\tちいさい  chiisai
Nowy\tあたらしい  atarashii
Stary\tふるい  furui
Dobry\tいい - teraz (よい - kiedys)  ii    you
Zły\tわるい  warui
Gorący (pogoda) - Gorący (rzecz, jedzonko)\t悪い -  暑い         あつい   atsui
zimny, nieprzyjemnie zimno (pogoda)\tさむい  samui
Zimny (rzecz, jedzonko)\tつめたい   tsumetai
Trudny - intelektualnie, logicznie\tむずかしい  muzukashii
Miły, delikatny, uprzejmy z natury\tやさしい  yasashii
Łatwy, nieskompikowany - do zrobienia\t易しい    やさしい   yasashii
Tani\tやすい   yasui
Drogi, wysoki\tたかい  takai
Niski\tひくい  hikui
Ciekawy, zabawny\tおもしろい  omoshiroi
Pyszny, smaczny\tおいしい  oishii
Zapracowany, zajęty\tいそがしい   isogashii
dobrze sie bawiłem, była dobra zabawa\tたのしい  tanoshii
Biały\t白い   しろい   shiroi
Czarny\t黒い    くろい   kuroi
Czerwony\t赤い     あかい   akai
Niebieski\t青い    あおい  aoi
szczęśliwy\tshiawase しあわせ　　幸せ
dobrze/umiejętnie - dobrze spałem, dobrze gram na pianinie\tyoku よく
smutny\tかなしい
wesoły\tうれしい
chłodny, rześki, przyjemnie chłodno, pogoda\tすずしい
łatwy, prosty - w budowie, sposobie wykonania\tkantan  かんたん
wiele,dużo - ilość\tooi  おおい
ciepły (pogoda,przedmiot)\tatatakai  あたたかい
nudny\tつまらない
krótki\tみじかい
długi\tながい
nie wolno\tだめ です
ważny (istotny - trzeba o to dbać) rzeczach, osobach, zdrowiu, zasadach, sytuacjach.\tだいじ  な
głośny\tうるさい
waleczny\tゆうかんな
bogaty\tおかねもち
biedny\tびんぼうな
lekki\tかるい　karui
niedobre, niesmaczne.\tまずい (mazui)
przyjemny\t気持（きも）ちがいい
ważny  - emocjonalny wydźwięk - ważny, cenny, drogocenny, bliski sercu\tたいせつな
różne\tいろいろ iro iro
''',
  ),
  DefaultFlashcardDeck(
    id: 'deck_czasowniki',
    name: 'czasowniki',
    source: '''
czasowniki
#separator:tab
#html:false
pić\tnomu   nomimasu
bawić się\tasobu  asobimasu
Iść\tiku  ikimasu
budzić się\tokiru  okimasu
Pisać\tkaku   kakimasu
Czytać\tyomu   yomimasu
Przyjść\tkuru   kimasu    -  Wyjątek
Robić\tsuru  shimasu  - wyjątek
brać prysznic\tabiru abimasu
otwierać\takeru akemasu
myć\tarau araimasu  洗う
iść pieszo\tAruku arukimasu
spotykać\tAu aimasu
uczyć się\tBenkyō suru   Benkyō simasu
przychodzić\tkuru kimasu
wracać do domu\tkaeru → kaerimasu   -       Godan co wygląda jak Ichidan
wchodzić\thairu → hairimasu           Godan co wygląda jak Ichidan
biegać\thashiru → hashirimasu       Godan co wygląda jak Ichidan
kupować\tKau - kaimasu
pływać\tOyogu  Oyogimasu
jeść\tTaberu  Tabemasu
płacić\tHarau  Haraimasu
być mieć (nieożywione)\tAru  arimasu
być mieć (ożywione)\tIru   Imasu
podróżować\tRyokō suru  Ryokō shimasu
przygotowywać robić gotować\tTsukuru   tsukurimasu つくる
Używać\ttsukau tsukaimasu
zmieniać\tkaeru  kaemasu
odpoczywać\tyasumu yasumimasu
kończyć\towaru  owarimasu おわる
pracować\thataraku hatarakimasu
rozmawiać\thanasu
wejść\thairu
uczyć się np na uczelni\tmanabu
śmiać się\twarau わらう
złościć się\tokoru
śpiewać\tutau
tańczyć\todoru
użyć\ttsukau つかう
grać, bawić się\tasobu
słuchać np radia muzyki\tkikimasu
mówić, rozmawiać, opowiadać\thanasu    hanashimasu
rozwiazywac (np zadania)\ttoku  tokimasu
czekac\tmatsu matteimasu  matteimashita
kupić\tkau kaimashita
miec problem\tkomarimashita
powiedzieć\tiimasu
polecać\tすすめる　susumeru
zmazac\t消す　けす
wiedziec nie wiedziec\twakarimasu  wakarimasen
wysyłać\tokuru おくる
dać\tあげます
pożyczyć komuś\tかします
uczyć/dać wiedzę\tおしえます
dzwonić\tかける
otrzymywać od kogoś\tもらう　　　もらいます
pożyczać od kogoś\tかりる　　　かります 　　借ります
uczyć się od kogoś\tならう　　ならいます
oddawać\tかえす
chcieć\tほしい
puszczać (np fajerwerki hanabi)\tageru  あげる
zamówić (np jedzenie)\tchuumon ちゅうもん suru
sprzątać\tsouji suru    そうじ　する
planować\tkeikaku   けいかく　　　計画する
odbicie w lustrze , wodzie itp\tutsusu   うつす　写す
zapomieć\twasureru  わすれる
być spragnionym, wysychać\tかわく (渇く)　かわきました
starać się\tがんばる
przenosić\tはこぶ　　運ぶ　　はこびます
wkładać / wlewać / włożyć\tいれる   入れる    入れます   入れました
sprawdzać (np bagaże przed podróżą)\tかくにん する
wymiana pieniędzy\tりょうがえ する
dostać od kogoś\tもらいます
pada deszcz, śnieg itp\tfuru ふる　あめが　ふる　　ゆきが　ふる
przeprowadzić się\tひっこす
ćwiczyć konkretna umiejetnosc\tれんしゅ　する
spacerować\tさんぽ　する
rosnąć\tはえる
radzić sobie w czymś\tとくい　です
nie radzic sobie z czymś\tにがて　です
zatrzymać się\tとまる
zatrzymać coś - samochod / zegrar\tとめる
naciskać,pchać (np klawisze)\tおす
zgubić, stracić (jakis przedmiot)\tなくす
zmartwić się\tしんぱい する
uprawiać aktywność fizyczną / ćwiczyć fizycznie\tうんどう する
zmęczyć się\tつかれる
ściągać / zdejmować ubranie\tぬぐ
ciąć\tきる
wołać\tyobu よぶ
śpieszyć się\tいそぐ
trzymać\tもつ
zaczynać\thajimeru はじめる
kontynuować\ttsuzukeru つづける
pamiętać\toboeru おぼえる
myśleć\tkangaeru かんがえる
wybierać\terabu えらぶ
padać - deszcz śnieg\tfurimasu ふる
mieszkać np ( w japoni)\tsumu　すみます
trzymać, mieć przy sobie\tもつ
zakładać, nosić, mieć ubrane - górna część (sweter, kurtka, koszulka)\tkiru きる
zakładać, nosić, mieć ubrane - górna część (nakrycia głowy)\tkaburu かぶる
zakładać, nosić, mieć ubrane - dolna część (spodnie, buty, skarpetki)\thaku はく
zakładać, nosić, mieć ubrane - twarz itp (maska, okulary, słuchawki)\tkakeru かける
chudnąć\tyaseru やせる
grubnąć\tfutoru ふとる
działać / poruszać się\tugoku うごく
rządzić\tosameru おさめる
stracić (abstrakcyjne - przyjaźń miłość itp)\tushinau うしなう
bronić\tmamoru まもる まもります　まもりました
położyć\toku おく
grać na instrumencie strunowym\thiku ひく
fundować coś komuś, płacić za kogoś\tokoru おごる
zepsuć / być zepsute\tkowareta こわれる  /  こわれています
wysiadać / schodzić / zsiadać.\toriru (oriru)
wychodzić / wyjeżdżać / pojawiać się\tderu（出る）deru
wsiadać / jechać (pojazdem)\tnoru noru
pokazywać\tmiseru みせる　みせます (misemasu)
''',
  ),
];
