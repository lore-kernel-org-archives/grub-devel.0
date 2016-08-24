Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcevZ-0007i3-6m
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 16:37:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60554)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1bcevV-0007hs-3i
	for grub-devel@gnu.org; Wed, 24 Aug 2016 16:37:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1bcevQ-0002jB-75
	for grub-devel@gnu.org; Wed, 24 Aug 2016 16:37:32 -0400
Received: from st13p35im-asmtp001.me.com ([17.164.199.64]:37022)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1bcevP-0002ij-US
	for grub-devel@gnu.org; Wed, 24 Aug 2016 16:37:28 -0400
Received: from process-dkim-sign-daemon.st13p35im-asmtp001.me.com by
	st13p35im-asmtp001.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	id <0OCF00M00L787600@st13p35im-asmtp001.me.com> for grub-devel@gnu.org;
	Wed, 24 Aug 2016 20:37:27 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=4d515a;
	t=1472071047; bh=Ai3vSORVA09HiuC1MhZL6psJu4SBhg5SYhnGpdnhnxk=;
	h=Content-type:MIME-version:Subject:From:Date:Message-id:To;
	b=WdiG/BR3AzT6GSqI+RR0yidLceDa8S64p1wATh/DVfb7JsLbZt2zKp9CdZTOGy3Y2
	cgJcKoGMYAk9cQJpXpwwTM9sreD6zYgyhqWv5jMFPKYwd5Xi1MkT7P+OyUHxCSJLLW
	U9TXYe73GRKMmDhztx2eZ9QRtQin3mVF3orUCfbprOuDZ44b3+WLFPAqGgizwAFEUg
	pus7g5+YsXbW1o9jZO6G7DEpeOsvXSr/h4hKV150wEG5Fe8++SjzXmB0+D73yGpp9L
	TULX0yZy//heTOnr1fPwO5IWsQbJBHUjMCHHDIIFvFTa3f9RbtKwgUx3X8Du6eSPCT
	7LVs7C5iVXerw==
Received: from nazgul.lan (220-90-235-80.dyn.estpak.ee [80.235.90.220])
	by st13p35im-asmtp001.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	with ESMTPSA id <0OCF00IIDLABA900@st13p35im-asmtp001.me.com>; Wed,
	24 Aug 2016 20:37:26 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-08-24_10:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1015 suspectscore=8 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1603290000 definitions=main-1608240215
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [bug #48885] zfs_mount fails with `org.zfsonlinux:large_dnode`
	enabled: Unsupported features in pool
From: Toomas Soome <tsoome@me.com>
In-reply-to: <57BDFF4C.60806@llnl.gov>
Date: Wed, 24 Aug 2016 23:37:23 +0300
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, Ned Bass <bass6@llnl.gov>
Content-transfer-encoding: quoted-printable
Message-id: <6A31DEF3-67D6-43F5-9DE7-774504CF25DB@me.com>
References: <20160824-172152.sv105496.85466@savannah.gnu.org>
	<ef1558f8-5ad3-17ea-0669-93d7dd201fdf@gmail.com>
	<E036F096-7C34-41F0-849E-80E792642501@me.com> <57BDFF4C.60806@llnl.gov>
To: Brian Behlendorf <behlendorf1@llnl.gov>
X-Mailer: Apple Mail (2.3124)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 17.164.199.64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Aug 2016 20:37:35 -0000


> On 24. aug 2016, at 23:10, Brian Behlendorf <behlendorf1@llnl.gov> =
wrote:
>=20
> Thomas,
>=20
> You should be able to simply add 'org.zfsonlinux:large_dnode' to the
> list of supported features.  As long as the dataset property dnodesize
> is set to legacy there won't be any on-disk format changes.  The =
dnodes
> on disk will still be 512 bytes in size and it will just leverage some
> previously unused pad space in the dnode_phys_t.
>=20
> Since we were concerned about grub support the zfs command now =
prohibits
> users from setting the dnodesize property to a non-legacy value for
> datasets with the bootfs property set.
>=20
> It shouldn't be a huge amount of work to fully support large dnode in
> grub but simply allowing the feature flag and checking the property
> should be enough for the vast majority of use cases.
>=20
> --=20
> Thanks,
> Brian


ok, that should make it easy enough, altho in such case, why this =
feature is set as =E2=80=9Cneeded for read support=E2=80=9D?  sounds =
like either it would need some code afterall, or someone has =
misunderstood those flags;) I mean, if no special code/treatment is =
needed to read the data,  that property shouldn=E2=80=99t be there in =
first place=E2=80=A6.

rgds,
toomas

>=20
> On 08/24/2016 11:07 AM, Toomas Soome wrote:
>>=20
>> The commit itself is here:
>> =
https://github.com/zfsonlinux/zfs/commit/50c957f702ea6d08a634e42f73e8a4993=
1dd8055
>>=20
>> But I took the liberty of adding =E2=80=9Cresponsible=E2=80=9D people =
to CC: list - since this feature is zol specific, and I don=E2=80=99t =
have any linux systems to test on, perhaps zol community can find some =
resources to address this feature request:) Ned & Brian, can you help =
please?:)
>>=20
>> rgds,
>> toomas
>>=20
>>=20
>>> On 24. aug 2016, at 20:54, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>=20
>>> Thomas, any idea? Does it need explicit support or we can simply =
list
>>> this feature? Could you help with implementation? Thank you!
>>>=20
>>>=20
>>> -------- =D0=9F=D0=B5=D1=80=D0=B5=D0=BD=D0=B0=D0=BF=D1=80=D0=B0=D0=B2=D0=
=BB=D0=B5=D0=BD=D0=BD=D0=BE=D0=B5 =D1=81=D0=BE=D0=BE=D0=B1=D1=89=D0=B5=D0=BD=
=D0=B8=D0=B5 --------
>>> =D0=A2=D0=B5=D0=BC=D0=B0: [bug #48885] zfs_mount fails with =
`org.zfsonlinux:large_dnode`
>>> enabled: Unsupported features in pool
>>> =D0=94=D0=B0=D1=82=D0=B0: Wed, 24 Aug 2016 17:21:55 +0000 (UTC)
>>> =D0=9E=D1=82: Niklas Haas <INVALID.NOREPLY@gnu.org>
>>> =D0=9A=D0=BE=D0=BC=D1=83: Niklas Haas <gnu@haasn.xyz>, =
bug-grub@gnu.org
>>>=20
>>> URL:
>>> <http://savannah.gnu.org/bugs/?48885>
>>>=20
>>>                Summary: zfs_mount fails with =
`org.zfsonlinux:large_dnode`
>>> enabled: Unsupported features in pool
>>>                Project: GNU GRUB
>>>           Submitted by: haasn
>>>           Submitted on: Wed 24 Aug 2016 05:21:52 PM GMT
>>>               Category: Filesystem
>>>               Severity: Major
>>>               Priority: 5 - Normal
>>>             Item Group: None
>>>                 Status: None
>>>                Privacy: Public
>>>            Assigned to: None
>>>        Originator Name:         Originator Email:
>>> Open/Closed: Open
>>>        Discussion Lock: Any
>>>                Release:                  Release: Git master
>>>        Reproducibility: Every Time
>>>        Planned Release: None
>>>=20
>>>   _______________________________________________________
>>>=20
>>> Details:
>>>=20
>>>=20
>>>=20
>>> # zpool get feature@large_dnode
>>> NAME         PROPERTY             VALUE                SOURCE
>>> zarathustra  feature@large_dnode  active               local
>>>=20
>>> # grub-probe -vvvv /
>>> ...
>>> grub-core/kern/fs.c:56: Detecting zfs...
>>> grub-core/osdep/hostdisk.c:416: opening the device `/dev/sdc1' in
>>> open_device()
>>> grub-core/fs/zfs/zfs.c:1192: label ok 0
>>> grub-core/osdep/hostdisk.c:395: reusing open device `/dev/sdc1'
>>> grub-core/fs/zfs/zfs.c:1007: check 2 passed
>>> grub-core/fs/zfs/zfs.c:1018: check 3 passed
>>> grub-core/fs/zfs/zfs.c:1025: check 4 passed
>>> grub-core/fs/zfs/zfs.c:1035: check 6 passed
>>> grub-core/fs/zfs/zfs.c:1043: check 7 passed
>>> grub-core/fs/zfs/zfs.c:1054: check 8 passed
>>> grub-core/fs/zfs/zfs.c:1064: check 9 passed
>>> grub-core/fs/zfs/zfs.c:1086: check 11 passed
>>> grub-core/fs/zfs/zfs.c:1112: check 10 passed
>>> grub-core/fs/zfs/zfs.c:1128: str=3Dcom.delphix:embedded_data
>>> grub-core/fs/zfs/zfs.c:1137: check 12 passed (feature flags)
>>> grub-core/fs/zfs/zfs.c:1878: zio_read: E 0: size 2048/2048
>>> grub-core/fs/zfs/zfs.c:1899: endian =3D -1
>>> grub-core/fs/zfs/zfs.c:595: dva=3D8, b47f00
>>> grub-core/osdep/hostdisk.c:395: reusing open device `/dev/sdc1'
>>> grub-core/fs/zfs/zfs.c:2681: endian =3D -1, blkid=3D0
>>> grub-core/fs/zfs/zfs.c:2023: endian =3D -1
>>> grub-core/fs/zfs/zfs.c:2054: endian =3D -1
>>> grub-core/fs/zfs/zfs.c:1878: zio_read: E 0: size 16384/4096
>>> grub-core/fs/zfs/zfs.c:1899: endian =3D -1
>>> grub-core/fs/zfs/zfs.c:595: dva=3D8, b47ef8
>>> grub-core/osdep/hostdisk.c:395: reusing open device `/dev/sdc1'
>>> grub-core/fs/zfs/zfs.c:2023: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:2049: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:1878: zio_read: E 0: size 16384/4096
>>> grub-core/fs/zfs/zfs.c:1899: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:595: dva=3D8, b3fdd8
>>> grub-core/osdep/hostdisk.c:395: reusing open device `/dev/sdc1'
>>> grub-core/fs/zfs/zfs.c:2685: alive
>>> grub-core/fs/zfs/zfs.c:2496: looking for 'features_for_read'
>>> grub-core/fs/zfs/zfs.c:2023: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:2049: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:1878: zio_read: E 0: size 1024/1024
>>> grub-core/fs/zfs/zfs.c:1899: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:595: dva=3D8, 8afdc8
>>> grub-core/osdep/hostdisk.c:395: reusing open device `/dev/sdc1'
>>> grub-core/fs/zfs/zfs.c:2506: zap read
>>> grub-core/fs/zfs/zfs.c:2510: micro zap
>>> grub-core/fs/zfs/zfs.c:2513: returned 0
>>> grub-core/fs/zfs/zfs.c:2681: endian =3D -1, blkid=3D1
>>> grub-core/fs/zfs/zfs.c:2023: endian =3D -1
>>> grub-core/fs/zfs/zfs.c:2054: endian =3D -1
>>> grub-core/fs/zfs/zfs.c:1878: zio_read: E 0: size 16384/4096
>>> grub-core/fs/zfs/zfs.c:1899: endian =3D -1
>>> grub-core/fs/zfs/zfs.c:595: dva=3D8, b47ef8
>>> grub-core/fs/zfs/zfs.c:2023: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:2049: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:1878: zio_read: E 0: size 16384/4096
>>> grub-core/fs/zfs/zfs.c:1899: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:595: dva=3D8, b47ee8
>>> grub-core/fs/zfs/zfs.c:2685: alive
>>> grub-core/fs/zfs/zfs.c:2023: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:2049: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:1878: zio_read: E 0: size 512/512
>>> grub-core/fs/zfs/zfs.c:1899: endian =3D 1
>>> grub-core/fs/zfs/zfs.c:595: dva=3D8, 8b00a0
>>> grub-core/osdep/hostdisk.c:395: reusing open device `/dev/sdc1'
>>> grub-core/fs/zfs/zfs.c:2112: zap: name =3D =
com.delphix:extensible_dataset,
>>> value
>>> =3D 26, cd =3D 0
>>> grub-core/fs/zfs/zfs.c:2112: zap: name =3D =
com.delphix:embedded_data,
>>> value =3D 1,
>>> cd =3D 0
>>> grub-core/fs/zfs/zfs.c:2112: zap: name =3D =
org.open-zfs:large_blocks,
>>> value =3D 0,
>>> cd =3D 0
>>> grub-core/fs/zfs/zfs.c:2112: zap: name =3D =
org.zfsonlinux:large_dnode, value =3D
>>> 26, cd =3D 0
>>> grub-core/kern/fs.c:78: zfs detection failed.
>>> ...
>>>=20
>>>=20
>>> Aside: For some reason, the =E2=80=9CUnsupported features in pool=E2=80=
=9D message doesn't
>>> actually get printed. Don't ask me why, but I have stepped through
>>> `zfs_mount`
>>> in gdb and confirmed that it hits the following call:
>>>=20
>>>=20
>>>     grub_error (GRUB_ERR_BAD_FS, "Unsupported features in pool");
>>>=20
>>>=20
>>> This issue is most likely due to the fact that `large_dnode` is not
>>> listed in
>>> the list of supported features in `static const char =
*spa_feature_names[]`,
>>> and therefore also probably doesn't work.
>>>=20
>>>=20
>>> # grub-probe --version
>>> grub-probe (GRUB) 2.02~beta3
>>>=20
>>> # emerge --info grub
>>> Portage 2.3.0 (python 2.7.12-final-0, hardened/linux/amd64, =
gcc-5.4.0,
>>> glibc-2.23-r2, 4.7.1-hardened-gnu x86_64)
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>                        System Settings
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>> System uname:
>>> =
Linux-4.7.1-hardened-gnu-x86_64-Intel-R-_Xeon-R-_CPU_E5-2670_0_@_2.60GHz-w=
ith-gentoo-2.2
>>> KiB Mem:    32907552 total,    786920 free
>>> KiB Swap:          0 total,         0 free
>>> Timestamp of repository gentoo: Tue, 23 Aug 2016 18:15:01 +0000
>>> sh dash 0.5.9
>>> ld GNU ld (Gentoo 2.26.1 p1.0) 2.26.1
>>> app-shells/bash:          4.3_p46::gentoo
>>> dev-lang/perl:            5.24.0-r1::gentoo
>>> dev-lang/python:          2.7.12::gentoo, 3.4.5::gentoo, =
3.5.2::gentoo
>>> dev-util/cmake:           3.6.1::gentoo
>>> dev-util/pkgconfig:       0.29.1::gentoo
>>> sys-apps/baselayout:      2.2-r1::gentoo
>>> sys-apps/openrc:          0.21.3::gentoo
>>> sys-apps/sandbox:         2.10-r2::gentoo
>>> sys-devel/autoconf:       2.13::gentoo, 2.69-r2::gentoo
>>> sys-devel/automake:       1.11.6-r2::gentoo, 1.13.4-r1::gentoo,
>>> 1.14.1-r1::gentoo, 1.15-r2::gentoo
>>> sys-devel/binutils:       2.26.1::gentoo
>>> sys-devel/gcc:            5.4.0::gentoo
>>> sys-devel/gcc-config:     1.8-r1::gentoo
>>> sys-devel/libtool:        2.4.6-r2::gentoo
>>> sys-devel/make:           4.2.1::gentoo
>>> sys-kernel/linux-headers: 4.7::gentoo (virtual/os-headers)
>>> sys-libs/glibc:           2.23-r2::gentoo
>>> Repositories:
>>>=20
>>> gentoo
>>>   location: /usr/portage
>>>   sync-type: rsync
>>>   sync-uri: rsync://rsync.de.gentoo.org/gentoo-portage
>>>   priority: -1000
>>>=20
>>> local_overlay
>>>   location: /usr/local/portage
>>>   masters: gentoo
>>>   priority: 0
>>>=20
>>> deter
>>>   location: /var/lib/layman/deter
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> dotnet
>>>   location: /var/lib/layman/dotnet
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> emery
>>>   location: /var/lib/layman/emery
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> haskell
>>>   location: /var/lib/layman/haskell
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> kde
>>>   location: /var/lib/layman/kde
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> mva
>>>   location: /var/lib/layman/mva
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> palemoon
>>>   location: /var/lib/layman/palemoon
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> qt
>>>   location: /var/lib/layman/qt
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> sunrise
>>>   location: /var/lib/layman/sunrise
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> vapoursynth
>>>   location: /var/lib/layman/vapoursynth
>>>   masters: gentoo
>>>   priority: 50
>>>=20
>>> ACCEPT_KEYWORDS=3D"amd64 ~amd64"
>>> ACCEPT_LICENSE=3D"* -@EULA"
>>> CBUILD=3D"x86_64-pc-linux-gnu"
>>> CFLAGS=3D"-march=3Dnative -O2 -pipe"
>>> CHOST=3D"x86_64-pc-linux-gnu"
>>> CONFIG_PROTECT=3D"/etc /usr/share/config =
/usr/share/gnupg/qualified.txt
>>> /usr/share/i18n/locales"
>>> CONFIG_PROTECT_MASK=3D"/etc/ca-certificates.conf /etc/env.d
>>> /etc/fonts/fonts.conf /etc/gconf /etc/gentoo-release =
/etc/revdep-rebuild
>>> /etc/sandbox.d /etc/terminfo /etc/texmf/language.dat.d
>>> /etc/texmf/language.def.d /etc/texmf/updmap.d /etc/texmf/web2c"
>>> CXXFLAGS=3D"-march=3Dnative -O2 -pipe"
>>> DISTDIR=3D"/var/cache/distfiles"
>>> EMERGE_DEFAULT_OPTS=3D"--ask --ask-enter-invalid --alert =
--keep-going
>>> --quiet-unmerge-warn --quiet-build --quiet-fail
>>> --ignore-built-slot-operator-deps=3Dy --jobs=3D20 --load-average=3D16 =
--tree"
>>> FCFLAGS=3D"-O2 -pipe"
>>> FEATURES=3D"assume-digests binpkg-logs compressdebug
>>> config-protect-if-modified
>>> distlocks ebuild-locks fixlafiles installsources merge-sync news
>>> parallel-fetch preserve-libs protect-owned sandbox sfperms =
splitdebug strict
>>> unknown-features-warn unmerge-logs unmerge-orphans usersandbox =
usersync"
>>> FFLAGS=3D"-O2 -pipe"
>>> GENTOO_MIRRORS=3D"http://de-mirror.org/gentoo/ =
http://gentoo.mneisen.org/
>>> http://mirror.netcologne.de/gentoo/
>>> http://ftp.halifax.rwth-aachen.de/gentoo/
>>> http://ftp.spline.inf.fu-berlin.de/mirrors/gentoo/
>>> http://ftp.uni-erlangen.de/pub/mirrors/gentoo
>>> http://ftp-stud.hs-esslingen.de/pub/Mirrors/gentoo/"
>>> LANG=3D"en_US.UTF-8"
>>> LDFLAGS=3D"-Wl,-O1 -Wl,--as-needed"
>>> MAKEOPTS=3D"--jobs=3D33"
>>> PKGDIR=3D"/usr/portage/packages"
>>> PORTAGE_CONFIGROOT=3D"/"
>>> PORTAGE_RSYNC_OPTS=3D"--recursive --links --safe-links --perms =
--times
>>> --omit-dir-times --compress --force --whole-file --delete --stats
>>> --human-readable --timeout=3D180 --exclude=3D/distfiles =
--exclude=3D/local
>>> --exclude=3D/packages --exclude=3D/.git"
>>> PORTAGE_TMPDIR=3D"/var/tmp"
>>> USE=3D"X a52 aac acl acpi amd64 aspell avx bash-completion bazaar =
berkdb
>>> branding btrfs bzip2 cairo caps cdr cjk clang cli color-management =
cracklib
>>> crypt cuda cvs cxx darcs dri dts dvd dvdr emboss encode exif fam =
ffmpeg
>>> firefox flac fontconfig gdbm gif git glamor gpg gpm gtk guile =
hardened http2
>>> iconv idn ipv6 jbig jpeg jpeg2k justify lcms ldap libnotify =
littlecms
>>> llvm lua
>>> lzma lzo mad mem-scramble mercurial mmx mmxext mng modules mp3 mp4 =
mpeg
>>> multilib ncurses nls nptl numa ogg opencl openexr opengl openmp otr =
pam
>>> pango
>>> pax_kernel pcre pdf perl pie png polarssl ppds python qt qt3support =
qt5
>>> readline ruby sasl savedconfig sdl seccomp session socks socks5 =
spell
>>> sse sse2
>>> sse3 sse4 sse4_1 sse4_2 ssl ssp ssse3 subversion svg systemd tcpd =
theora
>>> threads tiff truetype tta udev unicode urandom usb vim vim-syntax =
vorbis
>>> wavpack wxwidgets x264 xattr xcb xetex xfs xft xml xtpax xvid xz =
zlib zsh
>>> zsh-completion" ABI_X86=3D"64 32" ALSA_CARDS=3D"ali5451 als4000 =
atiixp
>>> atiixp-modem bt87x ca0106 cmipci emu10k1x ens1370 ens1371 es1938 =
es1968
>>> fm801
>>> hda-intel intel8x0 intel8x0m maestro3 trident usb-audio via82xx
>>> via82xx-modem
>>> ymfpci" APACHE2_MODULES=3D"authn_core authz_core socache_shmcb unixd =
actions
>>> alias auth_basic authn_alias authn_anon authn_dbm authn_default =
authn_file
>>> authz_dbm authz_default authz_groupfile authz_host authz_owner =
authz_user
>>> autoindex cache cgi cgid dav dav_fs dav_lock deflate dir disk_cache =
env
>>> expires ext_filter file_cache filter headers include info log_config =
logio
>>> mem_cache mime mime_magic negotiation rewrite setenvif speling =
status
>>> unique_id userdir usertrack vhost_alias" CALLIGRA_FEATURES=3D"krita"
>>> CAMERAS=3D"ptp2" COLLECTD_PLUGINS=3D"df interface irq load memory =
rrdtool swap
>>> syslog" CPU_FLAGS_X86=3D"mmx sse sse2 sse3 ssse3 mmxext sse4 sse4_1 =
sse4_2 avx
>>> aes" DRACUT_MODULES=3D"btrfs" ELIBC=3D"glibc" =
GPSD_PROTOCOLS=3D"ashtech aivdm
>>> earthmate evermore fv18 garmin garmintxt gpsclock itrax mtk3301 nmea =
ntrip
>>> navcom oceanserver oldstyle oncore rtcm104v2 rtcm104v3 sirf =
superstar2
>>> timing
>>> tsip tripmate tnt ublox ubx" GRUB_PLATFORMS=3D"pc" =
INPUT_DEVICES=3D"keyboard
>>> mouse
>>> evdev" KERNEL=3D"linux" L10N=3D"en" LCD_DEVICES=3D"bayrad cfontz =
cfontz633 glk
>>> hd44780 lb216 lcdm001 mtxorb ncurses text"
>>> LIBREOFFICE_EXTENSIONS=3D"presenter-console presenter-minimizer" =
LINGUAS=3D"en"
>>> OFFICE_IMPLEMENTATION=3D"libreoffice" PHP_TARGETS=3D"php5-6"
>>> PYTHON_SINGLE_TARGET=3D"python3_5" PYTHON_TARGETS=3D"python2_7 =
python3_5"
>>> RUBY_TARGETS=3D"ruby20 ruby21 ruby22 ruby23" USERLAND=3D"GNU"
>>> XTABLES_ADDONS=3D"quota2 psd pknock lscan length2 ipv4options ipset =
ipp2p
>>> iface
>>> geoip fuzzy condition tee tarpit sysrq steal rawnat logmark ipmark =
dhcpmac
>>> delude chaos account"
>>> Unset:  CC, CPPFLAGS, CTARGET, CXX, INSTALL_MASK, LC_ALL,
>>> PORTAGE_BUNZIP2_COMMAND, PORTAGE_COMPRESS, PORTAGE_COMPRESS_FLAGS,
>>> PORTAGE_RSYNC_EXTRA_OPTS, USE_PYTHON
>>>=20
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>                       Package Settings
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>=20
>>> sys-boot/grub-9999::gentoo was built with the following:
>>> USE=3D"fonts libzfs multislot nls sdl themes truetype -debug
>>> -device-mapper -doc
>>> -efiemu -mount -static -test" ABI_X86=3D"64" GRUB_PLATFORMS=3D"pc =
-coreboot
>>> -efi-32 -efi-64 -emu -ieee1275 -loongson -multiboot -qemu -qemu-mips =
-uboot
>>> -xen -xen-32"
>>> CFLAGS=3D""
>>> LDFLAGS=3D""
>>>=20
>>>=20
>>>=20
>>>=20
>>>=20
>>>   _______________________________________________________
>>>=20
>>> Reply to this item at:
>>>=20
>>> <http://savannah.gnu.org/bugs/?48885>
>>>=20
>>> _______________________________________________
>>> Message sent via/by Savannah
>>> http://savannah.gnu.org/
>>>=20
>>>=20
>>> _______________________________________________
>>> Bug-grub mailing list
>>> Bug-grub@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/bug-grub
>>=20
>=20
>=20


