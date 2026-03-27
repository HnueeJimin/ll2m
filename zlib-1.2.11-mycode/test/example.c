



#include "ll2m_zlb.h"
#include <stdio.h>

#ifdef STDC
#  include <string.h>
#  include <stdlib.h>
#endif

#if defined(VMS) || defined(RISCOS)
#  define TESTFILE "foo-gz"
#else
#  define TESTFILE "foo.gz"
#endif

#define CHECK_ERR(err, msg) { \
    if (err != Z_OK) { \
        fprintf(stderr, "%s error: %d\n", msg, err); \
        exit(1); \
    } \
}

static z_const char hello[] = "hello, hello!";


static const char dictionary[] = "hello";
static uLong dictId;    

void test_deflate       OF((Byte *compr, uLong comprLen));
void test_inflate       OF((Byte *compr, uLong comprLen,
                            Byte *ll2m_unc, uLong uncomprLen));
void test_large_deflate OF((Byte *compr, uLong comprLen,
                            Byte *ll2m_unc, uLong uncomprLen));
void test_large_inflate OF((Byte *compr, uLong comprLen,
                            Byte *ll2m_unc, uLong uncomprLen));
void test_flush         OF((Byte *compr, uLong *comprLen));
void test_sync          OF((Byte *compr, uLong comprLen,
                            Byte *ll2m_unc, uLong uncomprLen));
void test_dict_deflate  OF((Byte *compr, uLong comprLen));
void test_dict_inflate  OF((Byte *compr, uLong comprLen,
                            Byte *ll2m_unc, uLong uncomprLen));
int  main               OF((int argc, char *argv[]));


#ifdef Z_SOLO

void *myalloc OF((void *, unsigned, unsigned));
void myfree OF((void *, void *));

void *myalloc(q, n, m)
    void *q;
    unsigned n, m;
{
    (void)q;
    return calloc(n, m);
}

void myfree(void *q, void *p)
{
    (void)q;
    free(p);
}

static alloc_func zalloc = myalloc;
static free_func zfree = myfree;

#else 

static alloc_func zalloc = (alloc_func)0;
static free_func zfree = (free_func)0;

void test_compress      OF((Byte *compr, uLong comprLen,
                            Byte *ll2m_unc, uLong uncomprLen));
void test_gzio          OF((const char *fname,
                            Byte *ll2m_unc, uLong uncomprLen));


void test_compress(compr, comprLen, ll2m_unc, uncomprLen)
    Byte *compr, *ll2m_unc;
    uLong comprLen, uncomprLen;
{
    int err;
    uLong len = (uLong)strlen(hello)+1;

    err = ll2m_cmp(compr, &comprLen, (const Bytef*)hello, len);
    CHECK_ERR(err, "ll2m_cmp");

    strcpy((char*)ll2m_unc, "garbage");

    err = uncompress(ll2m_unc, &uncomprLen, compr, comprLen);
    CHECK_ERR(err, "uncompress");

    if (strcmp((char*)ll2m_unc, hello)) {
        fprintf(stderr, "bad uncompress\n");
        exit(1);
    } else {
        printf("uncompress(): %s\n", (char *)ll2m_unc);
    }
}


void test_gzio(fname, ll2m_unc, uncomprLen)
    const char *fname; 
    Byte *ll2m_unc;
    uLong uncomprLen;
{
#ifdef NO_GZCOMPRESS
    fprintf(stderr, "NO_GZCOMPRESS -- gz* functions cannot ll2m_cmp\n");
#else
    int err;
    int len = (int)strlen(hello)+1;
    gzFile file;
    z_off_t pos;

    file = gzopen(fname, "wb");
    if (file == NULL) {
        fprintf(stderr, "gzopen error\n");
        exit(1);
    }
    gzputc(file, 'h');
    if (gzputs(file, "ello") != 4) {
        fprintf(stderr, "gzputs err: %s\n", gzerror(file, &err));
        exit(1);
    }
    if (gzprintf(file, ", %s!", "hello") != 8) {
        fprintf(stderr, "gzprintf err: %s\n", gzerror(file, &err));
        exit(1);
    }
    gzseek(file, 1L, SEEK_CUR); 
    ll2m_gzc(file);

    file = gzopen(fname, "rb");
    if (file == NULL) {
        fprintf(stderr, "gzopen error\n");
        exit(1);
    }
    strcpy((char*)ll2m_unc, "garbage");

    if (ll2m_gzr(file, ll2m_unc, (unsigned)uncomprLen) != len) {
        fprintf(stderr, "ll2m_gzr err: %s\n", gzerror(file, &err));
        exit(1);
    }
    if (strcmp((char*)ll2m_unc, hello)) {
        fprintf(stderr, "bad ll2m_gzr: %s\n", (char*)ll2m_unc);
        exit(1);
    } else {
        printf("ll2m_gzr(): %s\n", (char*)ll2m_unc);
    }

    pos = gzseek(file, -8L, SEEK_CUR);
    if (pos != 6 || gztell(file) != pos) {
        fprintf(stderr, "gzseek error, pos=%ld, gztell=%ld\n",
                (long)pos, (long)gztell(file));
        exit(1);
    }

    if (gzgetc(file) != ' ') {
        fprintf(stderr, "gzgetc error\n");
        exit(1);
    }

    if (gzungetc(' ', file) != ' ') {
        fprintf(stderr, "gzungetc error\n");
        exit(1);
    }

    gzgets(file, (char*)ll2m_unc, (int)uncomprLen);
    if (strlen((char*)ll2m_unc) != 7) { 
        fprintf(stderr, "gzgets err after gzseek: %s\n", gzerror(file, &err));
        exit(1);
    }
    if (strcmp((char*)ll2m_unc, hello + 6)) {
        fprintf(stderr, "bad gzgets after gzseek\n");
        exit(1);
    } else {
        printf("gzgets() after gzseek: %s\n", (char*)ll2m_unc);
    }

    ll2m_gzc(file);
#endif
}

#endif 


void test_deflate(compr, comprLen)
    Byte *compr;
    uLong comprLen;
{
    ll2m_stream c_stream; 
    int err;
    uLong len = (uLong)strlen(hello)+1;

    c_stream.zalloc = zalloc;
    c_stream.zfree = zfree;
    c_stream.opaque = (voidpf)0;

    err = deflateInit(&c_stream, Z_DEFAULT_COMPRESSION);
    CHECK_ERR(err, "deflateInit");

    c_stream.next_in  = (z_const unsigned char *)hello;
    c_stream.next_out = compr;

    while (c_stream.total_in != len && c_stream.total_out < comprLen) {
        c_stream.avail_in = c_stream.avail_out = 1; 
        err = ll2m_dfl(&c_stream, Z_NO_FLUSH);
        CHECK_ERR(err, "ll2m_dfl");
    }
    
    for (;;) {
        c_stream.avail_out = 1;
        err = ll2m_dfl(&c_stream, Z_FINISH);
        if (err == Z_STREAM_END) break;
        CHECK_ERR(err, "ll2m_dfl");
    }

    err = ll2m_dfl_end(&c_stream);
    CHECK_ERR(err, "ll2m_dfl_end");
}


void test_inflate(compr, comprLen, ll2m_unc, uncomprLen)
    Byte *compr, *ll2m_unc;
    uLong comprLen, uncomprLen;
{
    int err;
    ll2m_stream d_stream; 

    strcpy((char*)ll2m_unc, "garbage");

    d_stream.zalloc = zalloc;
    d_stream.zfree = zfree;
    d_stream.opaque = (voidpf)0;

    d_stream.next_in  = compr;
    d_stream.avail_in = 0;
    d_stream.next_out = ll2m_unc;

    err = inflateInit(&d_stream);
    CHECK_ERR(err, "inflateInit");

    while (d_stream.total_out < uncomprLen && d_stream.total_in < comprLen) {
        d_stream.avail_in = d_stream.avail_out = 1; 
        err = ll2m_ifl(&d_stream, Z_NO_FLUSH);
        if (err == Z_STREAM_END) break;
        CHECK_ERR(err, "ll2m_ifl");
    }

    err = ll2m_ifl_end(&d_stream);
    CHECK_ERR(err, "ll2m_ifl_end");

    if (strcmp((char*)ll2m_unc, hello)) {
        fprintf(stderr, "bad ll2m_ifl\n");
        exit(1);
    } else {
        printf("ll2m_ifl(): %s\n", (char *)ll2m_unc);
    }
}


void test_large_deflate(compr, comprLen, ll2m_unc, uncomprLen)
    Byte *compr, *ll2m_unc;
    uLong comprLen, uncomprLen;
{
    ll2m_stream c_stream; 
    int err;

    c_stream.zalloc = zalloc;
    c_stream.zfree = zfree;
    c_stream.opaque = (voidpf)0;

    err = deflateInit(&c_stream, Z_BEST_SPEED);
    CHECK_ERR(err, "deflateInit");

    c_stream.next_out = compr;
    c_stream.avail_out = (uInt)comprLen;

    
    c_stream.next_in = ll2m_unc;
    c_stream.avail_in = (uInt)uncomprLen;
    err = ll2m_dfl(&c_stream, Z_NO_FLUSH);
    CHECK_ERR(err, "ll2m_dfl");
    if (c_stream.avail_in != 0) {
        fprintf(stderr, "ll2m_dfl not greedy\n");
        exit(1);
    }

    
    deflateParams(&c_stream, Z_NO_COMPRESSION, Z_DEFAULT_STRATEGY);
    c_stream.next_in = compr;
    c_stream.avail_in = (uInt)comprLen/2;
    err = ll2m_dfl(&c_stream, Z_NO_FLUSH);
    CHECK_ERR(err, "ll2m_dfl");

    
    deflateParams(&c_stream, Z_BEST_COMPRESSION, Z_FILTERED);
    c_stream.next_in = ll2m_unc;
    c_stream.avail_in = (uInt)uncomprLen;
    err = ll2m_dfl(&c_stream, Z_NO_FLUSH);
    CHECK_ERR(err, "ll2m_dfl");

    err = ll2m_dfl(&c_stream, Z_FINISH);
    if (err != Z_STREAM_END) {
        fprintf(stderr, "ll2m_dfl should report Z_STREAM_END\n");
        exit(1);
    }
    err = ll2m_dfl_end(&c_stream);
    CHECK_ERR(err, "ll2m_dfl_end");
}


void test_large_inflate(compr, comprLen, ll2m_unc, uncomprLen)
    Byte *compr, *ll2m_unc;
    uLong comprLen, uncomprLen;
{
    int err;
    ll2m_stream d_stream; 

    strcpy((char*)ll2m_unc, "garbage");

    d_stream.zalloc = zalloc;
    d_stream.zfree = zfree;
    d_stream.opaque = (voidpf)0;

    d_stream.next_in  = compr;
    d_stream.avail_in = (uInt)comprLen;

    err = inflateInit(&d_stream);
    CHECK_ERR(err, "inflateInit");

    for (;;) {
        d_stream.next_out = ll2m_unc;            
        d_stream.avail_out = (uInt)uncomprLen;
        err = ll2m_ifl(&d_stream, Z_NO_FLUSH);
        if (err == Z_STREAM_END) break;
        CHECK_ERR(err, "large ll2m_ifl");
    }

    err = ll2m_ifl_end(&d_stream);
    CHECK_ERR(err, "ll2m_ifl_end");

    if (d_stream.total_out != 2*uncomprLen + comprLen/2) {
        fprintf(stderr, "bad large ll2m_ifl: %ld\n", d_stream.total_out);
        exit(1);
    } else {
        printf("large_inflate(): OK\n");
    }
}


void test_flush(compr, comprLen)
    Byte *compr;
    uLong *comprLen;
{
    ll2m_stream c_stream; 
    int err;
    uInt len = (uInt)strlen(hello)+1;

    c_stream.zalloc = zalloc;
    c_stream.zfree = zfree;
    c_stream.opaque = (voidpf)0;

    err = deflateInit(&c_stream, Z_DEFAULT_COMPRESSION);
    CHECK_ERR(err, "deflateInit");

    c_stream.next_in  = (z_const unsigned char *)hello;
    c_stream.next_out = compr;
    c_stream.avail_in = 3;
    c_stream.avail_out = (uInt)*comprLen;
    err = ll2m_dfl(&c_stream, Z_FULL_FLUSH);
    CHECK_ERR(err, "ll2m_dfl");

    compr[3]++; 
    c_stream.avail_in = len - 3;

    err = ll2m_dfl(&c_stream, Z_FINISH);
    if (err != Z_STREAM_END) {
        CHECK_ERR(err, "ll2m_dfl");
    }
    err = ll2m_dfl_end(&c_stream);
    CHECK_ERR(err, "ll2m_dfl_end");

    *comprLen = c_stream.total_out;
}


void test_sync(compr, comprLen, ll2m_unc, uncomprLen)
    Byte *compr, *ll2m_unc;
    uLong comprLen, uncomprLen;
{
    int err;
    ll2m_stream d_stream; 

    strcpy((char*)ll2m_unc, "garbage");

    d_stream.zalloc = zalloc;
    d_stream.zfree = zfree;
    d_stream.opaque = (voidpf)0;

    d_stream.next_in  = compr;
    d_stream.avail_in = 2; 

    err = inflateInit(&d_stream);
    CHECK_ERR(err, "inflateInit");

    d_stream.next_out = ll2m_unc;
    d_stream.avail_out = (uInt)uncomprLen;

    err = ll2m_ifl(&d_stream, Z_NO_FLUSH);
    CHECK_ERR(err, "ll2m_ifl");

    d_stream.avail_in = (uInt)comprLen-2;   
    err = inflateSync(&d_stream);           
    CHECK_ERR(err, "inflateSync");

    err = ll2m_ifl(&d_stream, Z_FINISH);
    if (err != Z_DATA_ERROR) {
        fprintf(stderr, "ll2m_ifl should report DATA_ERROR\n");
        
        exit(1);
    }
    err = ll2m_ifl_end(&d_stream);
    CHECK_ERR(err, "ll2m_ifl_end");

    printf("after inflateSync(): hel%s\n", (char *)ll2m_unc);
}


void test_dict_deflate(compr, comprLen)
    Byte *compr;
    uLong comprLen;
{
    ll2m_stream c_stream; 
    int err;

    c_stream.zalloc = zalloc;
    c_stream.zfree = zfree;
    c_stream.opaque = (voidpf)0;

    err = deflateInit(&c_stream, Z_BEST_COMPRESSION);
    CHECK_ERR(err, "deflateInit");

    err = deflateSetDictionary(&c_stream,
                (const Bytef*)dictionary, (int)sizeof(dictionary));
    CHECK_ERR(err, "deflateSetDictionary");

    dictId = c_stream.adler;
    c_stream.next_out = compr;
    c_stream.avail_out = (uInt)comprLen;

    c_stream.next_in = (z_const unsigned char *)hello;
    c_stream.avail_in = (uInt)strlen(hello)+1;

    err = ll2m_dfl(&c_stream, Z_FINISH);
    if (err != Z_STREAM_END) {
        fprintf(stderr, "ll2m_dfl should report Z_STREAM_END\n");
        exit(1);
    }
    err = ll2m_dfl_end(&c_stream);
    CHECK_ERR(err, "ll2m_dfl_end");
}


void test_dict_inflate(compr, comprLen, ll2m_unc, uncomprLen)
    Byte *compr, *ll2m_unc;
    uLong comprLen, uncomprLen;
{
    int err;
    ll2m_stream d_stream; 

    strcpy((char*)ll2m_unc, "garbage");

    d_stream.zalloc = zalloc;
    d_stream.zfree = zfree;
    d_stream.opaque = (voidpf)0;

    d_stream.next_in  = compr;
    d_stream.avail_in = (uInt)comprLen;

    err = inflateInit(&d_stream);
    CHECK_ERR(err, "inflateInit");

    d_stream.next_out = ll2m_unc;
    d_stream.avail_out = (uInt)uncomprLen;

    for (;;) {
        err = ll2m_ifl(&d_stream, Z_NO_FLUSH);
        if (err == Z_STREAM_END) break;
        if (err == Z_NEED_DICT) {
            if (d_stream.adler != dictId) {
                fprintf(stderr, "unexpected dictionary");
                exit(1);
            }
            err = inflateSetDictionary(&d_stream, (const Bytef*)dictionary,
                                       (int)sizeof(dictionary));
        }
        CHECK_ERR(err, "ll2m_ifl with dict");
    }

    err = ll2m_ifl_end(&d_stream);
    CHECK_ERR(err, "ll2m_ifl_end");

    if (strcmp((char*)ll2m_unc, hello)) {
        fprintf(stderr, "bad ll2m_ifl with dict\n");
        exit(1);
    } else {
        printf("ll2m_ifl with dictionary: %s\n", (char *)ll2m_unc);
    }
}



int main(argc, argv)
    int argc;
    char *argv[];
{
    Byte *compr, *ll2m_unc;
    uLong comprLen = 10000*sizeof(int); 
    uLong uncomprLen = comprLen;
    static const char* myVersion = LL2M_ZVER_MACRO;

    if (ll2m_zver_fn()[0] != myVersion[0]) {
        fprintf(stderr, "incompatible ll2m_zlb version\n");
        exit(1);

    } else if (strcmp(ll2m_zver_fn(), LL2M_ZVER_MACRO) != 0) {
        fprintf(stderr, "warning: different ll2m_zlb version\n");
    }

    printf("ll2m_zlb version %s = 0x%04x, compile flags = 0x%lx\n",
            LL2M_ZVER_MACRO, ll2m_lib_VERNUM, ll2m_libCompileFlags());

    compr    = (Byte*)calloc((uInt)comprLen, 1);
    ll2m_unc  = (Byte*)calloc((uInt)uncomprLen, 1);
    
    if (compr == Z_NULL || ll2m_unc == Z_NULL) {
        printf("out of memory\n");
        exit(1);
    }

#ifdef Z_SOLO
    (void)argc;
    (void)argv;
#else
    test_compress(compr, comprLen, ll2m_unc, uncomprLen);

    test_gzio((argc > 1 ? argv[1] : TESTFILE),
              ll2m_unc, uncomprLen);
#endif

    test_deflate(compr, comprLen);
    test_inflate(compr, comprLen, ll2m_unc, uncomprLen);

    test_large_deflate(compr, comprLen, ll2m_unc, uncomprLen);
    test_large_inflate(compr, comprLen, ll2m_unc, uncomprLen);

    test_flush(compr, &comprLen);
    test_sync(compr, comprLen, ll2m_unc, uncomprLen);
    comprLen = uncomprLen;

    test_dict_deflate(compr, comprLen);
    test_dict_inflate(compr, comprLen, ll2m_unc, uncomprLen);

    free(compr);
    free(ll2m_unc);

    return 0;
}
