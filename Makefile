JAVAC = javac
JAVA  = java

SOURCES := $(wildcard *.java)

all:
	$(JAVAC) -d . $(SOURCES)

run: all
	$(JAVA) Main

clean:
	find . -name "*.class" -delete

rebuild: clean all

.PHONY: all run clean rebuild
