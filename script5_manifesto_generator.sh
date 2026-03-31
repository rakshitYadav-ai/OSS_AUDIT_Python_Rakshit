#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Rakshit Yadav | Reg: 24BAI10078
# Course: Open Source Software (OSS NGMC)
# Description: Interactively generates a personalised open-source philosophy
#              statement from user answers, then saves it to a .txt file.

# --- Alias concept (demonstrated in comment — aliases do not work inside scripts) ---
# In an interactive shell session, you could define:
#   alias today='date +"%d %B %Y"'
# Then call $(today) instead of the full date command.
# Aliases are a shell feature for convenience in interactive sessions.
# Inside scripts, we use variables to achieve the same readability benefit:
FORMATTED_DATE=$(date '+%d %B %Y')   # Store the formatted date in a variable

echo "============================================================"
echo "       OPEN SOURCE MANIFESTO GENERATOR"
echo "============================================================"
echo ""
echo "  Answer three questions to generate your manifesto."
echo "  Your answers will shape a personalised philosophy statement."
echo ""

# --- read: interactively prompt the user and store their input ---
# -p flag lets us specify a prompt string on the same line as the cursor
read -p "  1. Name one open-source tool you use every day: " TOOL
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""

# --- Construct the output filename using command substitution ---
# $(whoami) inserts the current username — each student gets a unique file
OUTPUT="manifesto_$(whoami).txt"

# --- Write the file header using > (overwrite / create new file) ---
echo "============================================================" > "$OUTPUT"
echo "         MY OPEN SOURCE MANIFESTO"                           >> "$OUTPUT"
echo "         Author : $(whoami)"                                 >> "$OUTPUT"
echo "         Date   : $FORMATTED_DATE"                          >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"
echo ""                                                            >> "$OUTPUT"

# --- String concatenation: build the manifesto paragraph piece by piece ---
# Each line extends the MANIFESTO variable by appending more text
MANIFESTO="Every day, I rely on $TOOL — a gift from developers who chose"
MANIFESTO="$MANIFESTO to build in the open and share without condition."
MANIFESTO="$MANIFESTO To me, freedom means $FREEDOM, and that is exactly what"
MANIFESTO="$MANIFESTO open-source software represents: the freedom to learn from"
MANIFESTO="$MANIFESTO what others built, to improve it, and to pass it on."
MANIFESTO="$MANIFESTO One day, I intend to build $BUILD and release it freely,"
MANIFESTO="$MANIFESTO because I understand now that the software which changed the"
MANIFESTO="$MANIFESTO world was not locked away — it was shared. I will do the same."

# --- Write the composed paragraph to the file using >> (append) ---
echo "$MANIFESTO" >> "$OUTPUT"
echo ""           >> "$OUTPUT"

# Write the signature line
echo "  — Rakshit Yadav (24BAI10078)"        >> "$OUTPUT"
echo "    Open Source Software, OSS NGMC"    >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"

# --- Confirm and display the saved manifesto ---
echo "  [OK] Manifesto saved to: $OUTPUT"
echo ""
echo "============================================================"
echo ""

# cat reads and prints the file contents to the terminal
cat "$OUTPUT"
