#include "fgi.h"
#include "scmpx.h"

#include <stdio.h>
#include <stdlib.h>

/* W programie ta zmienna jest zdefiniowana w jeton.cpp razem z main(). */
int error_occured = 0;

#define CHECK(condition) do { \
    if(!(condition)) \
    { \
        fprintf(stderr, "%s:%d: %s\n", __FILE__, __LINE__, #condition); \
        exit(EXIT_FAILURE); \
    } \
} while(0)

static void TestCaseStrcmp(void)
{
    char option[] = "--HeLp";
    char empty[] = "";

    CHECK(CaseStrcmp(option, "--help") == 0);
    CHECK(CaseStrcmp(option, "--held") != 0);
    CHECK(CaseStrcmp(option, "--hel") != 0);
    CHECK(CaseStrcmp(option, "--helps") != 0);
    CHECK(CaseStrcmp(empty, "") == 0);
}

static void TestGenerator(void)
{
    gi_Class generator;
    char name[] = "gi";
    char flag[] = "-b";
    char pattern[] = "255";
    char size[] = "5";
    char *args[] = {name, flag, pattern, size};
    Byte data[3] = {0, 0, 0};

    CHECK(generator.Init(4, args) == 4);
    CHECK(generator.Work(SAND_DR, data, 3) == 3);
    CHECK(data[0] == 255 && data[1] == 255 && data[2] == 255);

    data[0] = data[1] = data[2] = 0;
    CHECK(generator.Work(SAND_DR, data, 3) == 2);
    CHECK(data[0] == 255 && data[1] == 255 && data[2] == 0);
    CHECK(generator.Work(SAND_DR, data, 3) == RESULT_EOF);
    CHECK(error_occured == 0);
}

int main(void)
{
    TestCaseStrcmp();
    TestGenerator();
    return EXIT_SUCCESS;
}
