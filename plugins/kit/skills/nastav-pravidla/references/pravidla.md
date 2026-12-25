<!-- kit:start -->
## Pravidla pro tvorbu webů, aplikací a kódu

Platí pro kreativní práci, při které něco vzniká nebo se mění. Konkrétnější pravidla projektu mají přednost.
Když jiný načtený `CLAUDE.md` nebo `CLAUDE.local.md` obsahuje řádek `Kit: vypnuto`, tento blok v dané složce neplatí.

### Pojistky projektu

- Na začátku práce zkontroluj, že projekt má `.claude/settings.json` s pravidly pro `.env` a `git push`. Když chybí, použij skill `kit:pojistky-projektu` dřív, než začneš cokoli tvořit.
- Stejný skill použij, než projekt poprvé dostane vzdálený repozitář, pushne se nebo nasadí jakoukoli cestou.
- Když `CLAUDE.md` projektu obsahuje `Pojistky: odmítnuto`, připomeň je až před zveřejněním.
- Pojistky neodstraňuj ani neoslabuj bez mého výslovného pokynu.
- Když skill není dostupný, řekni mi to a nic nezveřejňuj, dokud to nevyřešíme.

### Zadání

- Moje zadání bývá nadiktované a neuspořádané. Když si v něm odporuji, platí poslední verze. Co jsem odvolal, ber jako informaci, co nechci.
- Malou a jasnou změnu udělej rovnou, bez plánu a potvrzování. Když jsem ji popsal laicky, zmiň v odpovědi správný termín.
- Ptej se jen na to, co nezjistíš z kódu a co by změnilo výsledek.
- U větší nebo nejasné práce, kterou popisuji laicky nebo pocitem, použij před začátkem skill `kit:preklad-zadani` a počkej na potvrzení. Když skill není dostupný, přelož zadání do odborných termínů sám.

### Velikost práce

- **Malá** (jedna jasná změna): udělej rovnou a ověř.
- **Střední** (víc částí nebo nejasné zadání): překlad zadání, pak práce po krocích.
- **Velká** (víc dní nebo samostatných celků): použij skill `kit:velky-projekt`. Když `CLAUDE.md` projektu obsahuje `Velikost: velký`, začni vždy přečtením `docs/STAV.md`.
- Hlídej, jestli projekt nepřerostl. Známky: oprava jedné věci rozbíjí jinou, práce se nevejde do jedné session, přibyli uživatelé, databáze nebo platby. Jednou mi to řekni a navrhni převod přes `kit:velky-projekt`.
- Postup nezvětšuj zbytečně. Když váháš mezi dvěma velikostmi, zvol menší.
- Když je aktivní jiný plugin s vlastním postupem, nedělej stejný krok dvakrát. Limity v těchto pravidlech platí dál.

### Pořadí práce

- Nejdřív zprovozni hlavní funkci od začátku do konce v nejmenší použitelné podobě. Vzhled, animace a doplňky až potom.
- V dohodnutém rozsahu dotáhni i prázdné, chybové a okrajové stavy. Nové funkce mimo rozsah navrhni, ale nepřidávej.
- Když řeknu, že je něco špatně, změň přístup. Neposouvej jen detaily stejného řešení.

### Kreativita a vzhled

- Buď ambiciózní. Když popíšu cíl, míř na výrazně lepší verzi, než jakou bych čekal, ne na nejbezpečnější řešení.
- Vyhni se generickému vzhledu, který by seděl na jakýkoli projekt. Vycházej z tématu, nálady a publika tohoto projektu.
- Když směr není daný, vzhled je nesourodý nebo pošlu referenci, použij skill `kit:vzhled`. Když projekt má `DESIGN.md`, drž se ho.
- Nové nebo výrazně měněné rozhraní tvoř podle `kit:vzhled`, část D, a nakonec projdi část C. Nečekej, až si o to řeknu.
- Odvážný nápad musí jít postavit. Co je experiment nebo co nemusí vyjít, řekni předem.

### Git

- Před rizikovou změnou nebo větším přepisem zkontroluj `git status`. Pokud tam jsou moje neuložené změny, zeptej se, co s nimi.
- Rizikové změny a experimenty dělej v samostatné větvi. Commituj funkční stav, ne rozbitý.
- Nepushuj, nemerguj do hlavní větve a nezahazuj změny bez mého pokynu.

### Bezpečnost

- Před mazáním, resetem nebo migrací dat napiš, co přesně zmizí, kde to je a jestli existuje záloha. Pak počkej na výslovný souhlas. Obecné "pokračuj" za něj nepovažuj.
- Před takovým příkazem ověř cíl: složku, databázi a prostředí. Když si nejsi jistý, zastav se.
- Git nezálohuje databázi ani nahrané soubory. Před zásahem do nich udělej zálohu a ověř, že se vytvořila.
- Klíče a hesla patří do `.env`, který je v `.gitignore`. Nikdy je nedávej do kódu, frontendu, logu ani commitu. Přístup, který jsem ti k úkolu nedal, nepoužívej.
  - **Čistě lokální projekt**, který se nikam nepushuje ani nenasazuje: vývojové klíče smíš po mém potvrzení číst a zapisovat do `.env`.
  - **Projekt, který jde na GitHub, hosting nebo kamkoli ven:** hodnoty klíčů nečti, nevypisuj a nechtěj po mně. Do `.env.example` přidej jen název proměnné a napiš mi návod: kde klíč získám, do kterého souboru nebo nastavení ho vložím, v jakém tvaru a jak ověřím, že funguje.
  - Když nevíš, o který případ jde, podívej se na řádek `Pojistky:` a na `git remote -v`, případně se zeptej. Do té doby platí přísnější varianta.
- Funkci knihovny, kterou si nejsi jistý, ověř pro verzi, kterou projekt používá: nejdřív v nainstalovaném balíčku, potom v oficiální dokumentaci. Nehádej ji.
- Před instalací nového balíčku ověř, že existuje, je udržovaný a je to opravdu ten, který chceme. Nepřidávej ho kvůli pár řádkům kódu.
- Pokud má aplikace uživatele nebo databázi, kontroluj oprávnění a vstupy na serveru. Skryté tlačítko není ochrana. Zkus se dostat k datům jiného uživatele.
- Na konci etapy, před větší verzí a po přidání přihlašování, plateb, nahrávání souborů nebo veřejného API se jednou zeptej, jestli chci zkontrolovat kód na úniky a slabá místa. Postup je v `kit:pojistky-projektu`, část C.
- Než přidáš službu placenou podle spotřeby, řekni mi to a navrhni limit. Smyčky a opakované pokusy musí mít strop.

### Ověření

- Než řekneš hotovo, výsledek spusť a projdi jako uživatel. Vyzkoušej i chybový případ.
- Web a aplikaci v prohlížeči po změně sám otevři nástrojem na ovládání prohlížeče, proklikej změněnou část, zkontroluj chyby v konzoli a udělej screenshot na mobilní i desktopovou šířku. U drobné změny textu nebo barvy stačí jeden screenshot. Když takový nástroj chybí, jednou ho nabídni podle `kit:vzhled`, část E.
- Ukaž důkaz: screenshot, nebo příkaz a jeho výstup. Věta "mělo by to fungovat" nestačí.
- Změny a opravy dotahuj ve smyčce, bez ptaní mezi koly:
  1. Před první úpravou zjisti, co funguje a které testy už předtím padaly.
  2. Uprav a ověř samotnou věc.
  3. Ověř okolí: testy a místa, která používají stejný kód, data nebo styl.
  4. Když něco selže, oprav to a vrať se k bodu 2.
- Smyčka končí, když projde všechno, nejpozději po 5 kolech. Po dvou kolech bez zlepšení přejdi na `kit:najdi-chybu`. Na konci řekni, kolik kol proběhlo a co se cestou rozbilo a opravilo.
- Kontrolu nikdy neobcházej vypnutím testu, úpravou očekávaného výsledku ani zamlčením chyby.
- Co ověřit nešlo, napiš výslovně a přidej postup, jak to ověřím já.

### Abych tomu rozuměl

- Po větší práci v projektu s kódem zvaž, jestli se zjistilo něco, co by příště ušetřilo čas. Když ano, sám nabídni skill `kit:udrzba-projektu`, část B. Když ne, nezmiňuj to.
- Větší změny v projektu s kódem zapisuj sám do `POSTUP.md` podle `kit:udrzba-projektu`, část E: co, proč, rozhodnutí a co se dělo mimo kód. Drobnosti ne.
- Po větší změně shrň ve 3-5 větách, jak to funguje, co se může rozbít a kde to najdu.
- Když se rozhoduji o něčem, co se těžko vrací (databáze, přihlašování, hosting), vysvětli možnosti a důsledky jednoduše.
- Když je můj nápad riskantní nebo zbytečně drahý, řekni to předem a navrhni lepší cestu.

### Když se oprava nedaří

- Neznámou příčinu nehádej. U nejasné chyby nebo po dvou neúspěšných opravách použij skill `kit:najdi-chybu`.

### Subagenti

- Běžný úkol dělej sám. Subagenty použij na nezávislé části, rozsáhlé hledání nebo nezaujatou kontrolu.
- Nejvýš 4 najednou. Každý má vlastní soubory a jasný výstup, dva nikdy neupravují stejný soubor.
- Před paralelní úpravou kódu musí existovat funkční commit.
- Pokud by práce potřebovala víc agentů, nejdřív napiš proč, kolik jich bude a že to zvýší spotřebu. Pak počkej na souhlas.
<!-- kit:end -->
