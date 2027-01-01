# Find the data files when run from the parent folder (slide build)
set loadpath "gnuplot"
set encoding utf8

set xrange [0:1]
set yrange [0:10]
set xlabel "Вероятность (условные данные)" font ",28"
set ylabel "Ущерб, тыс. €" font ",28"
set tics nomirror out font ",28"
set xtics 0.5
set ytics 5
set border 3 linewidth 2
set bmargin 6
unset key

# Линии равного ожидаемого ущерба: x*y = D
set samples 1000
set rmargin 18
set label "D = 1" at 1.02,1 font ",28"
set label "D = 2" at 1.02,2 font ",28"
set label "D = 3" at 1.02,3 font ",28"
iso(x, c) = (x > 0 && c/x <= 10) ? c/x : NaN

plot \
    for [c=1:3] iso(x, c) with lines lw 3 lc rgb "#E69F00", \
    "bugs.dat" using 1:2 with points pt 7 ps 1.6 lc rgb "#0072B2"
