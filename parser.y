/* Compiler Theory and Design
   Dr. Duane J. Jarc */

%{

#include <string>

using namespace std;

#include "listing.h"

int yylex();
void yyerror(const char* message);

%}

%define parse.error verbose

%token IDENTIFIER
%token INT_LITERAL
%token BOOL_LITERAL
%token REAL_LITERAL
 
%token ADDOP MULOP RELOP ANDOP OROP REMOP EXPOP NOTOP
%token ARROW CASE ELSE ENDCASE ENDIF IF OTHERS REAL THEN WHEN 
%token BEGIN_ BOOLEAN END ENDREDUCE FUNCTION INTEGER IS REDUCE RETURNS NOT

%%

function:	
	function_header optional_variable body ;
	
function_header:	
	FUNCTION IDENTIFIER optional_parameter RETURNS type ';'| function_header_ ;

function_header_:
	function_header ';' |
error';';

optional_variable:
	 optional_variable variable | 
	;

variable:
	IDENTIFIER ':' type IS statement_  | variable_;

variable_:
	variable ';' | error';';

optional_parameter:
	optional_parameter parameter | ;
	
parameter:
 IDENTIFIER ':' type  |IDENTIFIER ':' type ','  ;


type:
	INTEGER | REAL | BOOLEAN ;

body:
	BEGIN_ statement_ END ';' ;
    
statement_:
	statement ';' |
	error ';' ;

statement:
	expression |
	REDUCE operator reductions ENDREDUCE ; |
 IF expression THEN statement_ ELSE statement_ ENDIF ;|
 CASE expression IS case_ OTHERS ARROW statement_ ENDCASE  ;

operator:
	ADDOP |
	MULOP | REMOP | EXPOP ;

case_:
	case_ case | ;

case:
	WHEN INT_LITERAL ARROW statement_ | when_;

when_:
	case ';' | error ';' ;

reductions:
	reductions statement_ |
	;
		    
expression:
	expression OROP explevel_2 | explevel_2 ;

explevel_2:
	explevel_2 ANDOP relation | relation;

relation:
	relation RELOP term |
	term;

term:
	term ADDOP factor |
	factor ;
      
factor:
	factor MULOP expo| factor REMOP expo |
	expo ;

expo: 
	    no | expo EXPOP no;

no: 
	 NOTOP no | primary ;




primary:
	'(' expression ')' | 
	INT_LITERAL | REAL_LITERAL | BOOL_LITERAL |
	IDENTIFIER  ;
 

  
%%

void yyerror(const char* message)
{
	appendError(SYNTAX, message);
}

int main(int argc, char *argv[])    
{
	firstLine();
	yyparse();
	lastLine();
	return 0;
} 