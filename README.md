# Filmu management

## Komandas dalībnieki
- Raivo
- Anastasija
- Renārs

## Projekta apraksts

Projekts kalpo kā lokālās datubāzes managements, kurā ir iespējams apskatīt datubāzes elementus, kā arī pievienot datubāzes elementus un rediģēt datubāzes elementus

## Instrukcija projekta darbināšanai

Atkarībā no operētājsistēmas iegūt strādājošu Elixir un Erlang un pievienot sistēmas $PATH mainīgajam

[`Erlang`](https://www.erlang.org/downloads)
[`Elixir`](https://elixir-lang.org/install.html)

```bash
git clone https://github.com/AnastasijaLe/phoenix_project.git
cd phoenix_project
mix deps.get
mix ecto.migrate
mix run priv/repo/seeds.exs
mix phx.server
```

#### Testa palaišana
```bash
mix test test/myapp_web/controllers/mediatext.exs
```
## Izmantotās bibliotēkas

- Bibliotēkas kuras ir vajadzīgas priekš phoenix framework darbināšanai
- Arpusējas bibliotēkas nav izmantotas

## Ekrānšāviņš
![title](images/Screenshot_20251220_184557.png)


## Arhitektūras diagramma

![Title](images/Screenshot_20251220_180509.png)
![Title](images/Screenshot_20251220_180524.png)
![Title](images/Screenshot_20251220_180532.png)
![Title](images/Screenshot_20251220_180541.png)
![Title](images/Screenshot_20251220_180548.png)

## Salīdzinājuma tabula

| Funkcijas | Django | Phoenix |
|-----|-----|------|
| Web framework | ✓ |✓|
| Database interface | ✓ |✓|
| More understandable structure | ✓ |✗|
| MVC | ✓ | ✓ |
| Programming language | Python | Elixir |
| Heex(Html + embedded elixir) | ✗ | ✓ |
| Live view | ✗ | ✓ |
* Django live view https://django-liveview.andros.dev/ 
    - Nav zināms vai ir saistīts ar oriģinālo django projektu
