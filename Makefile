TARGET		:= isaac_ps3
BUILD		:= build
SOURCES		:= src
INCLUDES	:= include

include $(PSL1GHT)/ppu_rules

CFILES		:= $(foreach dir,$(SOURCES),$(notdir $(wildcard $(dir)/*.c)))
OBJS		:= $(CFILES:.c=.o)

CFLAGS		:= -O2 -Wall $(MACHDEP) $(INCLUDE)
LDFLAGS		:= $(MACHDEP) -Wl,-Map,$(notdir $@).map
LIBS		:= -lrt -llv2

all: $(TARGET).self EBOOT.BIN

$(TARGET).elf: $(OBJS)
	$(CC) $(LDFLAGS) $(OBJS) $(LIBPATHS) $(LIBS) -o $@

$(TARGET).self: $(TARGET).elf
	$(STRIP) $< -o $(TARGET)_strip.elf
	sprxlinker $(TARGET)_strip.elf
	make_self_npdrm $(TARGET)_strip.elf $@ UP0001-ISAAC0001_00-0000000000000001

EBOOT.BIN: $(TARGET).self
	fself.py $< $@

%.o: $(SOURCES)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f *.o *.elf *.self EBOOT.BIN *.map
