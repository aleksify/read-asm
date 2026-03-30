IMAGE		:= asm-runner
PLATFORM	:= linux/amd64
FILE		:= loop.c

.PHONY: build run clean

build:
	docker build --platform $(PLATFORM) -t $(IMAGE) .

run:
	docker run --platform $(PLATFORM) --rm \
		-v "$(PWD):/code" \
		$(IMAGE) bash -c \
		"cc -S -O2 -masm=intel -fverbose-asm $(FILE) -o $(FILE:%.c=%.asm) \
		&& cc -S -O0 -masm=intel -fverbose-asm $(FILE) -o $(FILE:%.c=%_noopt.asm) \
		&& as --64 $(FILE:%.c=%.asm) -o out.o && gcc out.o -o out && ./out"

clean:
	docker rmi $(IMAGE)
