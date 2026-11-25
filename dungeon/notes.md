# NEW GRAPHIC
## DLACZEGO

- skoro juz robię grę, ma byc moja. moj klimat
- 

## konkrety
- chamska, prosta grafika. wiecej ruch sprites niz animacji klatkowej
- moze cos na luzie bardziej jajcarskiego..
- zostawiamy theme, bo wszystko pod niego zastosowane...
- albo cos pojebanego albo cos jajcarskiego.

- wiec cos pojebano jajcarskiego
- moze dodac krew? jakis klimat mroczniejszy...
- pobawic sie roznymi proof of concept

## KONCEPT ANIMACJI

- brak klatek, tylko podskakiwanie i wybuchy
- koncentracja na dynamicznym gameplay

## pomysly

- glowa czarodzieja swini, klatka otwierania gęby, kiedy strzela
- po prostu czarodziej swinia 8x8 i cos kombinujemy

# biezace

DALEJ
- zapisac porzadnie ten koncept o polaczeniu game development + pisanie (gra, oryginalnosc, fabula, postacie...)
- koniecznie by napisac pierwsza taka gre co mam plan krotka z wieloma wyborami i klimatyczna

- zalozyc notatki na temat procesu game dev... plany etc
- wiec Joplin... czy lokalne notes?
  - chyba Joplin... na razie sie sprawdza w pelni

# ogólne
## level design, game design
- w sumie skoro to robię, to przecież bardzo ważna część... 
- więc szkolić się również w tym zakresie

---
# fireball wizard death
# Death: zostaje sam kapelusz 

Wizard się rozsypuje. Zostaje kapelusz
jednoczesnie opracowac wspolna animacje death dla wszystkich (rozsypujące się pixele w kolorze entity)
moze niech rozsypują się w kierunku siły. ale - jest to rozsypanie jakby po podłodze. czyli pixele kładą się i po kilku sekudnach znikają. też zależnie od siły zniszczenia


# FIRST LEVELS

->> **MIEC OTWARTY IMG LEVEL DEMO** <<-

### design

będą długie korytarze
najpierw trzeba zebrac i dostac info 'wcisnij X aby teleport'
będzie też info, "cos zostalo... (BLUE BILL ICON)"

deisgn level... dobrze byloby uniknac po prostu spirali dlugich korytarzy
moze zaczac sie niewinnie
ALE. pojawi sie fiolka. fiolka daje 1 punkt mocy
moze bedzie wiecej
w kazdym razie musi byc niezbedne przemieszczac sie, aby zdazyc

- teleport
- bez niego nie da sie skonczyc
- zbierac pozostawione rowniez...

## CONCEPT

- każdy level uczy czegoś innego. najlepiej, aby uczył 1 rzeczy. i tą rzecz TRZEBA wykonać

- ok, nie ma co przesadzać z nauką... 3 levels np u juz mamy full wszystko
- pomysly
  - 1: juz teraz zebrac wszystkie monety w odpowiedniej kolejnosci. uczy nawigacji, tego ze trzeba zebrac monety
    - urozmaićmy. czyli np chodząc pojawiają się nowe monety
    - musi byc odpowiednia kolejnosc...
  - 2: to teleport focus. zbieramy fiolkę, i żeby ukonczyc, trzeba poskakac. mozna urozmaicić.
    - dodatkowo trzeba zebrac pozostawioną manę, inaczej nie zdążymy

## second level 0.1
- pokazanie ze nie zebranie coin powoduje przegraną. jest level z odnogami, tam są monety.
- jesli gracz sie nie obija, to zbiera wszystko z palcem w nosie
- ale wystarczy ze tylko troche sie spozni - game over
- wiec to ma nauczyc ruszac sie i zbierac monety i pokazac konsekwencję

## second level

- grunt. mozna przeskoczyc albo rozwalic (mamy 1 manę)
  - nie. 1 level gdzie musimy przeskoczyc. 2 level gdzie musimy rozwalic (przeskok np pozbawi nas many ktorej nie zbierzemy, a fireball pozwoli)
- grunt ma stac i czekac, ale nadal ma logikę, by ruszyć w naszym kierunku. stoi w korytarzu. simple 
- zawsze zaczynamy z 0 mana - trzeba napic sie z fiolki (wiec bedzie jednak fiolka... dodaj ją jak jest. albo zmodyfikuj do płaskiej
  - jedna fiolka = 1 mana
  - super fiolka = 3 mana

# -> MAIN DESIGN
- single screen
- enemies, traps, triggers
- collect all coins, or coins appear in random places and you have to collect given number
- every level is different layout, intense etc - goal is the same
- so action puzzle 

## coins

- trzeba zebrac wszystkie.
- pojawiaja sie warunkowo (trigger)
- niewiadomo ile jest do zebrania. czasem nawet nie ma kolejnosci.
- nawet ENEMIES MOGĄ JE GUBIĆ! tylko niektórzy mają. ale chyba byłoby dobrze widać, którzy mają... a moze czasem widać, czasem nie.
- kiedy zbierzemy wszystkie jest win. ale. co z win? raczej po prostu instant koniec. bedzie tez ciekawa niespodzianka 'czy to ostatnia moneta'

# -> IDEAS
## rember. simplicty!
our goal is to finish
so. one screen. and it will be
a puzzle to solve by actions

if we die - level restart

## about level
one screen per level
monsters are spawning constantly
when objective done, stair show
at random tile (but far away)

also bonuses are showing up
at random?

coins to collect also could show
randomly. so we have to collect

let's start with that

## enemies
- taki ktorego nie da sie zniszczyc, jedynie zatrzymac
## killing enemies
### tough
- są enemies w których trzeba walnać wiele razy
- są również niezniszczalni
- są enemies SUPER TWARDZI w których trzeba walnąć całą serię
## doors!
- doors can be opened (or destroyed?). it will open also paths for enemies.
## klucz

- trzeba zebrac, aby otworzyc drzwi. moze po prostu zbieram i drzwi sie otwieraja i tyle
## pomysł... kapelusz jako item...
- co moglby oznaczac zebrany kapelusz

# -> EXTRAS
## Niech level planszaa animację zapętloną związaną z danym level 

Rączej bardziej jako ozdoba niż instrukcja.
Proste, nawet powtarzające się.. ale jakiś dodatek

Np level 1 wiz przechodzi przez środek, zbiera monetę i znika
