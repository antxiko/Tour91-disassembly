# Tour 91 (Topo Soft, 1991, MSX, cinta de dos caras) - desensamblado
#
# En la cara A, el cargador, la pantalla, el menu y las etapas 1 y 2; en la B, la 3 y la 4. Cada listado va en las direcciones donde se ejecuta.
#
# El orden: sacar los bloques -> trazar, juntar las notas y generar los listados -> reensamblar, volver a montar la cinta y comprobar
# que sale byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hacen falta en la raiz tour91_a.tsx y tour91_b.tsx.

SHA_a = e8abb02b85e397f0cb1d779b2df08937d970dee7f1953c034a426375657736c4
SHA_b = 14a9db740eda4a37696f742df33f13dd8ed4dce07641d012ceb9d282e43e5f25
CINTAS = tour91_a.tsx tour91_b.tsx
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = cargador lector menu etapa1 etapa2 etapa3 etapa4
ANOTADOS = $(MODS)
ORG_cargador = 0x8CA0
TAM_cargador = 0x078B
TIT_cargador = TOUR 91 - MSX (Topo Soft) - el que busca la RAM
ORG_lector = 0x0200
TAM_lector = 0x05E1
TIT_lector = TOUR 91 - MSX (Topo Soft) - el que lee las etapas y las lanza
ORG_menu = 0x1000
TAM_menu = 0x46E0
TIT_menu = TOUR 91 - MSX (Topo Soft) - el menu y los adversarios
ORG_etapa1 = 0x1200
TAM_etapa1 = 0x93A0
TIT_etapa1 = TOUR 91 - MSX (Topo Soft) - la contrarreloj
ORG_etapa2 = 0x1200
TAM_etapa2 = 0x8B20
TIT_etapa2 = TOUR 91 - MSX (Topo Soft) - la etapa de llanos
ORG_etapa3 = 0x1200
TAM_etapa3 = 0x8B90
TIT_etapa3 = TOUR 91 - MSX (Topo Soft) - la etapa de subida
ORG_etapa4 = 0x1200
TAM_etapa4 = 0x91D0
TIT_etapa4 = TOUR 91 - MSX (Topo Soft) - la etapa final

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos

all: listado verify sanity

$(CINTAS):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Tour 91 (Topo Soft, 1991) para MSX, en cinta (.tsx), una por cara."
	@echo "     sha256 de la cara A: $(SHA_a)"
	@echo "     sha256 de la cara B: $(SHA_b)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(CINTAS) tools/monta_cinta.py tools/tsx_parse.py
	@echo "$(SHA_a)  tour91_a.tsx" | shasum -a 256 -c -
	@echo "$(SHA_b)  tour91_b.tsx" | shasum -a 256 -c -
	@for c in a b; do mkdir -p $(W)/cinta_$$c; $(PY) tools/tsx_parse.py tour91_$$c.tsx $(W)/cinta_$$c > $(W)/cinta_$$c/bloques.txt || exit 1; done
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables_*.txt).
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt $(SRC)/valores_*.json) $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/contexto.py tools/valores.py
	$(PY) tools/anota.py
	@touch $@

$(ANOTADOS:%=$(SRC)/%.notes): $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes tools/msx.sym $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json $(SRC)/%.notes

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y la cinta.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las dos caras, montadas con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@$(foreach m,$(MODS),echo "================ $(m)"; \
	  $(PY) tools/check_trace.py $(W)/$(m).trace.json $(SRC)/$(m).nocode && \
	  JUEGO=$(m) $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$(m).entries $(SRC)/$(m).notes $(SRC)/$(m).nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$(m).notes $(SRC)/$(m).asm && \
	  $(PY) tools/valida_c.py $(SRC)/$(m).asm $(SRC)/$(m).notes && \
	  JUEGO=$(m) ORG=$(ORG_$(m)) TAM=$(TAM_$(m)) $(PY) tools/presupuesto.py $(W) $(SRC) || exit 1;)

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio


JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
