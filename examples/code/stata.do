* comment
// comment
/* block comment */
version 17
clear all
set more off
capture log close
log using "output.log", replace text

global MAX_COUNT 10
local greeting "Hello, world"
local ratio = 3.14e-2

sysuse auto, clear
use "data/users.dta", clear
import delimited "data.csv", clear varnames(1) encoding(utf8)

label variable price "Price in USD"
label define origin_lbl 0 "Domestic" 1 "Foreign"
label values foreign origin_lbl

generate log_price = ln(price)
gen expensive = (price > 10000) if !missing(price)
replace mpg = . if mpg < 0 | mpg > 100
egen mean_price = mean(price), by(foreign)
rename mpg miles_per_gallon
drop if missing(rep78) & weight > 4000
keep make price mpg weight foreign

program define process, rclass
    syntax varlist(numeric) [if] [in], [THReshold(real 0) VERBose]
    marksample touse
    quietly summarize `varlist' if `touse'
    return scalar total = r(sum)
    if "`verbose'" != "" {
        display as text "Total: " as result r(sum)
    }
end

foreach var of varlist price mpg weight {
    summarize `var', detail
    if r(mean) > 1000 {
        display "`var' is large: " %9.2f r(mean)
    }
    else if r(mean) == 0 {
        continue
    }
}

forvalues i = 1/$MAX_COUNT {
    local total = `total' + `i'^2
}

while `total' > 0 {
    local total = `total' - 50
}

regress price mpg weight i.foreign c.mpg#c.weight if rep78 != ., vce(robust)
estimates store model1
predict fitted, xb
tabulate foreign, missing
twoway (scatter price mpg) (lfit price mpg), title("Plot") xtitle("MPG")
collapse (mean) price (sd) sd_price = price, by(foreign)
merge 1:1 id using "other.dta", keep(match) nogen
save "output.dta", replace
log close
