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

# Граница области, над которой нет ни одного бага
$front << EOD
0      9.5
0.05   9.5
0.20   8.5
0.40   7.0
0.60   5.5
0.80   2.5
0.95   1.0
0.95   0
EOD

plot \
    $front using 1:2 with fsteps lw 3 lc rgb "#D55E00", \
    "bugs.dat" using 1:($3 == 0 ? $2 : NaN) with points pt 7 ps 1.6 lc rgb "#999999", \
    "bugs.dat" using 1:($3 == 1 ? $2 : NaN) with points pt 7 ps 2.2 lc rgb "#D55E00"
