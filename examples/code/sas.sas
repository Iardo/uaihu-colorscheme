/* comment */
* statement comment;
%let MAX_COUNT = 10;
%let dataset_name = work.users;
libname mylib '/data/library';
options nocenter nodate ls=80;

%macro process(table=, threshold=18);
    %local total;
    %if &threshold > 10 %then %do;
        %put NOTE: Using threshold &threshold;
    %end;
    %else %do;
        %put WARNING: Low threshold;
    %end;
    proc sql noprint;
        select count(*) into :total trimmed from &table where age >= &threshold;
    quit;
%mend process;

data work.users;
    infile datalines dsd dlm=',' truncover;
    length name $ 20 role $ 10;
    input id name $ age score;
    format joined date9. score 8.2;
    label name = "User name" score = 'Score value';
    retain total 0;
    array scores{3} score1-score3 (1 2 3);

    if age >= 18 and not missing(score) then do;
        status = 'adult';
        total + score;
    end;
    else if age < 0 or name = '' then delete;
    else status = 'minor';

    do i = 1 to dim(scores) by 1;
        scores{i} = scores{i} * 3.14e-2;
    end;
    joined = '15JAN2024'd;
    hex = 'FF'x;
    output;
datalines;
1,Ada,36,95.5
2,Linus,54,88.25
;
run;

proc sort data=work.users out=work.sorted nodupkey;
    by descending score name;
run;

proc means data=work.users n mean std maxdec=2;
    class status;
    var age score;
run;

proc print data=work.sorted(where=(age > 30) obs=10) noobs label;
    title "Sorted users";
run;

%process(table=work.users, threshold=&MAX_COUNT)
