# Övning 2 – MD5 Hash Cracker med Hashcat

Del av kursen Applied Script (AS20). Övningen handlar om att förstå varför
svaga lösenord är lätta att knäcka: vi genererar egna hashar och knäcker
sedan varandras i labben.

## Lösenordspolicy

Testlösenorden är **11 siffror (0-9)**. Det är medvetet svagt:

- Rena siffror ger en liten teckenrymd, så en mask-attack fungerar.
- 11 tecken är ändå för långt för färdiga rainbow-tabeller (CrackStation
  klarar ungefär 9 siffror), så man måste knäcka dem själv.

## Filer

| Fil | Vad den gör |
|-----|-------------|
| safe-hash.py | Genererar 10 slumpmässiga lösenord (secrets) och skriver ut deras MD5-hashar. |
| my_passwords.txt | Mina 10 hashar - delas med labbpartnern att knäcka. |
| crack-hash.sh | Knäcker en fil med MD5-hashar via hashcat mask-attack. |
| pwned.png | Skärmdump som bevis på knäckta hashar. |

## Så här kör du

Generera dina egna hashar:

    python3 safe-hash.py > my_passwords.txt

Knäck en hashfil (din egen eller en partners):

    chmod +x crack-hash.sh
    ./crack-hash.sh my_passwords.txt

## PWNED skärmpdump
Av: Patric Ribbenstrand
Datum: 2026-12-22

Jag knäckte dina 10 lösenord, försök skydda dom bättre i framtiden! 
![Pwned](pwned.png)
