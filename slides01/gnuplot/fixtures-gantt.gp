# Диаграмма Ганта: порядок выполнения Before*/After*-методов.
# Два класса по два теста. Длительности условные.
set encoding utf8

before = 0x0072B2
after  = 0xD55E00
test   = 0x009E73
alive  = 0xDDDDDD

unset border
unset tics
unset key
set lmargin at screen 0.17
set rmargin at screen 0.84
set tmargin at screen 0.98
set bmargin at screen 0.13

# Длительности методов
bs = 2.0; as = 1.5     # BeforeSuite, AfterSuite
bc = 2.0; ac = 1.5     # BeforeClass, AfterClass
be = 1.0; ae = 1.0     # BeforeEach, AfterEach
t  = 3.0               # тест

each  = be + t + ae
class = bc + 2*each + ac
total = bs + 2*class + as

set xrange [0:total]
set yrange [0:4]

# Полоса на строке y: Before, время жизни фикстуры, After
n = 0
bar(y, x1, x2, color) = sprintf(\
    "set object %d rect from %f,%f to %f,%f fc rgb %d fs solid noborder", \
    n, x1, y + 0.15, x2, y + 0.85, color)
fixture = 'n = n + 1; eval bar(y, x, x + len, alive); \
           n = n + 1; eval bar(y, x, x + b, before); \
           n = n + 1; eval bar(y, x + len - a, x + len, after)'

y = 3; x = 0; len = total; b = bs; a = as
eval fixture

do for [c = 0:1] {
    x0 = bs + c*class
    y = 2; x = x0; len = class; b = bc; a = ac
    eval fixture
    set label sprintf("Класс %d", c + 1) at x0 + class/2, 2.5 center front font ",28"
    do for [i = 0:1] {
        y = 1; x = x0 + bc + i*each; len = each; b = be; a = ae
        eval fixture
        n = n + 1
        eval bar(0, x + be, x + be + t, test)
        set label sprintf("test%d", 2*c + i + 1) at x + be + t/2, 0.5 \
            center front font ",28" textcolor rgb "white"
    }
}

scopes = "each class suite"
do for [i = 1:3] {
    set label "before ".word(scopes, i) at -0.5, i + 0.5 right font ",28" textcolor rgb before
    set label "after ".word(scopes, i) at total + 0.5, i + 0.5 left font ",28" textcolor rgb after
}

set arrow from 0,-0.1 to total,-0.1 lw 2
set label "время" at total + 0.5, -0.1 left font ",28"

plot NaN notitle
