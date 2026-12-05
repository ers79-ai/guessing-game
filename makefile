# Generate README.md from the project information.
.PHONY: all clean

all: README.md

README.md: guessinggame.sh makefile
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "A Bash game that asks the user to guess how many files are in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## How to run" >> README.md
	@echo "" >> README.md
	@echo '```bash' >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo '```' >> README.md
	@echo "" >> README.md
	@echo "## Build information" >> README.md
	@echo "" >> README.md
	@echo "- **Make executed at:** $$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@echo "- **Lines in guessinggame.sh:** $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
	@echo "" >> README.md
	@echo "## Files" >> README.md
	@echo "" >> README.md
	@echo "- `guessinggame.sh`: the guessing game script" >> README.md
	@echo "- `makefile`: generates this README.md" >> README.md
