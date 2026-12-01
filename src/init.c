/*
 * init.c — register native routines and disable dynamic symbol lookup.
 *
 * Generated for the bigWig R package. Keeps only the nine .Call entry
 * points accessible from R; all other C symbols are package-internal.
 */

#include <R.h>
#include <Rinternals.h>
#include <R_ext/Rdynload.h>

/* Forward declarations ---------------------------------------------------- */
extern SEXP bigWig_load(SEXP, SEXP);
extern SEXP bigWig_unload(SEXP);
extern SEXP bigWig_query(SEXP, SEXP, SEXP, SEXP, SEXP);
extern SEXP foreach_bed(SEXP, SEXP, SEXP);
extern SEXP bigWig_probe_query(SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP);
extern SEXP bigWig_bp_query(SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP);
extern SEXP bigWig_bp_chrom_query(SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP, SEXP);
extern SEXP bwMap_bp_query(SEXP, SEXP, SEXP, SEXP, SEXP, SEXP);
extern SEXP stack_bed(SEXP, SEXP);

/* Registration table ------------------------------------------------------ */
static const R_CallMethodDef callMethods[] = {
    {"bigWig_load",           (DL_FUNC) &bigWig_load,            2},
    {"bigWig_unload",         (DL_FUNC) &bigWig_unload,          1},
    {"bigWig_query",          (DL_FUNC) &bigWig_query,           5},
    {"foreach_bed",           (DL_FUNC) &foreach_bed,            3},
    {"bigWig_probe_query",    (DL_FUNC) &bigWig_probe_query,    11},
    {"bigWig_bp_query",       (DL_FUNC) &bigWig_bp_query,       12},
    {"bigWig_bp_chrom_query", (DL_FUNC) &bigWig_bp_chrom_query,  8},
    {"bwMap_bp_query",        (DL_FUNC) &bwMap_bp_query,         6},
    {"stack_bed",             (DL_FUNC) &stack_bed,              2},
    {NULL, NULL, 0}
};

void R_init_bigwig(DllInfo *dll) {
    R_registerRoutines(dll, NULL, callMethods, NULL, NULL);
    R_useDynamicSymbols(dll, FALSE);
}
