/* Select only character variables from sashelp.class
   Derived from Mark Keintz's simplification approach
   in utl-How-to-select-only-character-variables-with-SQL */

proc sql;
  create table want as
    select name, sex
    from sashelp.class;
quit;

proc print data=want noobs; run;
