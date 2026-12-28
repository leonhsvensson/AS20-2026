# 2-mini-hash

`safe-hash.py` genererar slumpmässiga 10-siffriga lösenord och skriver ut deras MD5-hashes. `crack-hash.sh` använder hashcat med en mask-attack för att knäcka hashes tillbaka till lösenord. Syftet är att i utbildningssyfte visa hur snabbt svaga MD5-hashar av korta numeriska lösenord kan återfås – inte för riktig lösenordslagring.

## Password Policy

Password length is 10 digits [0-9]

##### Kära Leon, dina lösenord suger
![pwned](pwned.png)

## Instruktioner

Kör kommandona från den här mappen (`2-mini-hash`). Både `python3` och `hashcat` behöver vara installerade.

### 1. Generera nya hashes (valfritt)

```bash
python3 safe-hash.py > mina_hashar.txt
```

Scriptet skapar 10 slumpmässiga 10-siffriga lösenord och skriver ut deras MD5-hashes, en per rad. Vill du bara se dem i terminalen:

```bash
python3 safe-hash.py
```

### 2. Knäck hashes

```bash
./crack-hash.sh my_passwords.hash '?d?d?d?d?d?d?d?d?d?d'
```

Scriptet tar två argument: `[HASH_FILE] [MASK]`, där `?d` betyder en siffra.

- `my_passwords.hash` är filen med de hashes som redan finns i mappen.
- Masken måste ha **10 siffror** eftersom lösenorden är 10 siffriga. Scriptets standardvärden (`mina_hashar.txt` och `?d?d?d?d?d`) passar inte den här uppgiften, så ange båda argumenten.

Om du genererade `mina_hashar.txt` i steg 1:

```bash
./crack-hash.sh mina_hashar.txt '?d?d?d?d?d?d?d?d?d?d'
```

De knäckta lösenorden visas under `Knäckta lösenord (--show)` längst ner i utdata och sparas även i hashcats potfile (`~/.local/share/hashcat/hashcat.potfile`).

**Obs:** 10 siffror motsvarar 10 miljarder kombinationer, så körningen på CPU kan ta en bra stund.
