VASM=vasm6502_oldstyle
VLINK=vlink
ASFLAGS=-quiet -wdc02 -opt-branch -Fvobj -I../../firmware/firstboot
LDFLAGS=-e_start -bihex

LOADADDR := 0x4000

APP ?= hello_world
TARGET_DIR ?= software/$(APP)/
TARGET := $(TARGET_DIR)$(APP)
SOURCES := $(wildcard $(TARGET_DIR)*.asm)
OBJECTS := $(TARGET).o $(filter-out $(TARGET).o,$(addsuffix .o,$(basename $(SOURCES))))

all: $(TARGET).hex

clean:
	@$(RM) $(TARGET_DIR)*.o $(TARGET_DIR)*.lst $(TARGET_DIR)*.bin $(TARGET_DIR)*.hex $(TARGET_DIR)*.sym $(TARGET_DIR)*.dis

$(OBJECTS): $(SOURCES) $(MAKEFILE_LIST)

$(TARGET).hex: $(OBJECTS)
	@$(VLINK) $(LDFLAGS) -Ttext $(LOADADDR) -M$(TARGET).sym -o $@ $(OBJECTS)
	@$(VLINK) -brawbin1 -Ttext $(LOADADDR) -o $(TARGET).bin $(OBJECTS)
	@da65 --comments 4 --cpu 65c02 --start-addr $(LOADADDR) $(TARGET).bin >$(TARGET).dis

$(TARGET_DIR)%.o : $(TARGET_DIR)%.asm
	@$(VASM) $(ASFLAGS) -L $(basename $<).lst -o $@ $<

send: $(TARGET).hex
	@echo Sending $(APP)
	@tmux send-keys -t :1.2 "L" C-m
	@cat $(TARGET).hex > /dev/ttyUSB0
	@echo Running $(APP)
	@tmux send-keys -t :1.2 "R" C-m

run: send

info:
	@echo -e "MAKEFILE_LIST:\t$(MAKEFILE_LIST)"
	@echo -e "APP:    \t$(APP)"
	@echo -e "TARGET_DIR:\t$(TARGET_DIR)"
	@echo -e "TARGET: \t$(TARGET)"
	@echo -e "OBJECTS:\t$(OBJECTS)"
	@echo -e "SOURCES:\t$(SOURCES)"

.PHONY: all clean info send run
