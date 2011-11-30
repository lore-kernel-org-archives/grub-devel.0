Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RW7ou-0007Dd-6A
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2011 09:41:04 -0500
Received: from eggs.gnu.org ([140.186.70.92]:50359)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <einatbauman@yahoo.com>) id 1RVqE3-0000VC-FA
	for grub-devel@gnu.org; Wed, 30 Nov 2011 14:53:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <einatbauman@yahoo.com>) id 1RVqDw-0003Or-BU
	for grub-devel@gnu.org; Wed, 30 Nov 2011 14:53:51 -0500
Received: from nm4.bullet.mail.sp2.yahoo.com ([98.139.91.74]:25846)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <einatbauman@yahoo.com>) id 1RVqDv-0003Of-5x
	for grub-devel@gnu.org; Wed, 30 Nov 2011 14:53:44 -0500
Received: from [98.139.91.66] by nm4.bullet.mail.sp2.yahoo.com with NNFMP;
	30 Nov 2011 19:53:41 -0000
Received: from [98.139.91.38] by tm6.bullet.mail.sp2.yahoo.com with NNFMP;
	30 Nov 2011 19:53:40 -0000
Received: from [127.0.0.1] by omp1038.mail.sp2.yahoo.com with NNFMP;
	30 Nov 2011 19:53:40 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 970547.12004.bm@omp1038.mail.sp2.yahoo.com
Received: (qmail 36576 invoked by uid 60001); 30 Nov 2011 19:53:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1322682820; bh=kEr2ZcV5l7juKhMqlBGyYdqQoc+nwE8wLExdDRrNEkc=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=ywBMKGFB/J+hca2kWGtiy7cxQKjBXJEDnyVb79k14X7OSON3SXe6JC+xdSmi1pqQQj+xd0hz9vNGsy/VHQ8Xc88zqwnHRQLJJ5mwyMnuh4hUjozDwCKorVCnJhm8fJ7/ed0i/RkT7eHP86u5Q8PGARdLfy4v0Bp9luDcfLRL5Lo=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=uaV1rAoYkeZ1Iqiq/Y3qNulHFlvnOxuFjushIIYnWGdyIuKC2W8JZTDXVaFAImjyfzg+JfTYLlVt9eaiBoIdTg16BV6qMnL4dYldASH04XkPu58ysHjUbgmkoBlgIyGdARrSgbbD6CgdNFWZ4tCUZTHmVIavM1arthuVSBewNxo=;
X-YMail-OSG: AMYSjf8VM1kQghOi5GIxxR8ju6dMLKNOombzLf8FuCXfs36
	KewTybN5AetqfP1hv4DXjFSvV3VjfgfbbkSFmUIB94piD9t0ML_GYKt5JAkL
	VSArwtlddMe5phZt3LmoZu.SqA.Bha2d7ntyxilJ6mg7qagKuripb3EhzRFt
	uxL_sakEIeVnJaiUzwhuf5LXEn2hVjJkphrwpa3LMBHDq7HFGRTPtV6FKo1V
	C6Sb8k6M23wQcknO9ASFDgX6xwS2Ae1IhzYIo6MFvDXAVLzc6_NMG7jDP4gl
	fmFEg45gmRyTj5x6oO3BlfcMvevyfJxFM6XZ1gxFlU4SJkXYy.0ttjhojuJ4
	gc1LJBUyjgyCocKDKN.ySeAxxZYUWlgo.Cw2gLFudHAJUYKjU6u.Re1irOLJ
	8QLJxQY52Mck2Mb6fQ_PD77MBraaK8X4obdW6t68w5uHUSXjNpkxCNxWPoHu
	iQ7qnUt06WBWhFt932x3BmOoQ9iUrCnZnnLL86PtNN73THPwJYk.Bue8D_vY
	156ClSbMMvnP_jbPQlYJclsSLB9lJ6xXmv9qVDLsPMh1qlTU0FZ6_ajUo3Dj
	jPDBXmbRv_qjKNHQVR8Yybvof.mWqbpo.7MRk.kfXhtrx.dFUsxzs
Received: from [69.198.166.6] by web113319.mail.gq1.yahoo.com via HTTP;
	Wed, 30 Nov 2011 11:53:40 PST
X-Mailer: YahooMailWebService/0.8.115.331698
References: <1322680956.64425.YahooMailNeo@web113315.mail.gq1.yahoo.com>
	<1322681061.54872.YahooMailNeo@web113301.mail.gq1.yahoo.com>
	<1322682315.99288.YahooMailNeo@web113310.mail.gq1.yahoo.com>
Message-ID: <1322682820.26536.YahooMailNeo@web113319.mail.gq1.yahoo.com>
Date: Wed, 30 Nov 2011 11:53:40 -0800 (PST)
From: Einat Bauman <einatbauman@yahoo.com>
Subject: Ubuntu - GNU GRUB - question
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
In-Reply-To: <1322682315.99288.YahooMailNeo@web113310.mail.gq1.yahoo.com>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="644447804-1747679847-1322682820=:26536"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.74
X-Mailman-Approved-At: Thu, 01 Dec 2011 09:41:01 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Nov 2011 19:53:57 -0000

--644447804-1747679847-1322682820=:26536
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,=0A=0AMy name is Einat, and I am applications engineer in the Silicon Va=
lley. I have Ubuntu - GNU GRUB error, that I would be very very happy, if y=
ou may help me with. I am using GNU GRUB 0.97 in OS Ubuntu 10.04 LTS, and I=
 got an error when I was in a process of building a boot loader stage 1. Th=
e =E2=80=9C./configure=E2=80=9D =0Acommand failed with the error: =E2=80=9C=
C compiler cannot create executables=0A=E2=80=9D. The config.log file conte=
nt indicate that =E2=80=9C/usr/bin/ld: cannot find -lgcc=0A=E2=80=9D and th=
at =E2=80=9Cconfigure: failed program was:=0A| /* confdefs.h.  */=E2=80=9D=
=0A=0AI installed multiple tools / SW including:=0A- GCC 4:4.4.3-1ubuntu1 (=
GNC Complier).=0A- Automake 1:1.11.1-1 (tool for generating GNUS standards =
compliant makefiles).=0A- binutils 2.20.1-3 ubuntu7.1 (GNU Assembler, Linke=
r and binary Utilities).=0A- aoutoconf 2.65-3 ubuntu1 (automatic configure =
script builder).=0A- texinfo 4.13a.dfsg.1-5ubuntu1 (documentation system fo=
r an on-line information and printed output).=C2=A0=C2=A0=C2=A0 =C2=A0=C2=
=A0=C2=A0   =0A=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 I i=
ssued the following steps:=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 ftp://alpha.gnu.org/gnu/grub/grub-0.97.tar.gz (grab t=
he GRUB 0.97 from the web)=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 zcat grub-0.97.tar.gz | tar xv=0A(unbundle GRUB)=0A=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cd grub-=
0.97 =0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
./configure=0A=0A=0A***************Command line in Ubuntu OS: *************=
******************=0Aeinatbauman@einatbauman-laptop:~/grub-0.97$ ./configur=
e =0Achecking for a BSD-compatible install... /usr/bin/install -c =0Achecki=
ng whether build environment is sane... yes =0Achecking for gawk... gawk =
=0Achecking whether make sets $(MAKE)... yes =0Achecking build system type.=
.. x86_64-unknown-linux-gnu =0Achecking host system type... x86_64-unknown-=
linux-gnu =0Achecking whether to enable maintainer-specific portions of Mak=
efiles... no =0Achecking for gcc... gcc =0Achecking for gcc... (cached) gcc=
 =0Achecking for C compiler default output file name... configure: error: C=
 compiler cannot create executables =0ASee `config.log' for more details. =
=0A************************config.log file content: ***********************=
**=0A********************=0A=0AThis file contains any messages produced by =
compilers while =0Arunning configure, to aid debugging if configure makes a=
 mistake. =0A=0AIt was created by GRUB configure 0.97, which was =0Agenerat=
ed by GNU Autoconf 2.59.  Invocation command line was =0A=0A$ ./configure =
=0A=0A## --------- ## =0A## Platform. ## =0A## --------- ## =0A=0Ahostname =
=3D einatbauman-laptop =0Auname -m =3D x86_64 =0Auname -r =3D 2.6.32-33-gen=
eric =0Auname -s =3D Linux =0Auname -v =3D #70-Ubuntu SMP Thu Jul 7 21:13:5=
2 UTC 2011 =0A=0A/usr/bin/uname -p =3D unknown =0A/bin/uname -X     =3D unk=
nown =0A=0A/bin/arch              =3D unknown =0A/usr/bin/arch -k       =3D=
 unknown =0A/usr/convex/getsysinfo =3D unknown =0Ahostinfo               =
=3D unknown =0A/bin/machine           =3D unknown =0A/usr/bin/oslevel      =
 =3D unknown =0A/bin/universe          =3D unknown =0A=0APATH: /usr/local/s=
bin =0APATH: /usr/local/bin =0APATH: /usr/sbin =0APATH: /usr/bin =0APATH: /=
sbin =0APATH: /bin =0APATH: /usr/games =0A=0A=0A## ----------- ## =0A## Cor=
e tests. ## =0A## ----------- ## =0A=0Aconfigure:1434: checking for a BSD-c=
ompatible install =0Aconfigure:1489: result: /usr/bin/install -c =0Aconfigu=
re:1500: checking whether build environment is sane =0Aconfigure:1543: resu=
lt: yes =0Aconfigure:1608: checking for gawk =0Aconfigure:1624: found /usr/=
bin/gawk =0Aconfigure:1634: result: gawk =0Aconfigure:1644: checking whethe=
r make sets $(MAKE) =0Aconfigure:1664: result: yes =0Aconfigure:1839: check=
ing build system type =0Aconfigure:1857: result: x86_64-unknown-linux-gnu =
=0Aconfigure:1865: checking host system type =0Aconfigure:1879: result: x86=
_64-unknown-linux-gnu =0Aconfigure:1903: checking whether to enable maintai=
ner-specific portions of Makefiles =0Aconfigure:1912: result: no =0Aconfigu=
re:2028: checking for gcc =0Aconfigure:2044: found /usr/bin/gcc =0Aconfigur=
e:2054: result: gcc =0Aconfigure:2112: checking for gcc =0Aconfigure:2138: =
result: gcc =0Aconfigure:2382: checking for C compiler version =0Aconfigure=
:2385: gcc --version </dev/null >&5 =0Agcc (Ubuntu 4.4.3-4ubuntu5) 4.4.3 =
=0ACopyright (C) 2009 Free Software Foundation, Inc. =0AThis is free softwa=
re; see the source for copying conditions.  There is NO =0Awarranty; not ev=
en for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. =0A=0Aconfigure=
:2388: $? =3D 0 =0Aconfigure:2390: gcc -v </dev/null >&5 =0AUsing built-in =
specs. =0ATarget: x86_64-linux-gnu =0AConfigured with: ../src/configure -v =
--with-pkgversion=3D'Ubuntu 4.4.3-4ubuntu5' --with-bugurl=3Dfile:///usr/sha=
re/doc/gcc-4.4/README.Bugs --enable-languages=3Dc,c++,fortran,objc,obj-c++ =
--prefix=3D/usr --enable-shared --enable-multiarch --enable-linker-build-id=
 --with-system-zlib --libexecdir=3D/usr/lib --without-included-gettext --en=
able-threads=3Dposix --with-gxx-include-dir=3D/usr/include/c++/4.4 --progra=
m-suffix=3D-4.4 --enable-nls --enable-clocale=3Dgnu --enable-libstdcxx-debu=
g --enable-plugin --enable-objc-gc --disable-werror --with-arch-32=3Di486 -=
-with-tune=3Dgeneric --enable-checking=3Drelease --build=3Dx86_64-linux-gnu=
 --host=3Dx86_64-linux-gnu --target=3Dx86_64-linux-gnu =0AThread model: pos=
ix =0Agcc version 4.4.3 (Ubuntu 4.4.3-4ubuntu5) =0Aconfigure:2393: $? =3D 0=
 =0Aconfigure:2395: gcc -V </dev/null >&5 =0Agcc: '-V' option must have arg=
ument =0Aconfigure:2398: $? =3D 1 =0Aconfigure:2421: checking for C compile=
r default output file name =0Aconfigure:2424: gcc -m32    conftest.c  >&5 =
=0A/usr/bin/ld: skipping incompatible /usr/lib/gcc/x86_64-linux-gnu/4.4.3/l=
ibgcc.a when searching for -lgcc =0A/usr/bin/ld: skipping incompatible /usr=
/lib/gcc/x86_64-linux-gnu/4.4.3/libgcc.a when searching for -lgcc =0A/usr/b=
in/ld: cannot find -lgcc =0Acollect2: ld returned 1 exit status =0Aconfigur=
e:2427: $? =3D 1 =0Aconfigure: failed program was: =0A| /* confdefs.h.  */ =
=0A| =0A| #define PACKAGE_NAME "GRUB" =0A| #define PACKAGE_TARNAME "grub" =
=0A| #define PACKAGE_VERSION "0.97" =0A| #define PACKAGE_STRING "GRUB 0.97"=
 =0A| #define PACKAGE_BUGREPORT "bug-grub@gnu.org" =0A| #define PACKAGE "gr=
ub" =0A| #define VERSION "0.97" =0A| /* end confdefs.h.  */ =0A| =0A| int =
=0A| main () =0A| { =0A| =0A|   ; =0A|   return 0; =0A| } =0Aconfigure:2466=
: error: C compiler cannot create executables =0ASee `config.log' for more =
details. =0A=0A## ---------------- ## =0A## Cache variables. ## =0A## -----=
----------- ## =0A=0Aac_cv_build=3Dx86_64-unknown-linux-gnu =0Aac_cv_build_=
alias=3Dx86_64-unknown-linux-gnu =0Aac_cv_env_CC_set=3D =0Aac_cv_env_CC_val=
ue=3D =0Aac_cv_env_CFLAGS_set=3D =0Aac_cv_env_CFLAGS_value=3D =0Aac_cv_env_=
CPPFLAGS_set=3D =0Aac_cv_env_CPPFLAGS_value=3D =0Aac_cv_env_CPP_set=3D =0Aa=
c_cv_env_CPP_value=3D =0Aac_cv_env_LDFLAGS_set=3D =0Aac_cv_env_LDFLAGS_valu=
e=3D =0Aac_cv_env_build_alias_set=3D =0Aac_cv_env_build_alias_value=3D =0Aa=
c_cv_env_host_alias_set=3D =0Aac_cv_env_host_alias_value=3D =0Aac_cv_env_ta=
rget_alias_set=3D =0Aac_cv_env_target_alias_value=3D =0Aac_cv_host=3Dx86_64=
-unknown-linux-gnu =0Aac_cv_host_alias=3Dx86_64-unknown-linux-gnu =0Aac_cv_=
path_install=3D'/usr/bin/install -c' =0Aac_cv_prog_AWK=3Dgawk =0Aac_cv_prog=
_ac_ct_CC=3Dgcc =0Aac_cv_prog_make_make_set=3Dyes =0A=0A## ----------------=
- ## =0A## Output variables. ## =0A## ----------------- ## =0A=0AACLOCAL=3D=
'${SHELL} /home/einatbauman/grub-0.97/missing --run aclocal-1.9' =0AAMDEPBA=
CKSLASH=3D'' =0AAMDEP_FALSE=3D'' =0AAMDEP_TRUE=3D'' =0AAMTAR=3D'${SHELL} /h=
ome/einatbauman/grub-0.97/missing --run tar' =0AAUTOCONF=3D'${SHELL} /home/=
einatbauman/grub-0.97/missing --run autoconf' =0AAUTOHEADER=3D'${SHELL} /ho=
me/einatbauman/grub-0.97/missing --run autoheader' =0AAUTOMAKE=3D'${SHELL} =
/home/einatbauman/grub-0.97/missing --run automake-1.9' =0AAWK=3D'gawk' =0A=
BUILD_EXAMPLE_KERNEL_FALSE=3D'' =0ABUILD_EXAMPLE_KERNEL_TRUE=3D'' =0ACC=3D'=
gcc' =0ACCAS=3D'' =0ACCASFLAGS=3D'' =0ACCDEPMODE=3D'' =0ACFLAGS=3D'-m32 ' =
=0ACPP=3D'' =0ACPPFLAGS=3D'' =0ACYGPATH_W=3D'echo' =0ADEFS=3D'' =0ADEPDIR=
=3D'' =0ADISKLESS_SUPPORT_FALSE=3D'' =0ADISKLESS_SUPPORT_TRUE=3D'' =0AECHO_=
C=3D'' =0AECHO_N=3D'-n' =0AECHO_T=3D'' =0AEGREP=3D'' =0AEXEEXT=3D'' =0AFSYS=
_CFLAGS=3D'' =0AGRUB_CFLAGS=3D'' =0AGRUB_LIBS=3D'' =0AHERCULES_SUPPORT_FALS=
E=3D'' =0AHERCULES_SUPPORT_TRUE=3D'' =0AINSTALL_DATA=3D'${INSTALL} -m 644' =
=0AINSTALL_PROGRAM=3D'${INSTALL}' =0AINSTALL_SCRIPT=3D'${INSTALL}' =0AINSTA=
LL_STRIP_PROGRAM=3D'${SHELL} $(install_sh) -c -s' =0ALDFLAGS=3D'' =0ALIBOBJ=
S=3D'' =0ALIBS=3D'' =0ALTLIBOBJS=3D'' =0AMAINT=3D'#' =0AMAINTAINER_MODE_FAL=
SE=3D'' =0AMAINTAINER_MODE_TRUE=3D'#' =0AMAKEINFO=3D'${SHELL} /home/einatba=
uman/grub-0.97/missing --run makeinfo' =0ANETBOOT_DRIVERS=3D'' =0ANETBOOT_S=
UPPORT_FALSE=3D'' =0ANETBOOT_SUPPORT_TRUE=3D'' =0ANET_CFLAGS=3D'' =0ANET_EX=
TRAFLAGS=3D'' =0AOBJCOPY=3D'' =0AOBJEXT=3D'' =0APACKAGE=3D'grub' =0APACKAGE=
_BUGREPORT=3D'bug-grub@gnu.org' =0APACKAGE_NAME=3D'GRUB' =0APACKAGE_STRING=
=3D'GRUB 0.97' =0APACKAGE_TARNAME=3D'grub' =0APACKAGE_VERSION=3D'0.97' =0AP=
ATH_SEPARATOR=3D':' =0APERL=3D'' =0ARANLIB=3D'' =0ASERIAL_SPEED_SIMULATION_=
FALSE=3D'' =0ASERIAL_SPEED_SIMULATION_TRUE=3D'' =0ASERIAL_SUPPORT_FALSE=3D'=
' =0ASERIAL_SUPPORT_TRUE=3D'' =0ASET_MAKE=3D'' =0ASHELL=3D'/bin/bash' =0AST=
AGE1_CFLAGS=3D'' =0ASTAGE2_CFLAGS=3D'' =0ASTRIP=3D'' =0AVERSION=3D'0.97' =
=0Aac_ct_CC=3D'gcc' =0Aac_ct_OBJCOPY=3D'' =0Aac_ct_RANLIB=3D'' =0Aac_ct_STR=
IP=3D'' =0Aam__fastdepCC_FALSE=3D'' =0Aam__fastdepCC_TRUE=3D'' =0Aam__inclu=
de=3D'' =0Aam__leading_dot=3D'.' =0Aam__quote=3D'' =0Aam__tar=3D'${AMTAR} c=
hof - "$$tardir"' =0Aam__untar=3D'${AMTAR} xf -' =0Abindir=3D'${exec_prefix=
}/bin' =0Abuild=3D'x86_64-unknown-linux-gnu' =0Abuild_alias=3D'' =0Abuild_c=
pu=3D'x86_64' =0Abuild_os=3D'linux-gnu' =0Abuild_vendor=3D'unknown' =0Adata=
dir=3D'${prefix}/share' =0Aexec_prefix=3D'NONE' =0Ahost=3D'x86_64-unknown-l=
inux-gnu' =0Ahost_alias=3D'' =0Ahost_cpu=3D'x86_64' =0Ahost_os=3D'linux-gnu=
' =0Ahost_vendor=3D'unknown' =0Aincludedir=3D'${prefix}/include' =0Ainfodir=
=3D'${prefix}/info' =0Ainstall_sh=3D'/home/einatbauman/grub-0.97/install-sh=
' =0Alibdir=3D'${exec_prefix}/lib' =0Alibexecdir=3D'${exec_prefix}/libexec'=
 =0Alocalstatedir=3D'${prefix}/var' =0Amandir=3D'${prefix}/man' =0Amkdir_p=
=3D'mkdir -p --' =0Aoldincludedir=3D'/usr/include' =0Aprefix=3D'NONE' =0Apr=
ogram_transform_name=3D's,x,x,' =0Asbindir=3D'${exec_prefix}/sbin' =0Ashare=
dstatedir=3D'${prefix}/com' =0Asysconfdir=3D'${prefix}/etc' =0Atarget_alias=
=3D'' =0A=0A## ----------- ## =0A## confdefs.h. ## =0A## ----------- ## =0A=
=0A#define PACKAGE "grub" =0A#define PACKAGE_BUGREPORT "bug-grub@gnu.org" =
=0A#define PACKAGE_NAME "GRUB" =0A#define PACKAGE_STRING "GRUB 0.97" =0A#de=
fine PACKAGE_TARNAME "grub" =0A#define PACKAGE_VERSION "0.97" =0A#define VE=
RSION "0.97" =0A=0Aconfigure: exit 77=0A=0A=0A*****************************=
********************************=0A=0A=0AI will very much appreciate your h=
elp.=0A=0AThank you so much,=0AEinat Bauman=0A=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 Applications Engineer=0A=0A510-468-2176 c=0Awww=
.linkedin.com/in/einatbauman 
--644447804-1747679847-1322682820=:26536
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><body><div style=3D"color:#000; background-color:#fff; font-family:ti=
mes new roman, new york, times, serif;font-size:12pt"><div><span></span></d=
iv><div style=3D"font-family: times new roman,new york,times,serif; font-si=
ze: 12pt;"><div style=3D"font-family: times new roman,new york,times,serif;=
 font-size: 12pt;"><div id=3D"yiv930496453"><div><div style=3D"color: rgb(0=
, 0, 0); background-color: rgb(255, 255, 255); font-family: times new roman=
,new york,times,serif; font-size: 12pt;"><div style=3D"font-family: times n=
ew roman,new york,times,serif; font-size: 12pt;"><div style=3D"font-family:=
 times new roman,new york,times,serif; font-size: 12pt;"><div id=3D"yiv9304=
96453"><div><div style=3D"color: rgb(0, 0, 0); background-color: rgb(255, 2=
55, 255); font-family: times new roman,new york,times,serif; font-size: 12p=
t;"><div style=3D"font-family: times new roman,new york,times,serif; font-s=
ize: 12pt;"><div style=3D"font-family: times new roman,new york,times,serif=
; font-size:
 12pt;"><div id=3D"yiv930496453"><div><div style=3D"color: rgb(0, 0, 0); ba=
ckground-color: rgb(255, 255, 255); font-family: times new roman,new york,t=
imes,serif; font-size: 12pt;"><div><dl><dd>=0A=09Hi,</dd><dd>=0A=09<br>=0A=
=09</dd><dd>=0A=09My name is Einat, and I am applications engineer in the S=
ilicon Valley. I have Ubuntu - GNU GRUB error,=0A=09that I would be very ve=
ry happy, if you may help me with. I am using GNU GRUB 0.97 in OS Ubuntu 10=
.04 LTS, and I got an error=0A=09when I was in a process of building a boot=
 loader stage 1. The=0A=09=E2=80=9C./configure=E2=80=9D =0Acommand failed w=
ith the error: =E2=80=9CC compiler=0A=09cannot create executables=0A=E2=80=
=9D. The config.log file content indicate=0A=09that =E2=80=9C/usr/bin/ld: c=
annot find -lgcc=0A=E2=80=9D and that =E2=80=9Cconfigure:=0A=09failed progr=
am was:=0A| /* confdefs.h.  */=E2=80=9D</dd><dd>=0A=09<br>=0A=09</dd><dd>=
=0A=09I installed multiple tools / SW including:</dd><dd>=0A=09- GCC 4:4.4.=
3-1ubuntu1 (GNC Complier).</dd><dd>=0A=09- Automake 1:1.11.1-1 (tool for ge=
nerating GNUS standards compliant=0A=09makefiles).</dd><dd>=0A=09- binutils=
 2.20.1-3 ubuntu7.1 (GNU Assembler, Linker and binary=0A=09Utilities).</dd>=
<dd>=0A=09- aoutoconf 2.65-3 ubuntu1 (automatic configure script builder).<=
/dd><dd>=0A=09- texinfo 4.13a.dfsg.1-5ubuntu1 (documentation system for an =
on-line=0A=09information and printed output).</dd></dl><span class=3D"yiv93=
0496453tab">&nbsp;&nbsp;&nbsp; </span><span class=3D"yiv930496453tab">&nbsp=
;&nbsp;&nbsp; </span>=0A=0A=0A=09=0A=09=0A=09=0A=09<style type=3D"text/css"=
>#yiv930496453   p {margin-bottom:0.08in;}#yiv930496453   a:link {}</style>=
=0A=0A<div style=3D"margin-bottom: 0in;"><span class=3D"yiv930496453tab">&n=
bsp;&nbsp;&nbsp; </span><span class=3D"yiv930496453tab">&nbsp;&nbsp;&nbsp; =
</span><span class=3D"yiv930496453tab">&nbsp;&nbsp;&nbsp; </span>I issued t=
he following steps:</div>=0A<div style=3D"margin-bottom: 0in;"><font color=
=3D"#000080"><span lang=3D"zxx"><u><a rel=3D"nofollow" target=3D"_blank" hr=
ef=3D"ftp://alpha.gnu.org/gnu/grub/grub-0.97.tar.gz">&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ftp://alpha.gnu.org/gnu/grub/g=
rub-0.97.tar.gz</a></u></span></font>=0A (grab the GRUB 0.97 from the web)<=
/div>=0A<div style=3D"margin-bottom: 0in;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; zcat grub-0.97.tar.gz | tar xv=0A(unbund=
le GRUB)</div>=0A<div style=3D"margin-bottom: 0in;">&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cd grub-0.97 =0A</div>=0A<div s=
tyle=3D"margin-bottom: 0in;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; ./configure</div>=0A<span class=3D"yiv930496453tab"></=
span><dl><dd>=0A=09<br>=0A=09</dd><dd>=0A=09***************Command line in =
Ubuntu OS:=0A=09*******************************</dd><dd>=0A=09einatbauman@e=
inatbauman-laptop:~/grub-0.97$ ./configure =0A</dd><dd>=0A=09checking for a=
 BSD-compatible install... /usr/bin/install -c=0A</dd><dd>=0A=09checking wh=
ether build environment is sane... yes=0A</dd><dd>=0A=09checking for gawk..=
. gawk=0A</dd><dd>=0A=09checking whether make sets $(MAKE)... yes=0A</dd><d=
d>=0A=09checking build system type... x86_64-unknown-linux-gnu=0A</dd><dd>=
=0A=09checking host system type... x86_64-unknown-linux-gnu=0A</dd><dd>=0A=
=09checking whether to enable maintainer-specific portions of=0A=09Makefile=
s... no=0A</dd><dd>=0A=09checking for gcc... gcc=0A</dd><dd>=0A=09checking =
for gcc... (cached) gcc=0A</dd><dd>=0A=09checking for C compiler default ou=
tput file name... configure:=0A=09error: C compiler cannot create executabl=
es=0A</dd><dd>=0A=09See `config.log' for more details.=0A</dd><dd>=0A=09***=
*********************config.log file content:=0A=09************************=
*</dd><dd>=0A=09********************</dd><dd>=0A=09<br>=0A=09</dd><dd>=0A=
=09This file contains any messages produced by compilers while=0A</dd><dd>=
=0A=09running configure, to aid debugging if configure makes a mistake.=0A<=
/dd><dd>=0A=09=0A<br></dd><dd>=0A=09It was created by GRUB configure 0.97, =
which was=0A</dd><dd>=0A=09generated by GNU Autoconf 2.59.  Invocation comm=
and line was=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09  $ ./configure =0A</dd=
><dd>=0A=09=0A<br></dd><dd>=0A=09## --------- ##=0A</dd><dd>=0A=09## Platfo=
rm. ##=0A</dd><dd>=0A=09## --------- ##=0A</dd><dd>=0A=09=0A<br></dd><dd>=
=0A=09hostname =3D einatbauman-laptop=0A</dd><dd>=0A=09uname -m =3D x86_64=
=0A</dd><dd>=0A=09uname -r =3D 2.6.32-33-generic=0A</dd><dd>=0A=09uname -s =
=3D Linux=0A</dd><dd>=0A=09uname -v =3D #70-Ubuntu SMP Thu Jul 7 21:13:52 U=
TC 2011=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09/usr/bin/uname -p =3D unknow=
n=0A</dd><dd>=0A=09/bin/uname -X     =3D unknown=0A</dd><dd>=0A=09=0A<br></=
dd><dd>=0A=09/bin/arch              =3D unknown=0A</dd><dd>=0A=09/usr/bin/a=
rch -k       =3D unknown=0A</dd><dd>=0A=09/usr/convex/getsysinfo =3D unknow=
n=0A</dd><dd>=0A=09hostinfo               =3D unknown=0A</dd><dd>=0A=09/bin=
/machine           =3D unknown=0A</dd><dd>=0A=09/usr/bin/oslevel       =3D =
unknown=0A</dd><dd>=0A=09/bin/universe          =3D unknown=0A</dd><dd>=0A=
=09=0A<br></dd><dd>=0A=09PATH: /usr/local/sbin=0A</dd><dd>=0A=09PATH: /usr/=
local/bin=0A</dd><dd>=0A=09PATH: /usr/sbin=0A</dd><dd>=0A=09PATH: /usr/bin=
=0A</dd><dd>=0A=09PATH: /sbin=0A</dd><dd>=0A=09PATH: /bin=0A</dd><dd>=0A=09=
PATH: /usr/games=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09=0A<br></dd><dd>=0A=
=09## ----------- ##=0A</dd><dd>=0A=09## Core tests. ##=0A</dd><dd>=0A=09##=
 ----------- ##=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09configure:1434: chec=
king for a BSD-compatible install=0A</dd><dd>=0A=09configure:1489: result: =
/usr/bin/install -c=0A</dd><dd>=0A=09configure:1500: checking whether build=
 environment is sane=0A</dd><dd>=0A=09configure:1543: result: yes=0A</dd><d=
d>=0A=09configure:1608: checking for gawk=0A</dd><dd>=0A=09configure:1624: =
found /usr/bin/gawk=0A</dd><dd>=0A=09configure:1634: result: gawk=0A</dd><d=
d>=0A=09configure:1644: checking whether make sets $(MAKE)=0A</dd><dd>=0A=
=09configure:1664: result: yes=0A</dd><dd>=0A=09configure:1839: checking bu=
ild system type=0A</dd><dd>=0A=09configure:1857: result: x86_64-unknown-lin=
ux-gnu=0A</dd><dd>=0A=09configure:1865: checking host system type=0A</dd><d=
d>=0A=09configure:1879: result: x86_64-unknown-linux-gnu=0A</dd><dd>=0A=09c=
onfigure:1903: checking whether to enable maintainer-specific=0A=09portions=
 of Makefiles=0A</dd><dd>=0A=09configure:1912: result: no=0A</dd><dd>=0A=09=
configure:2028: checking for gcc=0A</dd><dd>=0A=09configure:2044: found /us=
r/bin/gcc=0A</dd><dd>=0A=09configure:2054: result: gcc=0A</dd><dd>=0A=09con=
figure:2112: checking for gcc=0A</dd><dd>=0A=09configure:2138: result: gcc=
=0A</dd><dd>=0A=09configure:2382: checking for C compiler version=0A</dd><d=
d>=0A=09configure:2385: gcc --version &lt;/dev/null &gt;&amp;5=0A</dd><dd>=
=0A=09gcc (Ubuntu 4.4.3-4ubuntu5) 4.4.3=0A</dd><dd>=0A=09Copyright (C) 2009=
 Free Software Foundation, Inc.=0A</dd><dd>=0A=09This is free software; see=
 the source for copying conditions.  There=0A=09is NO=0A</dd><dd>=0A=09warr=
anty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR=0A=09PURPOSE=
.=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09configure:2388: $? =3D 0=0A</dd><d=
d>=0A=09configure:2390: gcc -v &lt;/dev/null &gt;&amp;5=0A</dd><dd>=0A=09Us=
ing built-in specs.=0A</dd><dd>=0A=09Target: x86_64-linux-gnu=0A</dd><dd>=
=0A=09Configured with: ../src/configure -v --with-pkgversion=3D'Ubuntu=0A=
=094.4.3-4ubuntu5'=0A=09--with-bugurl=3Dfile:///usr/share/doc/gcc-4.4/READM=
E.Bugs=0A=09--enable-languages=3Dc,c++,fortran,objc,obj-c++ --prefix=3D/usr=
=0A=09--enable-shared --enable-multiarch --enable-linker-build-id=0A=09--wi=
th-system-zlib --libexecdir=3D/usr/lib --without-included-gettext=0A=09--en=
able-threads=3Dposix --with-gxx-include-dir=3D/usr/include/c++/4.4=0A=09--p=
rogram-suffix=3D-4.4 --enable-nls --enable-clocale=3Dgnu=0A=09--enable-libs=
tdcxx-debug --enable-plugin --enable-objc-gc=0A=09--disable-werror --with-a=
rch-32=3Di486 --with-tune=3Dgeneric=0A=09--enable-checking=3Drelease --buil=
d=3Dx86_64-linux-gnu=0A=09--host=3Dx86_64-linux-gnu --target=3Dx86_64-linux=
-gnu=0A</dd><dd>=0A=09Thread model: posix=0A</dd><dd>=0A=09gcc version 4.4.=
3 (Ubuntu 4.4.3-4ubuntu5) =0A</dd><dd>=0A=09configure:2393: $? =3D 0=0A</dd=
><dd>=0A=09configure:2395: gcc -V &lt;/dev/null &gt;&amp;5=0A</dd><dd>=0A=
=09gcc: '-V' option must have argument=0A</dd><dd>=0A=09configure:2398: $? =
=3D 1=0A</dd><dd>=0A=09configure:2421: checking for C compiler default outp=
ut file name=0A</dd><dd>=0A=09configure:2424: gcc -m32    conftest.c  &gt;&=
amp;5=0A</dd><dd>=0A=09/usr/bin/ld: skipping incompatible=0A=09/usr/lib/gcc=
/x86_64-linux-gnu/4.4.3/libgcc.a when searching for=0A=09-lgcc=0A</dd><dd>=
=0A=09/usr/bin/ld: skipping incompatible=0A=09/usr/lib/gcc/x86_64-linux-gnu=
/4.4.3/libgcc.a when searching for=0A=09-lgcc=0A</dd><dd>=0A=09/usr/bin/ld:=
 cannot find -lgcc=0A</dd><dd>=0A=09collect2: ld returned 1 exit status=0A<=
/dd><dd>=0A=09configure:2427: $? =3D 1=0A</dd><dd>=0A=09configure: failed p=
rogram was:=0A</dd><dd>=0A=09| /* confdefs.h.  */=0A</dd><dd>=0A=09| =0A</d=
d><dd>=0A=09| #define PACKAGE_NAME "GRUB"=0A</dd><dd>=0A=09| #define PACKAG=
E_TARNAME "grub"=0A</dd><dd>=0A=09| #define PACKAGE_VERSION "0.97"=0A</dd><=
dd>=0A=09| #define PACKAGE_STRING "GRUB 0.97"=0A</dd><dd>=0A=09| #define PA=
CKAGE_BUGREPORT "bug-grub@gnu.org"=0A</dd><dd>=0A=09| #define PACKAGE "grub=
"=0A</dd><dd>=0A=09| #define VERSION "0.97"=0A</dd><dd>=0A=09| /* end confd=
efs.h.  */=0A</dd><dd>=0A=09| =0A</dd><dd>=0A=09| int=0A</dd><dd>=0A=09| ma=
in ()=0A</dd><dd>=0A=09| {=0A</dd><dd>=0A=09| =0A</dd><dd>=0A=09|   ;=0A</d=
d><dd>=0A=09|   return 0;=0A</dd><dd>=0A=09| }=0A</dd><dd>=0A=09configure:2=
466: error: C compiler cannot create executables=0A</dd><dd>=0A=09See `conf=
ig.log' for more details.=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09## -------=
--------- ##=0A</dd><dd>=0A=09## Cache variables. ##=0A</dd><dd>=0A=09## --=
-------------- ##=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09ac_cv_build=3Dx86_=
64-unknown-linux-gnu=0A</dd><dd>=0A=09ac_cv_build_alias=3Dx86_64-unknown-li=
nux-gnu=0A</dd><dd>=0A=09ac_cv_env_CC_set=3D=0A</dd><dd>=0A=09ac_cv_env_CC_=
value=3D=0A</dd><dd>=0A=09ac_cv_env_CFLAGS_set=3D=0A</dd><dd>=0A=09ac_cv_en=
v_CFLAGS_value=3D=0A</dd><dd>=0A=09ac_cv_env_CPPFLAGS_set=3D=0A</dd><dd>=0A=
=09ac_cv_env_CPPFLAGS_value=3D=0A</dd><dd>=0A=09ac_cv_env_CPP_set=3D=0A</dd=
><dd>=0A=09ac_cv_env_CPP_value=3D=0A</dd><dd>=0A=09ac_cv_env_LDFLAGS_set=3D=
=0A</dd><dd>=0A=09ac_cv_env_LDFLAGS_value=3D=0A</dd><dd>=0A=09ac_cv_env_bui=
ld_alias_set=3D=0A</dd><dd>=0A=09ac_cv_env_build_alias_value=3D=0A</dd><dd>=
=0A=09ac_cv_env_host_alias_set=3D=0A</dd><dd>=0A=09ac_cv_env_host_alias_val=
ue=3D=0A</dd><dd>=0A=09ac_cv_env_target_alias_set=3D=0A</dd><dd>=0A=09ac_cv=
_env_target_alias_value=3D=0A</dd><dd>=0A=09ac_cv_host=3Dx86_64-unknown-lin=
ux-gnu=0A</dd><dd>=0A=09ac_cv_host_alias=3Dx86_64-unknown-linux-gnu=0A</dd>=
<dd>=0A=09ac_cv_path_install=3D'/usr/bin/install -c'=0A</dd><dd>=0A=09ac_cv=
_prog_AWK=3Dgawk=0A</dd><dd>=0A=09ac_cv_prog_ac_ct_CC=3Dgcc=0A</dd><dd>=0A=
=09ac_cv_prog_make_make_set=3Dyes=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09##=
 ----------------- ##=0A</dd><dd>=0A=09## Output variables. ##=0A</dd><dd>=
=0A=09## ----------------- ##=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09ACLOCA=
L=3D'${SHELL} /home/einatbauman/grub-0.97/missing --run=0A=09aclocal-1.9'=
=0A</dd><dd>=0A=09AMDEPBACKSLASH=3D''=0A</dd><dd>=0A=09AMDEP_FALSE=3D''=0A<=
/dd><dd>=0A=09AMDEP_TRUE=3D''=0A</dd><dd>=0A=09AMTAR=3D'${SHELL} /home/eina=
tbauman/grub-0.97/missing --run tar'=0A</dd><dd>=0A=09AUTOCONF=3D'${SHELL} =
/home/einatbauman/grub-0.97/missing --run=0A=09autoconf'=0A</dd><dd>=0A=09A=
UTOHEADER=3D'${SHELL} /home/einatbauman/grub-0.97/missing --run=0A=09autohe=
ader'=0A</dd><dd>=0A=09AUTOMAKE=3D'${SHELL} /home/einatbauman/grub-0.97/mis=
sing --run=0A=09automake-1.9'=0A</dd><dd>=0A=09AWK=3D'gawk'=0A</dd><dd>=0A=
=09BUILD_EXAMPLE_KERNEL_FALSE=3D''=0A</dd><dd>=0A=09BUILD_EXAMPLE_KERNEL_TR=
UE=3D''=0A</dd><dd>=0A=09CC=3D'gcc'=0A</dd><dd>=0A=09CCAS=3D''=0A</dd><dd>=
=0A=09CCASFLAGS=3D''=0A</dd><dd>=0A=09CCDEPMODE=3D''=0A</dd><dd>=0A=09CFLAG=
S=3D'-m32 '=0A</dd><dd>=0A=09CPP=3D''=0A</dd><dd>=0A=09CPPFLAGS=3D''=0A</dd=
><dd>=0A=09CYGPATH_W=3D'echo'=0A</dd><dd>=0A=09DEFS=3D''=0A</dd><dd>=0A=09D=
EPDIR=3D''=0A</dd><dd>=0A=09DISKLESS_SUPPORT_FALSE=3D''=0A</dd><dd>=0A=09DI=
SKLESS_SUPPORT_TRUE=3D''=0A</dd><dd>=0A=09ECHO_C=3D''=0A</dd><dd>=0A=09ECHO=
_N=3D'-n'=0A</dd><dd>=0A=09ECHO_T=3D''=0A</dd><dd>=0A=09EGREP=3D''=0A</dd><=
dd>=0A=09EXEEXT=3D''=0A</dd><dd>=0A=09FSYS_CFLAGS=3D''=0A</dd><dd>=0A=09GRU=
B_CFLAGS=3D''=0A</dd><dd>=0A=09GRUB_LIBS=3D''=0A</dd><dd>=0A=09HERCULES_SUP=
PORT_FALSE=3D''=0A</dd><dd>=0A=09HERCULES_SUPPORT_TRUE=3D''=0A</dd><dd>=0A=
=09INSTALL_DATA=3D'${INSTALL} -m 644'=0A</dd><dd>=0A=09INSTALL_PROGRAM=3D'$=
{INSTALL}'=0A</dd><dd>=0A=09INSTALL_SCRIPT=3D'${INSTALL}'=0A</dd><dd>=0A=09=
INSTALL_STRIP_PROGRAM=3D'${SHELL} $(install_sh) -c -s'=0A</dd><dd>=0A=09LDF=
LAGS=3D''=0A</dd><dd>=0A=09LIBOBJS=3D''=0A</dd><dd>=0A=09LIBS=3D''=0A</dd><=
dd>=0A=09LTLIBOBJS=3D''=0A</dd><dd>=0A=09MAINT=3D'#'=0A</dd><dd>=0A=09MAINT=
AINER_MODE_FALSE=3D''=0A</dd><dd>=0A=09MAINTAINER_MODE_TRUE=3D'#'=0A</dd><d=
d>=0A=09MAKEINFO=3D'${SHELL} /home/einatbauman/grub-0.97/missing --run=0A=
=09makeinfo'=0A</dd><dd>=0A=09NETBOOT_DRIVERS=3D''=0A</dd><dd>=0A=09NETBOOT=
_SUPPORT_FALSE=3D''=0A</dd><dd>=0A=09NETBOOT_SUPPORT_TRUE=3D''=0A</dd><dd>=
=0A=09NET_CFLAGS=3D''=0A</dd><dd>=0A=09NET_EXTRAFLAGS=3D''=0A</dd><dd>=0A=
=09OBJCOPY=3D''=0A</dd><dd>=0A=09OBJEXT=3D''=0A</dd><dd>=0A=09PACKAGE=3D'gr=
ub'=0A</dd><dd>=0A=09PACKAGE_BUGREPORT=3D'bug-grub@gnu.org'=0A</dd><dd>=0A=
=09PACKAGE_NAME=3D'GRUB'=0A</dd><dd>=0A=09PACKAGE_STRING=3D'GRUB 0.97'=0A</=
dd><dd>=0A=09PACKAGE_TARNAME=3D'grub'=0A</dd><dd>=0A=09PACKAGE_VERSION=3D'0=
.97'=0A</dd><dd>=0A=09PATH_SEPARATOR=3D':'=0A</dd><dd>=0A=09PERL=3D''=0A</d=
d><dd>=0A=09RANLIB=3D''=0A</dd><dd>=0A=09SERIAL_SPEED_SIMULATION_FALSE=3D''=
=0A</dd><dd>=0A=09SERIAL_SPEED_SIMULATION_TRUE=3D''=0A</dd><dd>=0A=09SERIAL=
_SUPPORT_FALSE=3D''=0A</dd><dd>=0A=09SERIAL_SUPPORT_TRUE=3D''=0A</dd><dd>=
=0A=09SET_MAKE=3D''=0A</dd><dd>=0A=09SHELL=3D'/bin/bash'=0A</dd><dd>=0A=09S=
TAGE1_CFLAGS=3D''=0A</dd><dd>=0A=09STAGE2_CFLAGS=3D''=0A</dd><dd>=0A=09STRI=
P=3D''=0A</dd><dd>=0A=09VERSION=3D'0.97'=0A</dd><dd>=0A=09ac_ct_CC=3D'gcc'=
=0A</dd><dd>=0A=09ac_ct_OBJCOPY=3D''=0A</dd><dd>=0A=09ac_ct_RANLIB=3D''=0A<=
/dd><dd>=0A=09ac_ct_STRIP=3D''=0A</dd><dd>=0A=09am__fastdepCC_FALSE=3D''=0A=
</dd><dd>=0A=09am__fastdepCC_TRUE=3D''=0A</dd><dd>=0A=09am__include=3D''=0A=
</dd><dd>=0A=09am__leading_dot=3D'.'=0A</dd><dd>=0A=09am__quote=3D''=0A</dd=
><dd>=0A=09am__tar=3D'${AMTAR} chof - "$$tardir"'=0A</dd><dd>=0A=09am__unta=
r=3D'${AMTAR} xf -'=0A</dd><dd>=0A=09bindir=3D'${exec_prefix}/bin'=0A</dd><=
dd>=0A=09build=3D'x86_64-unknown-linux-gnu'=0A</dd><dd>=0A=09build_alias=3D=
''=0A</dd><dd>=0A=09build_cpu=3D'x86_64'=0A</dd><dd>=0A=09build_os=3D'linux=
-gnu'=0A</dd><dd>=0A=09build_vendor=3D'unknown'=0A</dd><dd>=0A=09datadir=3D=
'${prefix}/share'=0A</dd><dd>=0A=09exec_prefix=3D'NONE'=0A</dd><dd>=0A=09ho=
st=3D'x86_64-unknown-linux-gnu'=0A</dd><dd>=0A=09host_alias=3D''=0A</dd><dd=
>=0A=09host_cpu=3D'x86_64'=0A</dd><dd>=0A=09host_os=3D'linux-gnu'=0A</dd><d=
d>=0A=09host_vendor=3D'unknown'=0A</dd><dd>=0A=09includedir=3D'${prefix}/in=
clude'=0A</dd><dd>=0A=09infodir=3D'${prefix}/info'=0A</dd><dd>=0A=09install=
_sh=3D'/home/einatbauman/grub-0.97/install-sh'=0A</dd><dd>=0A=09libdir=3D'$=
{exec_prefix}/lib'=0A</dd><dd>=0A=09libexecdir=3D'${exec_prefix}/libexec'=
=0A</dd><dd>=0A=09localstatedir=3D'${prefix}/var'=0A</dd><dd>=0A=09mandir=
=3D'${prefix}/man'=0A</dd><dd>=0A=09mkdir_p=3D'mkdir -p --'=0A</dd><dd>=0A=
=09oldincludedir=3D'/usr/include'=0A</dd><dd>=0A=09prefix=3D'NONE'=0A</dd><=
dd>=0A=09program_transform_name=3D's,x,x,'=0A</dd><dd>=0A=09sbindir=3D'${ex=
ec_prefix}/sbin'=0A</dd><dd>=0A=09sharedstatedir=3D'${prefix}/com'=0A</dd><=
dd>=0A=09sysconfdir=3D'${prefix}/etc'=0A</dd><dd>=0A=09target_alias=3D''=0A=
</dd><dd>=0A=09=0A<br></dd><dd>=0A=09## ----------- ##=0A</dd><dd>=0A=09## =
confdefs.h. ##=0A</dd><dd>=0A=09## ----------- ##=0A</dd><dd>=0A=09=0A<br><=
/dd><dd>=0A=09#define PACKAGE "grub"=0A</dd><dd>=0A=09#define PACKAGE_BUGRE=
PORT "bug-grub@gnu.org"=0A</dd><dd>=0A=09#define PACKAGE_NAME "GRUB"=0A</dd=
><dd>=0A=09#define PACKAGE_STRING "GRUB 0.97"=0A</dd><dd>=0A=09#define PACK=
AGE_TARNAME "grub"=0A</dd><dd>=0A=09#define PACKAGE_VERSION "0.97"=0A</dd><=
dd>=0A=09#define VERSION "0.97"=0A</dd><dd>=0A=09=0A<br></dd><dd>=0A=09conf=
igure: exit 77</dd><dd>=0A=09<br>=0A=09</dd><dd>=0A=09<br>=0A=09</dd><dd>=
=0A=09*************************************************************</dd><dd=
>=0A=09<br>=0A=09</dd><dd>=0A=09<br>=0A=09</dd><dd>=0A=09I will very much a=
ppreciate your help.</dd><dd>=0A=09<br>=0A=09</dd><dd>=0A=09Thank you so mu=
ch,</dd><dd>=0A=09Einat Bauman<br></dd></dl>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp; Applications Engineer<br><dl><dd>=0A=09510-468-2176=
 c</dd><dd class=3D"yiv930496453last">=0A      <div class=3D"yiv930496453ur=
l">=0A        =0A            <a rel=3D"nofollow" target=3D"_blank" href=3D"=
http://www.linkedin.com/in/einatbauman" title=3D"View public profile" name=
=3D"webProfileURL">www.linkedin.com/in/einatbauman</a><span class=3D"yiv930=
496453edit"> </span>        =0A        =0A        =0A      </div>=0A      <=
/dd></dl>=0A</div></div></div></div><br><br> </div> </div>  </div></div></d=
iv><br><br> </div> </div>  </div></div></div><br><br> </div> </div>  </div>=
</body></html>
--644447804-1747679847-1322682820=:26536--

