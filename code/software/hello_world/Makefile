VASM=vasm6502_oldstyle
VLINK=vlink
ASFLAGS=-quiet -wdc02 -opt-branch -Fvobj -I../../firmware/firstboot
LDFLAGS=-e_start -bihex

LOADADDR := 0x4000

TARGET := $(shell basename $(CURDIR))
SOURCES := $(wildcard *.asm)
OBJECTS := $(TARGET).o $(filter-out $(TARGET).o,$(addsuffix .o,$(basename $(SOURCES))))

all: $(TARGET).hex

clean:
	@$(RM) *.o *.lst *.bin *.hex *.sym *.dis

$(OBJECTS): $(SOURCES) $(MAKEFILE_LIST)

$(TARGET).hex: $(OBJECTS)
	@echo Linking
	@$(VLINK) $(LDFLAGS) -Ttext $(LOADADDR) -M$(TARGET).sym -o $@ $(OBJECTS)
	@$(VLINK) -brawbin1 -Ttext $(LOADADDR) -o $(TARGET).bin $(OBJECTS)
	@da65 --comments 4 --cpu 65c02 --start-addr $(LOADADDR) $(TARGET).bin >$(TARGET).dis

%.o : %.asm
	@echo Assembling
	@$(VASM) $(ASFLAGS) -L $(basename $<).lst -o $@ $<

send: $(TARGET).hex
	@tmux send-keys -t :1.1 "L" C-m
	@echo Sending File
	@cat $(TARGET).hex > /dev/ttyUSB0
	@echo Running
	@tmux send-keys -t :1.1 "R" C-m

run: send

info:
	@echo -e "MAKEFILE_LIST:\t$(MAKEFILE_LIST)"
	@echo -e "TARGET: \t$(TARGET)"
	@echo -e "OBJECTS:\t$(OBJECTS)"
	@echo -e "SOURCES:\t$(SOURCES)"

.PHONY: all clean info send run
