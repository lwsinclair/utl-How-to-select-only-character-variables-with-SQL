/* Dynamic selection of character variables using SQL DICTIONARY.COLUMNS
   This achieves the same goal as the %array/%utl_varlist/%do_over approach
   in utl-How-to-select-only-character-variables-with-SQL:
   discover character variables at runtime and build a dynamic SELECT list */

proc sql noprint;
  select name into :char_vars separated by ', '
  from dictionary.columns
  where libname='SASHELP' and memname='CLASS' and type='char';
quit;

%put Character variables found: &char_vars;

proc sql;
  create table want as
    select &char_vars
    from sashelp.class;
quit;

proc print data=want noobs; run;
