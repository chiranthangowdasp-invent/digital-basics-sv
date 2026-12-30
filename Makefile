.RECIPEPREFIX := >

RTL := $(wildcard rtl/*/*.sv)
BLK ?= none

test:
> iverilog -g2012 -o sim_$(BLK).out -s tb_$(BLK) $(RTL) tb/tb_$(BLK).sv
> vvp sim_$(BLK).out

lint:
> verilator --lint-only -Wall -Wno-DECLFILENAME -Wno-UNUSEDSIGNAL --top-module $(BLK) $(RTL)

regress:
> @for f in tb/tb_*.sv; do b=$$(basename $$f .sv); b=$${b#tb_}; echo "== $$b"; $(MAKE) --no-print-directory test BLK=$$b 2>&1 | grep -E "PASS|FAIL"; done

MSG ?= update
save:
> git add -A
> git commit -m "$(MSG)" || true
> git push
