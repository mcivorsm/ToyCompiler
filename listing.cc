
#include <cstdio>
#include <string>
#include <queue>
#include <iostream>
using namespace std;

#include "listing.h"

static int lineNumber;
static string error = "";
static int totalErrors = 0;
static int lexicalErrors = 0;
static int syntacticErrors = 0;
static int semanticErrors = 0;
static void displayErrors();
static queue<string> errorMessages;
void firstLine()
{
	lineNumber = 1;
	printf("\n%4d  ",lineNumber);
}

void nextLine()
{
	displayErrors();
	lineNumber++;
	printf("%4d  ",lineNumber);
}

int lastLine()
{
	printf("\r");
	displayErrors();
	printf("     \n");
	if (totalErrors == 0) {
		printf("\nCompiled Successfully!");
		return 0;
	}
	else {
		printf("\nLexical Errors: %d", lexicalErrors);
		printf("\nSyntactic Errors: %d", syntacticErrors);
		printf("\nSemantic Errors: %d", semanticErrors);
		return totalErrors;
	}
	
}
    
void appendError(ErrorCategories errorCategory, string message)
{
	string checkError = "";
	string messages[] = { "Lexical Error, Invalid Character ", "",
		"Semantic Error, ", "Semantic Error, Duplicate Identifier: ",
		"Semantic Error, Undeclared " };

	error = messages[errorCategory] + message;
	errorMessages.push(error);
	checkError = messages[errorCategory];
	if (checkError == "Lexical Error, Invalid Character ")
		lexicalErrors++;
	else if (checkError == "Semantic Error, " || checkError == "Semantic Error, Duplicate Identifier" || checkError == "Semantic Error, Undeclared")
		semanticErrors++;
	else
		syntacticErrors++;
	totalErrors++;
}

void displayErrors()
{
	if (!errorMessages.empty()) {
		while (!errorMessages.empty()) {
			cout << errorMessages.front() << "\n";
			errorMessages.pop();
		}
	}
	
}
