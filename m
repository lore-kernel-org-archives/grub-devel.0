Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1XNF-0006rd-Js
	for mharc-grub-devel@gnu.org; Wed, 15 Jun 2022 14:04:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46284)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1XNC-0006r3-VY
 for grub-devel@gnu.org; Wed, 15 Jun 2022 14:04:11 -0400
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34]:44905)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1XNA-0008Qn-AB
 for grub-devel@gnu.org; Wed, 15 Jun 2022 14:04:10 -0400
Received: by mail-qv1-xf34.google.com with SMTP id b8so3742659qvi.11
 for <grub-devel@gnu.org>; Wed, 15 Jun 2022 11:04:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=V/6thOxkNOh7OZTlO1t1J9HFOSm3yzycrda4KzDh77M=;
 b=yoiX0OEXeeZBHZYN0tzbyJ8reUwiw5NmCWwsxz0cTNbbO2jahaqtDiUhj/El//quV0
 iIFFIE9BLKwThiH28YQo51M/1tTZP7PmqT/5EOFp6mAsIpvb20ZfkO/oFXeV1I1cd2N/
 9g84mLCwIslIwYImqloOhJ+ZbIyOzpTObmoKwMbnge3bm0xDvynBa6pRZzpCpeEATqhz
 NRqt4SMKX2aH5liJ59/ZCdP9mlzuoxrO6rgaExQdLFv/eqm8YiwwbizvyN7/zyeaSMAD
 th8OYLJxBolunm93cdqg0bJAcHvP3RMIqCqrlqjCrnezhTk2tMB0wQDFwdJ8oO9JznoG
 Mu7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=V/6thOxkNOh7OZTlO1t1J9HFOSm3yzycrda4KzDh77M=;
 b=uhYoYWkjswGFJiJWzpi2PWflGcRVuQROfw7SeLgbhTv2GXqSxCUlf/DvZzolC/wfaH
 Yl3xZuBIPyEyHYdAt7AhaA6CThDBOhA6fhMs23UHEbjEt31aithjuRacIyKS2xuySkuy
 23Sh2sUM5g3r/mLw03D85AoQyq0ngIp0jzzfA0nO1HRPzUyJEl6cZIQU8UJ+9GZiVik9
 9wgodJ8ESnrWFk3+kYp4qGeEQV/ojfZOTsPKRn8LWAw0kmpURR3Xtv2wtl5ZAK5aiuhN
 yUu72SUmcOqKTQbSsAzlrpDtpcZiJFgYKVt+P1ykL6G+acV1FYKXjGzikVw0qQqTwDXz
 LuNg==
X-Gm-Message-State: AJIora8KpvyCytybdD50NzpaJhhk8etgGxwVLXD3cKwQUjn10yTswhH8
 8VkxAd0G7qVt7dkPti/XDW4aLAsFFFZUTw==
X-Google-Smtp-Source: AGRyM1tIYYpsW/bgLbmM6dI3x3bUGlBWM8H0rhzI66Pv0A37me/LBnqvB33hw81pKW8pVLEsZWuMFQ==
X-Received: by 2002:a05:622a:44e:b0:305:252e:6807 with SMTP id
 o14-20020a05622a044e00b00305252e6807mr724766qtx.440.1655316245511; 
 Wed, 15 Jun 2022 11:04:05 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 184-20020a3706c1000000b006a5d4f32e5dsm12178494qkg.128.2022.06.15.11.04.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Jun 2022 11:04:05 -0700 (PDT)
Date: Wed, 15 Jun 2022 13:03:57 -0500
From: Glenn Washburn <development@efficientek.com>
To: Fabian Vogt <fvogt@suse.de>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, Pierre-Louis
 Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
Subject: Re: [PATCH v3] grub-fs-tester: Add luks1 and luks2 support
Message-ID: <20220615130357.368f427f@crass-HP-ZBook-15-G2>
In-Reply-To: <11998985.O9o76ZdvQC@linux-e202.suse.de>
References: <20220615024303.59354-1-development@efficientek.com>
 <11998985.O9o76ZdvQC@linux-e202.suse.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::f34;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf34.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Jun 2022 18:04:11 -0000

On Wed, 15 Jun 2022 11:43:25 +0200
Fabian Vogt <fvogt@suse.de> wrote:

> Hi,
>=20
> Am Mittwoch, 15. Juni 2022, 04:43:03 CEST schrieb Glenn Washburn:
> > From: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
> >=20
> > The logical sector size used by LUKS1 is 512 bytes and LUKS2 uses 512 to
> > 4069 bytes. The deafualt password used is "pass", but can be overridden
> > by setting the PASS environment variable. The device mapper name is set
> > to the name of the temp directory so that its easy to corrolate device
> > mapper name with a particular test run. Also since this name is unique
> > per test run, multiple simultaneous test runs are allowed.
> >=20
> > Note that cryptsetup is passing the --disable-locks parameter to allow
> > cryptsetup run successfully when /run/lock/cryptsetup is not accessible.
> > Since the device mapper name is unique per test run, there is no need to
> > worry about locking the device to serialize access.
> >=20
> > Signed-off-by: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil=
.fr>
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> > This is a heavily modified version of Pierre-Louis's v2 patch. It has b=
een
> > tested with Fabian's v3 and Josselin's v4 series. Some notable differen=
ces
> > from the previous version:
> >  * Rebase on to master accounting for cleanup() changes
> >  * Allow multple tests runs to run simultaneously
> >  * Allow specifying alternate password with environment variable
> >  * Fixed bug in previous version where LC_ALL=3DC was being set for ech=
o and
> >    not run_it
> >  * Make output on UUID fail consistent with other filesystems
> >  * Allow tests to work with older cryptsetups
> >  * Fixed bug where luks1 tests were actually testing luks2
> >  * Address my review comments
> >=20
> > Note: The luks2 test will fail without some form of working grub-probe
> > support for luks2. This patch is independent of the above mentioned
> > patch series, will apply without them just fine, and can be reviewed
> > independently.
> >=20
> > Glenn
> > ---
> >  .gitignore                   |  2 ++
> >  Makefile.util.def            | 12 ++++++++
> >  tests/luks1_test.in          | 23 +++++++++++++++
> >  tests/luks2_test.in          | 23 +++++++++++++++
> >  tests/util/grub-fs-tester.in | 57 ++++++++++++++++++++++++++++++++++--
> >  5 files changed, 115 insertions(+), 2 deletions(-)
> >  create mode 100644 tests/luks1_test.in
> >  create mode 100644 tests/luks2_test.in
> >=20
> > diff --git a/.gitignore b/.gitignore
> > index f6a1bd051..4064d3d1e 100644
> > --- a/.gitignore
> > +++ b/.gitignore
> > @@ -230,6 +230,8 @@ widthspec.bin
> >  /lib/libgcrypt-grub
> >  /libgrub_a_init.c
> >  /lzocompress_test
> > +/luks1_test
> > +/luks2_test
> >  /m4/
> >  /minixfs_test
> >  /missing
> > diff --git a/Makefile.util.def b/Makefile.util.def
> > index d919c562c..3f1162b76 100644
> > --- a/Makefile.util.def
> > +++ b/Makefile.util.def
> > @@ -1213,6 +1213,18 @@ script =3D {
> >    common =3D tests/syslinux_test.in;
> >  };
> > =20
> > +script =3D {
> > +  testcase =3D native;
> > +  name =3D luks1_test;
> > +  common =3D tests/luks1_test.in;
> > +};
> > +
> > +script =3D {
> > +  testcase =3D native;
> > +  name =3D luks2_test;
> > +  common =3D tests/luks2_test.in;
> > +};
> > +
> >  program =3D {
> >    testcase =3D native;
> >    name =3D example_unit_test;
> > diff --git a/tests/luks1_test.in b/tests/luks1_test.in
> > new file mode 100644
> > index 000000000..cd28fd714
> > --- /dev/null
> > +++ b/tests/luks1_test.in
> > @@ -0,0 +1,23 @@
> > +#!@BUILD_SHEBANG@
> > +
> > +set -e
> > +
> > +if [ "x$EUID" =3D "x" ] ; then
> > +  EUID=3D`id -u`
> > +fi
> > +
> > +if [ "$EUID" !=3D 0 ] ; then
> > +   exit 99
> > +fi
> > +
> > +if ! which mkfs.ext2 >/dev/null 2>&1; then
> > +   echo "mkfs.ext2 not installed; cannot test luks."
> > +   exit 99
> > +fi
> > +
> > +if ! which cryptsetup >/dev/null 2>&1; then
> > +   echo "cryptsetup not installed; cannot test luks."
> > +   exit 99
> > +fi
> > +
> > +"@builddir@/grub-fs-tester" luks1
> > diff --git a/tests/luks2_test.in b/tests/luks2_test.in
> > new file mode 100644
> > index 000000000..6a26ba626
> > --- /dev/null
> > +++ b/tests/luks2_test.in
> > @@ -0,0 +1,23 @@
> > +#!@BUILD_SHEBANG@
> > +
> > +set -e
> > +
> > +if [ "x$EUID" =3D "x" ] ; then
> > +  EUID=3D`id -u`
> > +fi
> > +
> > +if [ "$EUID" !=3D 0 ] ; then
> > +   exit 99
> > +fi
> > +
> > +if ! which mkfs.ext2 >/dev/null 2>&1; then
> > +   echo "mkfs.ext2 not installed; cannot test luks2."
> > +   exit 99
> > +fi
> > +
> > +if ! which cryptsetup >/dev/null 2>&1; then
> > +   echo "cryptsetup not installed; cannot test luks2."
> > +   exit 99
> > +fi
> > +
> > +"@builddir@/grub-fs-tester" luks2
> > diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> > index 43f6175c3..e488c0e41 100644
> > --- a/tests/util/grub-fs-tester.in
> > +++ b/tests/util/grub-fs-tester.in
> > @@ -6,6 +6,7 @@ export BLKID_FILE=3D/dev/null
> >  fs=3D"$1"
> > =20
> >  GRUBFSTEST=3D"@builddir@/grub-fstest"
> > +GRUBPROBE=3D"@builddir@/grub-probe"
> > =20
> >  tempdir=3D`mktemp -d "${TMPDIR:-/tmp}/${0##*/}.$(date '+%Y%m%d%H%M%S%N=
').${fs}.XXX"` ||
> >  { echo "Failed to make temporary directory"; exit 99; }
> > @@ -13,6 +14,8 @@ tempdir=3D`mktemp -d "${TMPDIR:-/tmp}/${0##*/}.$(date=
 '+%Y%m%d%H%M%S%N').${fs}.XXX
> >  # xorriso -as mkisofs options to ignore locale when processing file na=
mes and
> >  # FSLABEL. This is especially needed for the conversion to Joliet UCS-=
2.
> >  XORRISOFS_CHARSET=3D"-input-charset UTF-8 -output-charset UTF-8"
> > +DMNAME=3D"${tempdir##*/}"
> > +PASS=3D"${PASS:-pass}"
> > =20
> >  MOUNTS=3D
> >  LODEVICES=3D
> > @@ -28,6 +31,10 @@ cleanup() {
> >  	umount "$i" || :
> >      done
> > =20
> > +    if [ -e /dev/mapper/"$DMNAME" ]; then
> > +	cryptsetup close --disable-locks "$DMNAME"
> > +    fi
> > +
> >      for lodev in $LODEVICES; do
> >  	local i=3D600
> >  	while losetup -l -O NAME | grep -q "^$lodev\$"; do
> > @@ -68,7 +75,12 @@ run_grubfstest () {
> >  	need_images=3D"$need_images $FSIMAGEP${i}.img";
> >      done
> > =20
> > -    run_it -c $NEED_IMAGES_N $need_images  "$@"
> > +    case x"$fs" in
> > +	xluks*)
> > +	    echo -n "$PASS" | run_it -C -c $NEED_IMAGES_N $need_images  "$@";;
> > +	*)
> > +	    run_it -c $NEED_IMAGES_N $need_images  "$@";;
> > +    esac
> >  }
> > =20
> >  # OS LIMITATION: GNU/Linux has no AFS support, so we use a premade ima=
ge and a reference tar file. I.a. no multiblocksize test
> > @@ -76,6 +88,8 @@ run_grubfstest () {
> >  MINLOGSECSIZE=3D9
> >  MAXLOGSECSIZE=3D9
> >  case x"$fs" in
> > +    xluks2)
> > +	MAXLOGSECSIZE=3D12;;
> >      xntfs*)
> >  	MINLOGSECSIZE=3D8
> >  	MAXLOGSECSIZE=3D12;;
> > @@ -363,7 +377,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOG=
SECSIZE" 1); do
> >  		    #FSLABEL=3D"g;/_=C3=A9=F0=AF=A6=9B=F0=AF=A6=9D=F0=9F=98=81=D0=BA=
=D0=B8=D1=82 u"
> >  		    ;;
> >  		# FS LIMITATION: reiserfs, extN and jfs label is at most 16 UTF-8 ch=
aracters
> > -		x"reiserfs_old" | x"reiserfs" | x"ext"* | x"lvm"* | x"mdraid"* | x"j=
fs" | x"jfs_caseins")
> > +		x"reiserfs_old" | x"reiserfs" | x"ext"* | x"lvm"* | x"luks"* | x"mdr=
aid"* | x"jfs" | x"jfs_caseins")
> >  		    FSLABEL=3D"g;/=C3=A9=D1=82 =F0=AF=A6=9B=F0=9F=98=81";;
> >  		# FS LIMITATION: No underscore, space, semicolon, slash or internati=
onal characters in UFS* in label. Limited to 32 UTF-8 characters
> >  		x"ufs1" | x"ufs1_sun" | x"ufs2")
> > @@ -832,6 +846,12 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLO=
GSECSIZE" 1); do
> >  		    MOUNTDEVICE=3D"/dev/mapper/grub_test-testvol"
> >  		    MOUNTFS=3Dext2
> >  		    "mkfs.ext2" -L "$FSLABEL" -q "${MOUNTDEVICE}"  ;;
> > +		x"luks"*)
> > +		    echo -n "$PASS" | cryptsetup luksFormat --type "$fs" --sector-si=
ze $SECSIZE --pbkdf pbkdf2 --disable-locks $LODEVICE
>=20
> With the default "pass" password this fails here due to pwquality checks.
> Can you add "--force-password"? With that it works fine here, both LUKS1 =
and
> with the required patches also LUKS2.

Yes, I can, but I'm curious why I'm not seeing this. What version of
cryptsetup are you using and for what distro?

Glenn

>=20
> Thanks,
> Fabian
>=20
> > +		    echo -n "$PASS" | cryptsetup open --disable-locks $LODEVICE "$DM=
NAME"
> > +		    MOUNTDEVICE=3D"/dev/mapper/${DMNAME}"
> > +		    MOUNTFS=3Dext2
> > +		    "mkfs.ext2" -L "$FSLABEL" -q "${MOUNTDEVICE}"  ;;
> >  		xf2fs)
> >  		    "mkfs.f2fs" -l "$FSLABEL" -q "${MOUNTDEVICE}" ;;
> >  		xnilfs2)
> > @@ -944,6 +964,22 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLO=
GSECSIZE" 1); do
> >  		    GRUBDEVICE=3D"mduuid/`mdadm --detail --export $MOUNTDEVICE | gre=
p MD_UUID=3D|sed 's,MD_UUID=3D,,g;s,:,,g'`";;
> >  		xlvm*)
> >  		    GRUBDEVICE=3D"lvm/grub_test-testvol";;
> > +		xluks*)
> > +		    if test x"$fs" =3D xluks2 && ! (cryptsetup luksDump --debug-json=
 --disable-locks $LODEVICE | grep -q "\"sector_size\":$SECSIZE"); then
> > +			    echo "Unexpected sector size for $LODEVICE (expected: $SECSIZE)"
> > +			    exit 1
> > +		    fi
> > +
> > +		    UUID=3D$(cryptsetup luksUUID --disable-locks $LODEVICE | tr -d '=
-')
> > +		    PROBE_UUID=3D$("$GRUBPROBE" --device $MOUNTDEVICE --target=3Dcry=
ptodisk_uuid)
> > +		    if [ x"$UUID" !=3D x"$PROBE_UUID" ]; then
> > +			echo "UUID FAIL"
> > +			echo "$UUID"
> > +			echo "$PROBE_UUID"
> > +			exit 1
> > +		    fi
> > +		    GRUBDEVICE=3D"cryptouuid/${UUID}"
> > +		    ;;
> >  	    esac
> >  	    GRUBDIR=3D"($GRUBDEVICE)"
> >  	    case x"$fs" in
> > @@ -1102,6 +1138,15 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAX=
LOGSECSIZE" 1); do
> >  		    sleep 1
> >  		    vgchange -a n grub_test
> >  		    ;;
> > +		xluks*)
> > +		    for try in $(range 0 20 1); do
> > +			if umount "$MNTPOINTRW" ; then
> > +			    break;
> > +			fi
> > +		    done
> > +		    UMOUNT_TIME=3D$(date -u "+%Y-%m-%d %H:%M:%S")
> > +		    cryptsetup close --disable-locks "$DMNAME"
> > +		    ;;
> >  		xmdraid*)
> >  		    sleep 1
> >  		    for try in $(range 0 20 1); do
> > @@ -1152,6 +1197,11 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAX=
LOGSECSIZE" 1); do
> >  		    mount -t "$MOUNTFS" "${MOUNTDEVICE}" "$MNTPOINTRO" -o ${MOUNTOPT=
S}${SELINUXOPTS}ro
> >  		    MOUNTS=3D"$MOUNTS $MNTPOINTRO"
> >  		    ;;
> > +		xluks*)
> > +		    echo -n "$PASS" | cryptsetup open --disable-locks $LODEVICE "$DM=
NAME"
> > +		    mount -t "$MOUNTFS" "${MOUNTDEVICE}" "$MNTPOINTRO" -o ${MOUNTOPT=
S}${SELINUXOPTS}ro
> > +		    MOUNTS=3D"$MOUNTS $MNTPOINTRO"
> > +		    ;;
> >  		xmdraid*)
> >  		    mdadm --assemble /dev/md/"${fs}_$NDEVICES" $LODEVICES
> >  		    sleep 1
> > @@ -1600,6 +1650,9 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXL=
OGSECSIZE" 1); do
> >  		    vgchange -a n grub_test
> >  		    sleep 1
> >  		    ;;
> > +		xluks*)
> > +		    cryptsetup close --disable-locks "$DMNAME"
> > +		    ;;
> >  	    esac
> >  	    case x"$fs" in
> >  		x"tarfs" | x"cpio_"* | x"iso9660" | xrockridge | xjoliet | xrockridg=
e_joliet | x"ziso9660" | x"romfs" | x"squash4_"* | x"iso9660_1999" | xrockr=
idge_1999 | xjoliet_1999 | xrockridge_joliet_1999) ;;
> >=20
>=20
>=20
>=20
>=20

