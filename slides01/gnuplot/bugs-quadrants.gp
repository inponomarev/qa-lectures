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

set arrow from 0.5,0 to 0.5,10 nohead dt 2 lw 2 lc rgb "#999999"
set arrow from 0,5 to 1,5 nohead dt 2 lw 2 lc rgb "#999999"

set label "Редкие, но опасные"  at 0.25,10.4 center font ",28"
set label "Чинить немедленно"   at 0.75,10.4 center font ",28"
set label "Могут подождать"     at 0.25,0.4  center font ",28"
set label "Частые мелочи"       at 0.75,0.4  center font ",28"
set tmargin 3

plot "bugs.dat" using 1:2 with points pt 7 ps 1.6 lc rgb "#0072B2"
