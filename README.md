Studenti: Macovei Eduard, Cirstea Mihnea, Militaru Teodor
# Generator de Numere Aleatoare Adevărate (TRNG) – Implementare HDL

## Prezentare generală
Acest proiect implementează un **Generator de Numere Aleatoare Adevărate (TRNG)** în HDL, folosind o arhitectură clasică:
**Sursă de entropie → Teste de sănătate → Condiționare → Buffer de ieșire**.

Implementarea este realizată pentru **simulare și validare arhitecturală**, nu pentru extragerea entropiei fizice reale, dar structura respectă recomandările generale din **NIST SP 800-90B**.

## Arhitectură
TRNG-ul este compus din următoarele blocuri:

### 1. Sursă de entropie
- Implementată folosind **două LFSR-uri de 16 biți**, cu polinoame de feedback diferite.
- Ieșirile celor două LFSR-uri sunt combinate prin **XOR**, pentru a reduce corelațiile deterministe.
- Această abordare modelează o sursă de entropie potrivită pentru simulare.

### 2. Teste de sănătate (Health Tests)
- **Repetition Count Test (RCT)** – detectează secvențe prea lungi de biți identici.
- **Adaptive Proportion Test (APT)** – verifică distribuția biților 0 și 1 într-o fereastră de timp.
- Dacă un test eșuează, este activat semnalul `error`.

### 3. Componenta de condiționare
- Este utilizat un **conditioner de tip XOR pe fereastră**.
- Se acumulează 8 biți de intrare, care sunt combinați prin XOR pentru a produce un bit condiționat.
- Această metodă reduce bias-ul și corelațiile temporale observate în simulările sincrone.

### 4. Buffer de ieșire
- Biții condiționați sunt grupați în **bytes (8 biți)**.
- Semnalul `byte_valid` indică momentul în care un byte complet este disponibil.

### 5. Testbench și ieșire
- Testbench-ul salvează bytes-ii generați într-un fișier binar (`random.bin`).
- Datele sunt analizate folosind teste statistice simple (frecvență).

## Structura proiectului
src/
├── entropy_source.v # Sursă de entropie (2 LFSR + XOR)
├── rct.v # Repetition Count Test
├── apt.v # Adaptive Proportion Test
├── conditioner.v # Condiționare XOR pe fereastră
├── byte_buffer.v # Buffer de ieșire pe 8 biți
└── trng_top.v # Modul top-level TRNG
tb/
└── trng_tb.v # Testbench + scriere fișier

## Rulare
iverilog -g2012 -o sim tb/trng_tb.v src/*.v
vvp sim
gtkwave wave.vcd

Vizualizare date generate:
hexdump -C random.bin | head

Test simplu de frecvență:
xxd -p random.bin | tr -d '\n' | fold -w2 | sort | uniq -c | sort -nr | head

## Rezultate

Datele generate nu prezintă valori dominante.
Distribuția este aproximativ uniformă pentru volumul de date testat.
Nu au fost detectate erori de către testele de sănătate.

## Limitări

Sursa de entropie este modelată, nu fizică.
Pentru implementare reală pe FPGA, LFSR-urile ar fi înlocuite cu surse bazate pe jitter sau metastabilitate.

## Concluzie

Proiectul demonstrează o implementare completă și coerentă a unui TRNG în HDL, fiind potrivit pentru studiu arhitectural, simulare și evaluarea metodelor de condiționare a entropiei.