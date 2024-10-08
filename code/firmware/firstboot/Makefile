VASM=vasm6502_oldstyle
VLINK=vlink
ASFLAGS=-quiet -wdc02 -opt-branch -Fvobj
LDFLAGS=-brawbin1
DA65=da65

BAUD := 115200

all: boot8k.bin boot32k.bin

%.o : %.asm
	$(VASM) $(ASFLAGS) -L $<.lst -o $@ $<

boot8k.bin: bank0.o
	$(VLINK) $(LDFLAGS) -T link8.ld -o $@ -M$@.sym $^
	-$(DA65) --comments 4 --cpu 65c02 --start-addr 0xE000 $@ >$(basename $@).dis

boot32k.bin: bank0.o bank1.o bank2.o bank3.o
	$(VLINK) $(LDFLAGS) -T link32.ld -o $@ -M$@.sym $^

burn8: boot8k.bin
	minipro -p AT28C64B -uP -s -w $<

burn32: boot32k.bin
	minipro -p AT28C256 -uP -s -w $<

clean:
	$(RM) -f *.bin *.o *.lst *.sym *.dis

monitor: ## Monitor serial output
	minicom -c on -b $(BAUD) -D /dev/ttyUSB0 rosco

help: ## Show help message
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m\033[0m\n"} /^[$$()% 0-9a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) } ' $(MAKEFILE_LIST)

.PHONY: all burn clean monitor help
