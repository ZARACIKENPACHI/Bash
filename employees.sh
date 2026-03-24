#!/bin/bash

while true; do
    printf "\n1. Δημιουργία αρχείου\n2. Προσθήκη υπαλλήλου\n3. Αναζήτηση υπαλλήλου\n4. Στατιστικά\n5. Έξοδος\n"
    read x

    # Έξοδος
    [ "$x" -eq 5 ] && break

    # -------------------------------
    # 1. Δημιουργία αρχείου
    # -------------------------------
    if [ "$x" -eq 1 ]; then
        echo "Give filename:"
        read stoixeia

        while [ -e "$stoixeia.txt" ]; do
            echo "Το αρχείο υπάρχει ήδη. Δώσε άλλο όνομα:"
            read stoixeia
        done

        touch "$stoixeia.txt"
        echo "Το αρχείο δημιουργήθηκε."
    fi

    # -------------------------------
    # 2. Προσθήκη υπαλλήλου
    # -------------------------------
    if [ "$x" -eq 2 ]; then
        echo "Give filename:"
        read stoixeia

        if [ ! -e "$stoixeia.txt" ]; then
            echo "Το αρχείο δεν υπάρχει!"
            continue
        fi

        echo "Δώσε κωδικό υπαλλήλου:"
        read code

        echo "Επώνυμο:"
        read lname

        echo "Όνομα:"
        read fname

        # Validation ΑΤ (2 γράμματα + 6 ψηφία)
        while true; do
            echo "Δώσε Αριθμό Ταυτότητας (π.χ. AB123456):"
            read at

            if [[ "$at" =~ ^[A-Za-z]{2}[0-9]{6}$ ]]; then
                break
            else
                echo "Λάθος μορφή ΑΤ!"
            fi
        done

        echo "Μισθός:"
        read salary

        echo "Αριθμός τέκνων:"
        read kids

        # Αποθήκευση
        echo "$code $lname $fname $at $salary $kids" >> "$stoixeia.txt"
        echo "Ο υπάλληλος προστέθηκε."
    fi

    # -------------------------------
    # 3. Αναζήτηση υπαλλήλου
    # -------------------------------
    if [ "$x" -eq 3 ]; then
        echo "Give filename:"
        read stoixeia

        if [ ! -e "$stoixeia.txt" ]; then
            echo "Το αρχείο δεν υπάρχει!"
            continue
        fi

        while true; do
            echo "Δώσε ΑΤ για αναζήτηση:"
            read at

            if [[ "$at" =~ ^[A-Za-z]{2}[0-9]{6}$ ]]; then
                break
            else
                echo "Λάθος μορφή ΑΤ!"
            fi
        done

        result=$(grep "$at" "$stoixeia.txt")

        if [ -z "$result" ]; then
            echo "Δεν βρέθηκε υπάλληλος."
        else
            echo "Βρέθηκε:"
            echo "$result"
        fi
    fi

    # -------------------------------
    # 4. Στατιστικά
    # -------------------------------
    if [ "$x" -eq 4 ]; then
        echo "Give filename:"
        read stoixeia

        if [ ! -e "$stoixeia.txt" ]; then
            echo "Το αρχείο δεν υπάρχει!"
            continue
        fi

        min=$(awk 'NR==1{min=$5} $5<min{min=$5} END{print min}' "$stoixeia.txt")
        max=$(awk 'NR==1{max=$5} $5>max{max=$5} END{print max}' "$stoixeia.txt")

        echo "Max μισθός: $max"
        echo "Min μισθός: $min"
    fi

done