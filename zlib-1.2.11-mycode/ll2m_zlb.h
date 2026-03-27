

#ifndef ll2m_lib_H
#define ll2m_lib_H

#include "ll2m_zcf.h"

#ifdef __cplusplus
extern "C" {
#endif

#define LL2M_ZVER_MACRO "1.2.11"
#define ll2m_lib_VERNUM 0x12b0
#define ll2m_lib_VER_MAJOR 1
#define ll2m_lib_VER_MINOR 2
#define ll2m_lib_VER_REVISION 11
#define ll2m_lib_VER_SUBREVISION 0



typedef voidpf (*alloc_func) OF((voidpf opaque, uInt items, uInt size));
typedef void   (*free_func)  OF((voidpf opaque, voidpf address));

struct ll2m_istate;

typedef struct z_stream_s {
    z_const Bytef *next_in;     
    uInt     avail_in;  
    uLong    total_in;  

    Bytef    *next_out; 
    uInt     avail_out; 
    uLong    total_out; 

    z_const char *msg;  
    struct ll2m_istate LL2M_FAR *state; 

    alloc_func zalloc;  
    free_func  zfree;   
    voidpf     opaque;  

    int     data_type;  
    uLong   adler;      
    uLong   reserved;   
} ll2m_stream;

typedef ll2m_stream LL2M_FAR *ll2m_streamp;


typedef struct gz_header_s {
    int     text;       
    uLong   time;       
    int     xflags;     
    int     os;         
    Bytef   *extra;     
    uInt    extra_len;  
    uInt    extra_max;  
    Bytef   *name;      
    uInt    name_max;   
    Bytef   *comment;   
    uInt    comm_max;   
    int     hcrc;       
    int     done;       
} ll2m_gzh;

typedef ll2m_gzh LL2M_FAR *gz_headerp;



                        

#define Z_NO_FLUSH      0
#define Z_PARTIAL_FLUSH 1
#define Z_SYNC_FLUSH    2
#define Z_FULL_FLUSH    3
#define Z_FINISH        4
#define Z_BLOCK         5
#define Z_TREES         6


#define Z_OK            0
#define Z_STREAM_END    1
#define Z_NEED_DICT     2
#define Z_ERRNO        (-1)
#define Z_STREAM_ERROR (-2)
#define Z_DATA_ERROR   (-3)
#define Z_MEM_ERROR    (-4)
#define Z_BUF_ERROR    (-5)
#define Z_VERSION_ERROR (-6)


#define Z_NO_COMPRESSION         0
#define Z_BEST_SPEED             1
#define Z_BEST_COMPRESSION       9
#define Z_DEFAULT_COMPRESSION  (-1)


#define Z_FILTERED            1
#define Z_HUFFMAN_ONLY        2
#define Z_RLE                 3
#define Z_FIXED               4
#define Z_DEFAULT_STRATEGY    0


#define Z_BINARY   0
#define Z_TEXT     1
#define Z_ASCII    Z_TEXT   
#define Z_UNKNOWN  2


#define Z_DEFLATED   8


#define Z_NULL  0  

#define ll2m_lib_version ll2m_zver_fn()



                        

LL2M_EXT const char * LL2M_EXP ll2m_zver_fn OF((void));





LL2M_EXT int LL2M_EXP ll2m_dfl OF((ll2m_streamp strm, int flush));



LL2M_EXT int LL2M_EXP ll2m_dfl_end OF((ll2m_streamp strm));






LL2M_EXT int LL2M_EXP ll2m_ifl OF((ll2m_streamp strm, int flush));



LL2M_EXT int LL2M_EXP ll2m_ifl_end OF((ll2m_streamp strm));



                        





LL2M_EXT int LL2M_EXP deflateSetDictionary OF((ll2m_streamp strm,
                                             const Bytef *dictionary,
                                             uInt  dictLength));


LL2M_EXT int LL2M_EXP deflateGetDictionary OF((ll2m_streamp strm,
                                             Bytef *dictionary,
                                             uInt  *dictLength));


LL2M_EXT int LL2M_EXP deflateCopy OF((ll2m_streamp dest,
                                    ll2m_streamp source));


LL2M_EXT int LL2M_EXP deflateReset OF((ll2m_streamp strm));


LL2M_EXT int LL2M_EXP deflateParams OF((ll2m_streamp strm,
                                      int level,
                                      int strategy));


LL2M_EXT int LL2M_EXP deflateTune OF((ll2m_streamp strm,
                                    int good_length,
                                    int max_lazy,
                                    int nice_length,
                                    int max_chain));


LL2M_EXT uLong LL2M_EXP deflateBound OF((ll2m_streamp strm,
                                       uLong sourceLen));


LL2M_EXT int LL2M_EXP deflatePending OF((ll2m_streamp strm,
                                       unsigned *pending,
                                       int *bits));


LL2M_EXT int LL2M_EXP deflatePrime OF((ll2m_streamp strm,
                                     int bits,
                                     int value));


LL2M_EXT int LL2M_EXP deflateSetHeader OF((ll2m_streamp strm,
                                         gz_headerp head));




LL2M_EXT int LL2M_EXP inflateSetDictionary OF((ll2m_streamp strm,
                                             const Bytef *dictionary,
                                             uInt  dictLength));


LL2M_EXT int LL2M_EXP inflateGetDictionary OF((ll2m_streamp strm,
                                             Bytef *dictionary,
                                             uInt  *dictLength));


LL2M_EXT int LL2M_EXP inflateSync OF((ll2m_streamp strm));


LL2M_EXT int LL2M_EXP inflateCopy OF((ll2m_streamp dest,
                                    ll2m_streamp source));


LL2M_EXT int LL2M_EXP inflateReset OF((ll2m_streamp strm));


LL2M_EXT int LL2M_EXP inflateReset2 OF((ll2m_streamp strm,
                                      int windowBits));


LL2M_EXT int LL2M_EXP inflatePrime OF((ll2m_streamp strm,
                                     int bits,
                                     int value));


LL2M_EXT long LL2M_EXP inflateMark OF((ll2m_streamp strm));


LL2M_EXT int LL2M_EXP inflateGetHeader OF((ll2m_streamp strm,
                                         gz_headerp head));




typedef unsigned (*in_func) OF((void LL2M_FAR *,
                                z_const unsigned char LL2M_FAR * LL2M_FAR *));
typedef int (*out_func) OF((void LL2M_FAR *, unsigned char LL2M_FAR *, unsigned));

LL2M_EXT int LL2M_EXP inflateBack OF((ll2m_streamp strm,
                                    in_func in, void LL2M_FAR *in_desc,
                                    out_func out, void LL2M_FAR *out_desc));


LL2M_EXT int LL2M_EXP inflateBackEnd OF((ll2m_streamp strm));


LL2M_EXT uLong LL2M_EXP ll2m_libCompileFlags OF((void));


#ifndef Z_SOLO

                        



LL2M_EXT int LL2M_EXP ll2m_cmp OF((Bytef *dest,   uLongf *destLen,
                                 const Bytef *source, uLong sourceLen));


LL2M_EXT int LL2M_EXP compress2 OF((Bytef *dest,   uLongf *destLen,
                                  const Bytef *source, uLong sourceLen,
                                  int level));


LL2M_EXT uLong LL2M_EXP compressBound OF((uLong sourceLen));


LL2M_EXT int LL2M_EXP uncompress OF((Bytef *dest,   uLongf *destLen,
                                   const Bytef *source, uLong sourceLen));


LL2M_EXT int LL2M_EXP uncompress2 OF((Bytef *dest,   uLongf *destLen,
                                    const Bytef *source, uLong *sourceLen));


                        



typedef struct gzFile_s *gzFile;    



LL2M_EXT gzFile LL2M_EXP gzdopen OF((int fd, const char *mode));


LL2M_EXT int LL2M_EXP gzbuffer OF((gzFile file, unsigned size));


LL2M_EXT int LL2M_EXP gzsetparams OF((gzFile file, int level, int strategy));


LL2M_EXT int LL2M_EXP ll2m_gzr OF((gzFile file, voidp buf, unsigned len));


LL2M_EXT z_size_t LL2M_EXP gzfread OF((voidp buf, z_size_t size, z_size_t nitems,
                                     gzFile file));


LL2M_EXT int LL2M_EXP ll2m_gzw OF((gzFile file,
                                voidpc buf, unsigned len));


LL2M_EXT z_size_t LL2M_EXP gzfwrite OF((voidpc buf, z_size_t size,
                                      z_size_t nitems, gzFile file));


LL2M_EXT int ZEXPORTVA gzprintf Z_ARG((gzFile file, const char *format, ...));


LL2M_EXT int LL2M_EXP gzputs OF((gzFile file, const char *s));


LL2M_EXT char * LL2M_EXP gzgets OF((gzFile file, char *buf, int len));


LL2M_EXT int LL2M_EXP gzputc OF((gzFile file, int c));


LL2M_EXT int LL2M_EXP gzgetc OF((gzFile file));


LL2M_EXT int LL2M_EXP gzungetc OF((int c, gzFile file));


LL2M_EXT int LL2M_EXP gzflush OF((gzFile file, int flush));




LL2M_EXT int LL2M_EXP    gzrewind OF((gzFile file));






LL2M_EXT int LL2M_EXP gzeof OF((gzFile file));


LL2M_EXT int LL2M_EXP gzdirect OF((gzFile file));


LL2M_EXT int LL2M_EXP    ll2m_gzc OF((gzFile file));


LL2M_EXT int LL2M_EXP gzclose_r OF((gzFile file));
LL2M_EXT int LL2M_EXP gzclose_w OF((gzFile file));


LL2M_EXT const char * LL2M_EXP gzerror OF((gzFile file, int *errnum));


LL2M_EXT void LL2M_EXP gzclearerr OF((gzFile file));


#endif 

                        



LL2M_EXT uLong LL2M_EXP ll2m_a32 OF((uLong adler, const Bytef *buf, uInt len));


LL2M_EXT uLong LL2M_EXP adler32_z OF((uLong adler, const Bytef *buf,
                                    z_size_t len));




LL2M_EXT uLong LL2M_EXP ll2m_c32   OF((uLong crc, const Bytef *buf, uInt len));


LL2M_EXT uLong LL2M_EXP crc32_z OF((uLong adler, const Bytef *buf,
                                  z_size_t len));





                        


LL2M_EXT int LL2M_EXP ll2m_dfl_init OF((ll2m_streamp strm, int level,
                                     const char *version, int stream_size));
LL2M_EXT int LL2M_EXP ll2m_ifl_init OF((ll2m_streamp strm,
                                     const char *version, int stream_size));
LL2M_EXT int LL2M_EXP ll2m_dfl_init2 OF((ll2m_streamp strm, int  level, int  method,
                                      int windowBits, int memLevel,
                                      int strategy, const char *version,
                                      int stream_size));
LL2M_EXT int LL2M_EXP ll2m_ifl_init2 OF((ll2m_streamp strm, int  windowBits,
                                      const char *version, int stream_size));
LL2M_EXT int LL2M_EXP inflateBackInit_ OF((ll2m_streamp strm, int windowBits,
                                         unsigned char LL2M_FAR *window,
                                         const char *version,
                                         int stream_size));
#ifdef Z_PREFIX_SET
#  define z_deflateInit(strm, level) \
          ll2m_dfl_init((strm), (level), LL2M_ZVER_MACRO, (int)sizeof(ll2m_stream))
#  define z_inflateInit(strm) \
          ll2m_ifl_init((strm), LL2M_ZVER_MACRO, (int)sizeof(ll2m_stream))
#  define z_deflateInit2(strm, level, method, windowBits, memLevel, strategy) \
          ll2m_dfl_init2((strm),(level),(method),(windowBits),(memLevel),\
                        (strategy), LL2M_ZVER_MACRO, (int)sizeof(ll2m_stream))
#  define z_inflateInit2(strm, windowBits) \
          ll2m_ifl_init2((strm), (windowBits), LL2M_ZVER_MACRO, \
                        (int)sizeof(ll2m_stream))
#  define z_inflateBackInit(strm, windowBits, window) \
          inflateBackInit_((strm), (windowBits), (window), \
                           LL2M_ZVER_MACRO, (int)sizeof(ll2m_stream))
#else
#  define deflateInit(strm, level) \
          ll2m_dfl_init((strm), (level), LL2M_ZVER_MACRO, (int)sizeof(ll2m_stream))
#  define inflateInit(strm) \
          ll2m_ifl_init((strm), LL2M_ZVER_MACRO, (int)sizeof(ll2m_stream))
#  define deflateInit2(strm, level, method, windowBits, memLevel, strategy) \
          ll2m_dfl_init2((strm),(level),(method),(windowBits),(memLevel),\
                        (strategy), LL2M_ZVER_MACRO, (int)sizeof(ll2m_stream))
#  define inflateInit2(strm, windowBits) \
          ll2m_ifl_init2((strm), (windowBits), LL2M_ZVER_MACRO, \
                        (int)sizeof(ll2m_stream))
#  define inflateBackInit(strm, windowBits, window) \
          inflateBackInit_((strm), (windowBits), (window), \
                           LL2M_ZVER_MACRO, (int)sizeof(ll2m_stream))
#endif

#ifndef Z_SOLO


struct gzFile_s {
    unsigned have;
    unsigned char *next;
    z_off64_t pos;
};
LL2M_EXT int LL2M_EXP gzgetc_ OF((gzFile file));  
#ifdef Z_PREFIX_SET
#  undef z_gzgetc
#  define z_gzgetc(g) \
          ((g)->have ? ((g)->have--, (g)->pos++, *((g)->next)++) : (gzgetc)(g))
#else
#  define gzgetc(g) \
          ((g)->have ? ((g)->have--, (g)->pos++, *((g)->next)++) : (gzgetc)(g))
#endif


#ifdef Z_LARGE64
   LL2M_EXT gzFile LL2M_EXP gzopen64 OF((const char *, const char *));
   LL2M_EXT z_off64_t LL2M_EXP gzseek64 OF((gzFile, z_off64_t, int));
   LL2M_EXT z_off64_t LL2M_EXP gztell64 OF((gzFile));
   LL2M_EXT z_off64_t LL2M_EXP gzoffset64 OF((gzFile));
   LL2M_EXT uLong LL2M_EXP adler32_combine64 OF((uLong, uLong, z_off64_t));
   LL2M_EXT uLong LL2M_EXP crc32_combine64 OF((uLong, uLong, z_off64_t));
#endif

#if !defined(ll2m_lib_INTERNAL) && defined(Z_WANT64)
#  ifdef Z_PREFIX_SET
#    define z_gzopen z_gzopen64
#    define z_gzseek z_gzseek64
#    define z_gztell z_gztell64
#    define z_gzoffset z_gzoffset64
#    define z_adler32_combine z_adler32_combine64
#    define z_crc32_combine z_crc32_combine64
#  else
#    define gzopen gzopen64
#    define gzseek gzseek64
#    define gztell gztell64
#    define gzoffset gzoffset64
#    define adler32_combine adler32_combine64
#    define crc32_combine crc32_combine64
#  endif
#  ifndef Z_LARGE64
     LL2M_EXT gzFile LL2M_EXP gzopen64 OF((const char *, const char *));
     LL2M_EXT z_off_t LL2M_EXP gzseek64 OF((gzFile, z_off_t, int));
     LL2M_EXT z_off_t LL2M_EXP gztell64 OF((gzFile));
     LL2M_EXT z_off_t LL2M_EXP gzoffset64 OF((gzFile));
     LL2M_EXT uLong LL2M_EXP adler32_combine64 OF((uLong, uLong, z_off_t));
     LL2M_EXT uLong LL2M_EXP crc32_combine64 OF((uLong, uLong, z_off_t));
#  endif
#else
   LL2M_EXT gzFile LL2M_EXP gzopen OF((const char *, const char *));
   LL2M_EXT z_off_t LL2M_EXP gzseek OF((gzFile, z_off_t, int));
   LL2M_EXT z_off_t LL2M_EXP gztell OF((gzFile));
   LL2M_EXT z_off_t LL2M_EXP gzoffset OF((gzFile));
   LL2M_EXT uLong LL2M_EXP adler32_combine OF((uLong, uLong, z_off_t));
   LL2M_EXT uLong LL2M_EXP crc32_combine OF((uLong, uLong, z_off_t));
#endif

#else 

   LL2M_EXT uLong LL2M_EXP adler32_combine OF((uLong, uLong, z_off_t));
   LL2M_EXT uLong LL2M_EXP crc32_combine OF((uLong, uLong, z_off_t));

#endif 


LL2M_EXT const char   * LL2M_EXP ll2m_err_fn           OF((int));
LL2M_EXT int            LL2M_EXP inflateSyncPoint OF((ll2m_streamp));
LL2M_EXT const z_crc_t LL2M_FAR * LL2M_EXP get_crc_table    OF((void));
LL2M_EXT int            LL2M_EXP inflateUndermine OF((ll2m_streamp, int));
LL2M_EXT int            LL2M_EXP inflateValidate OF((ll2m_streamp, int));
LL2M_EXT unsigned long  LL2M_EXP inflateCodesUsed OF ((ll2m_streamp));
LL2M_EXT int            LL2M_EXP inflateResetKeep OF((ll2m_streamp));
LL2M_EXT int            LL2M_EXP deflateResetKeep OF((ll2m_streamp));
#if (defined(_WIN32) || defined(__CYGWIN__)) && !defined(Z_SOLO)
LL2M_EXT gzFile         LL2M_EXP gzopen_w OF((const wchar_t *path,
                                            const char *mode));
#endif
#if defined(STDC) || defined(Z_HAVE_STDARG_H)
#  ifndef Z_SOLO
LL2M_EXT int            ZEXPORTVA gzvprintf Z_ARG((gzFile file,
                                                  const char *format,
                                                  va_list va));
#  endif
#endif

#ifdef __cplusplus
}
#endif

#endif 
