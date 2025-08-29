# comment
BEGIN {
    FS = ","
    OFS = "\t"
    MAX_ROWS = 100
    count = 0
}

function square(value) {
    return value * value
}

/^#/ { next }

$3 > 18 && $2 !~ /^test/ {
    count++
    total += $3
    names[$1] = toupper($2)
    printf "%-10s %5.2f\n", $2, square($3) / 3.14
}

NR == 1 || NF < 3 {
    print "Header or short line:", NR, $0 > "/dev/stderr"
}

END {
    for (key in names) {
        if (length(names[key]) > 3) {
            print key, names[key]
        } else {
            delete names[key]
        }
    }
    while (count-- > 0) print substr("abcdef", 2, 3), sprintf("%d", total)
    exit 0
}
