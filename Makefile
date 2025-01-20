# Diretório base onde os arquivos .mo serão armazenados
LOCALEDIR = lockkeys@vaina.lt/locale
SCHEMASDIR = lockkeys@vaina.lt/schemas

# Encontrar todos os arquivos .po no diretório atual
POFILES = $(wildcard *.po)

# Regra padrão: compilar todos os arquivos .po para .mo e compilar esquemas
all: $(POFILES:.po=.mo) compile-schemas

# Regra para compilar um arquivo .po em .mo
%.mo: %.po
	@echo "Compilando $< para $@"
	# Extrair o código do idioma (assumindo que o nome do arquivo .po é como 'cs.po', 'de.po', etc.)
	@lang=$(basename $<); \
	mkdir -p $(LOCALEDIR)/$$lang/LC_MESSAGES; \
	msgfmt $< -o $(LOCALEDIR)/$$lang/LC_MESSAGES/lockkeys.mo

# Regra para compilar esquemas
compile-schemas:
	@echo "Compilando esquemas..."
	glib-compile-schemas $(SCHEMASDIR)

# Limpeza: remove arquivos .mo gerados
clean:
	rm -f $(LOCALEDIR)/*/LC_MESSAGES/*.mo
	rm -f $(SCHEMASDIR)/gschemas.compiled

# Exibir um resumo de como usar o Makefile
help:
	@echo "Uso do Makefile:"
	@echo "  make          - Compila todos os arquivos .po para .mo e compila esquemas"
	@echo "  make clean    - Remove os arquivos .mo e esquemas compilados"
	@echo "  make help     - Exibe esta mensagem de ajuda"

