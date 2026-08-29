ifeq ($(GNUSTEP_MAKEFILES),)
include Makefile
else
include $(GNUSTEP_MAKEFILES)/common.make

APP_NAME = Molecule

Molecule_OBJC_FILES = src/main.m
Molecule_RESOURCE_FILES = src/Molecule.icns
Molecule_MAIN_MODEL_FILE =
Molecule_GUI_LIBS += -lm

Molecule_APPLICATION_ICON = Molecule.icns

include $(GNUSTEP_MAKEFILES)/application.make
endif
