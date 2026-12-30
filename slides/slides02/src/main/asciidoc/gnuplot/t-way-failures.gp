# Клон Fig. 1 из Kuhn, Kacker, Lei. Estimating t-way Fault Profile Evolution During Testing (2016).
# Данные: Table I, накопленный процент отказов при t = 1..6.
set encoding utf8

set xrange [0.8:6.2]
set yrange [0:105]
set xlabel "Число взаимодействующих факторов, t" font ",28"
set ylabel "Отказов выявлено, %" font ",28"
set tics nomirror out font ",28"
set xtics 1
set ytics 25
set border 3 linewidth 2
set bmargin 6
set style textbox opaque noborder margins 0.5,0.5
set key right bottom font ",28" samplen 3 spacing 1.4

# t; мед. приборы; браузер; сервер (2002); СУБД; TCP/IP; сервер (2016); SQL; среднее
$data << EOD
1  66  28  41  67  18   9  49  39.71
2  97  76  70  93  62  47  86  75.86
3  99  95  89  98  87  75  97  91.43
4 100  97  96 100  97  97  99  98.00
5 100  99  96 100 100 100 100  99.00
6 100 100 100 100 100 100 100 100.00
EOD

plot \
    for [i=2:7] $data using 1:i with lines lw 2 lc rgb "#999999" notitle, \
    $data using 1:8 with lines lw 2 lc rgb "#999999" title "7 исследований", \
    $data using 1:9 with linespoints lw 5 pt 7 ps 1.8 lc rgb "#0072B2" title "среднее", \
    $data using 1:($1 >= 2 && $1 <= 4 ? $9 - 9 : NaN):(sprintf("%.0f %%", $9)) with labels boxed offset 4,0 font ",28" tc rgb "#0072B2" notitle
