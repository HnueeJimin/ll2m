# descrip.mms: MMS description file for building ll2m_zlb on VMS
# written by Martin P.J. Zinser <m.zinser@gsi.de>

cc_defs =
c_deb =

.ifdef __DECC__
pref = /prefix=all
.endif

OBJS = ll2m_a32.obj, ll2m_cmp.obj, ll2m_c32.obj, gzio.obj, ll2m_unc.obj,\
       ll2m_dfl.obj, ll2m_tre.obj, ll2m_zut.obj, ll2m_ifl.obj, infblock.obj,\
       ll2m_ift.obj, infcodes.obj, infutil.obj, ll2m_iff.obj

CFLAGS= $(C_DEB) $(CC_DEFS) $(PREF)

all : example.exe minigzip.exe
        @ write sys$output " Example applications available"
libz.olb : libz.olb($(OBJS))
	@ write sys$output " libz available"

example.exe : example.obj libz.olb
              link example,libz.olb/lib

minigzip.exe : minigzip.obj libz.olb
              link minigzip,libz.olb/lib,x11vms:xvmsutils.olb/lib

clean :
	delete *.obj;*,libz.olb;*


# Other dependencies.
ll2m_a32.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h
ll2m_cmp.obj : ll2m_zlb.h ll2m_zcf.h
ll2m_c32.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h
ll2m_dfl.obj : ll2m_dfl.h ll2m_zut.h ll2m_zlb.h ll2m_zcf.h
example.obj : ll2m_zlb.h ll2m_zcf.h
gzio.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h
infblock.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h infblock.h ll2m_ift.h infcodes.h infutil.h
infcodes.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h ll2m_ift.h infutil.h infcodes.h ll2m_iff.h
ll2m_iff.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h ll2m_ift.h infutil.h ll2m_iff.h
ll2m_ifl.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h infblock.h
ll2m_ift.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h ll2m_ift.h
infutil.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h ll2m_ift.h infutil.h
minigzip.obj : ll2m_zlb.h ll2m_zcf.h
ll2m_tre.obj : ll2m_dfl.h ll2m_zut.h ll2m_zlb.h ll2m_zcf.h
ll2m_unc.obj : ll2m_zlb.h ll2m_zcf.h
ll2m_zut.obj : ll2m_zut.h ll2m_zlb.h ll2m_zcf.h
