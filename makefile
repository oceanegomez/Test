#Définition des constantes
LIB_DIR = ../mesLibC

#Exercice 14
SRC = src
BUILD = build

#Exercice 8 : on crée une règle de type alias (voir cours)
defaut : $(BUILD)/brouillon

#Exercice 10 : 
help : 
	@echo '=== Cible disponible ==='
	@echo '  === -brouillon : génère le programme final (défaut)' 
	@echo '  === lib : compile la librairie util_string'
	@echo '  === clean : supprime tous les fichiers .o'
	@echo "  === help : affichage de l'aide"
	@echo '  === init : Création des dossiers src et build ==='

#alias pour simplifier l'accès à la cible
lib : $(LIB_DIR)/util_string.o

#Exercice 3 : compilation de la librairie util string
$(LIB_DIR)/util_string.o : $(LIB_DIR)/util_string.c 
	@echo '=== Compilation de .o de util_string ==='
	gcc -c -Wall $(LIB_DIR)/util_string.c -o $(LIB_DIR)/util_string.o

# Exercice 5 : compilation intermédiaire du brouillon
$(BUILD)/brouillon.o : $(SRC)/brouillon.c 
	@echo '=== Compilation de .o de brouillon ==='
	gcc -I $(LIB_DIR) -c -Wall $(SRC)/brouillon.c -o $(BUILD)/brouillon.o

#Exercice 7 : la règle apr défaut est la première du fichier makefile

#Exercice 6 : génération de l'exécutable brouillon
$(BUILD)/brouillon : $(BUILD)/brouillon.o $(LIB_DIR)/util_string.o 
	@echo '=== compilation finale brouillon ==='
	gcc -Wall $(BUILD)/brouillon.o $(LIB_DIR)/util_string.o -o $(BUILD)/brouillon

#Exercice 9 : nettoyage de projet
clean : 
	@echo '=== Suppression de tous les .o ==='
	rm -rf $(BUILD)/*.o $(LIB_DIR)/*.o $(BUILD)/brouillon

# Règle demandée à l'exercice 14
init :
	@echo '=== Création des dossiers src et build ==='
	mkdir -p $(SRC) $(BUILD)

#Exercice 15 
run : $(BUILD)/brouillon
	@$(BUILD)/brouillon

