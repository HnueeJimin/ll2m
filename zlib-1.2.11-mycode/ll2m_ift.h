




typedef struct {
    unsigned char op;           
    unsigned char bits;         
    unsigned short val;         
} code;




#define ENOUGH_LENS 852
#define ENOUGH_DISTS 592
#define ENOUGH (ENOUGH_LENS+ENOUGH_DISTS)


typedef enum {
    CODES,
    LENS,
    DISTS
} codetype;

int ll2m_lib_INTERNAL inflate_table OF((codetype type, unsigned short LL2M_FAR *lens,
                             unsigned codes, code LL2M_FAR * LL2M_FAR *table,
                             unsigned LL2M_FAR *bits, unsigned short LL2M_FAR *work));
