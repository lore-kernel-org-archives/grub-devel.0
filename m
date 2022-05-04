Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmIoa-0003q5-7Q
	for mharc-grub-devel@gnu.org; Wed, 04 May 2022 13:29:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39236)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmIoY-0003pg-Pz
 for grub-devel@gnu.org; Wed, 04 May 2022 13:29:26 -0400
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f]:34474)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmIoW-0002cc-HQ
 for grub-devel@gnu.org; Wed, 04 May 2022 13:29:26 -0400
Received: by mail-vk1-xa2f.google.com with SMTP id b81so941027vkf.1
 for <grub-devel@gnu.org>; Wed, 04 May 2022 10:29:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=fNWju7fIFvY3m0P6eikhwF/69FwCkRpmIXVyPxecyyU=;
 b=txPUTWO3cubaRBtHz9SyVxpIgs9Pdt2DknnNs62RAirSXhwLhDmQPV2HCzjgjJYfPq
 59Y8UcS0lhrhazVXeaRKrO8ac3cJuJwiQgeDgQaYKApZi9FL2a/rHzFpMciwJsyDQ493
 4xfCjnAds+a3Ldepux4hEEs0dFtAnLScJh6sdzozt3m4oii+FcGZYcVgmtvmfqhx3wyy
 hgNs581ZTMVgZkqEODRKaW7kIqgTaoalF9WUIrSNyy7dlZGx64J4Po0Q2ALjw4xJ9CeO
 fKfGWmIH3Aa0bPUPis86cj2hHfeSSHJ0oO7gAutn8aq/z/yl3xwDyelYkY1NTA4lvZRb
 WbTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=fNWju7fIFvY3m0P6eikhwF/69FwCkRpmIXVyPxecyyU=;
 b=mhs2OHYOUCnltt8xLsKRL5G6solBy56YOm43x8hKcdEJZ25P9lplnTF/SlIg2CF849
 1+RZv1wq9L6jO3T4IrNmQvILklmeu0ihf44SFFrtyTSdV/ZoSBhcR0OTg4t+ID7nvsjy
 HwJoXOrk6daTwqLGwjbri3PPUL8K+AZcUoo6WXD2ABWMd7ZX9f4VjunHYUkJHcq/68Yx
 /Py8xedt9GQZl2wz3dQdUM3uixO4GXD2R4XbU2URN8m90l6cK/IY+A9TF5yupXSa+2CJ
 A4w2in4MJTIT1VgzqBKvQvaM5OMwUkPRwuI73Uwwk6tNmwJuPk5GrFx1kEDU1/tB8UUO
 8Qcw==
X-Gm-Message-State: AOAM533SCVy3jviekSdLiKK1xKCN0hXdyzVJFHZAoqKd7uDb95OpPFSA
 MT1DkZQ63s1VwhrZpb52xIQ/y7+CeTMrCxOd
X-Google-Smtp-Source: ABdhPJzb2DjVOrbFHtGYdMrdQW/hbCTLL/IbA3+w239AEvif1k+vhAhXNiyxGSG0ndOANsi41WmvWg==
X-Received: by 2002:a05:6122:247:b0:34e:a7a2:fef2 with SMTP id
 t7-20020a056122024700b0034ea7a2fef2mr5546963vko.1.1651685362787; 
 Wed, 04 May 2022 10:29:22 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 r20-20020ab06f54000000b003626f894dd9sm3450379uat.7.2022.05.04.10.29.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 May 2022 10:29:22 -0700 (PDT)
Date: Wed, 4 May 2022 12:25:40 -0500
From: Glenn Washburn <development@efficientek.com>
To: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/3] grub-fs-tester: add luks1 and luks2 support
Message-ID: <20220504122540.0b5231d9@crass-HP-ZBook-15-G2>
In-Reply-To: <20220329103158.4096409-2-pierre-louis.bonicoli@libregerbil.fr>
References: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
 <20220329103158.4096409-2-pierre-louis.bonicoli@libregerbil.fr>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2f;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2f.google.com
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
X-List-Received-Date: Wed, 04 May 2022 17:29:27 -0000

Thanks for the update, I'd like to see this get into master. However,
while this was waiting for review some changes were made to master that
make this need some extra work. I've commented below on that and other
issues.

On Tue, 29 Mar 2022 12:31:56 +0200
Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr> wrote:

> The logical sector size used by LUKS1 is 512 bytes. LUKS2 uses 512 to
> 4069 bytes.
> ---
>  .gitignore                   |  2 ++
>  Makefile.util.def            | 12 ++++++++++
>  tests/luks2_test.in          | 23 ++++++++++++++++++
>  tests/luks_test.in           | 23 ++++++++++++++++++
>  tests/util/grub-fs-tester.in | 46 ++++++++++++++++++++++++++++++++++--
>  5 files changed, 104 insertions(+), 2 deletions(-)
>  create mode 100644 tests/luks2_test.in
>  create mode 100644 tests/luks_test.in
>=20
> diff --git a/.gitignore b/.gitignore
> index f6a1bd051..9f91f4cf4 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -230,6 +230,8 @@ widthspec.bin
>  /lib/libgcrypt-grub
>  /libgrub_a_init.c
>  /lzocompress_test
> +/luks_test
> +/luks2_test
>  /m4/
>  /minixfs_test
>  /missing
> diff --git a/Makefile.util.def b/Makefile.util.def
> index d919c562c..a910faa4c 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -1213,6 +1213,18 @@ script =3D {
>    common =3D tests/syslinux_test.in;
>  };
> =20
> +script =3D {
> +  testcase =3D native;
> +  name =3D luks_test;
> +  common =3D tests/luks_test.in;
> +};
> +
> +script =3D {
> +  testcase =3D native;
> +  name =3D luks2_test;
> +  common =3D tests/luks2_test.in;
> +};
> +
>  program =3D {
>    testcase =3D native;
>    name =3D example_unit_test;
> diff --git a/tests/luks2_test.in b/tests/luks2_test.in
> new file mode 100644
> index 000000000..6a26ba626
> --- /dev/null
> +++ b/tests/luks2_test.in
> @@ -0,0 +1,23 @@
> +#!@BUILD_SHEBANG@
> +
> +set -e
> +
> +if [ "x$EUID" =3D "x" ] ; then
> +  EUID=3D`id -u`
> +fi
> +
> +if [ "$EUID" !=3D 0 ] ; then
> +   exit 99
> +fi
> +
> +if ! which mkfs.ext2 >/dev/null 2>&1; then
> +   echo "mkfs.ext2 not installed; cannot test luks2."
> +   exit 99
> +fi
> +
> +if ! which cryptsetup >/dev/null 2>&1; then
> +   echo "cryptsetup not installed; cannot test luks2."
> +   exit 99
> +fi
> +
> +"@builddir@/grub-fs-tester" luks2
> diff --git a/tests/luks_test.in b/tests/luks_test.in
> new file mode 100644
> index 000000000..1b155e29f
> --- /dev/null
> +++ b/tests/luks_test.in
> @@ -0,0 +1,23 @@
> +#!@BUILD_SHEBANG@
> +
> +set -e
> +
> +if [ "x$EUID" =3D "x" ] ; then
> +  EUID=3D`id -u`
> +fi
> +
> +if [ "$EUID" !=3D 0 ] ; then
> +   exit 99
> +fi
> +
> +if ! which mkfs.ext2 >/dev/null 2>&1; then
> +   echo "mkfs.ext2 not installed; cannot test luks."
> +   exit 99
> +fi
> +
> +if ! which cryptsetup >/dev/null 2>&1; then
> +   echo "cryptsetup not installed; cannot test luks."
> +   exit 99
> +fi
> +
> +"@builddir@/grub-fs-tester" luks
> diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> index 65633c7f8..709927f5c 100644
> --- a/tests/util/grub-fs-tester.in
> +++ b/tests/util/grub-fs-tester.in
> @@ -15,7 +15,12 @@ XORRISOFS_CHARSET=3D"-input-charset UTF-8 -output-char=
set UTF-8"
> =20
>  # This wrapper is to ease insertion of valgrind or time statistics
>  run_it () {
> -    LC_ALL=3DC "$GRUBFSTEST" "$@"
> +    case x"$fs" in
> +    xluks*)
> +	LC_ALL=3DC echo -n pass | "$GRUBFSTEST" -C "$@";;

I wasn't looking at the totality of the changes and code when I made m
previous comment about doing this where run_grubfstest was called. So
I'll revoke the previous comment. However, I think this should be done
inside run_grubfstest() instead of here.

> +    *)
> +	LC_ALL=3DC "$GRUBFSTEST" "$@";;
> +    esac
>  }
> =20
>  range() {
> @@ -48,6 +53,8 @@ run_grubfstest () {
>  MINLOGSECSIZE=3D9
>  MAXLOGSECSIZE=3D9
>  case x"$fs" in
> +    xluks2*)

I don't think we need the '*' here.

> +	MAXLOGSECSIZE=3D12;;
>      xntfs*)
>  	MINLOGSECSIZE=3D8
>  	MAXLOGSECSIZE=3D12;;
> @@ -335,7 +342,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSE=
CSIZE" 1); do
>  		    #FSLABEL=3D"g;/_=C3=A9=F0=AF=A6=9B=F0=AF=A6=9D=F0=9F=98=81=D0=BA=
=D0=B8=D1=82 u"
>  		    ;;
>  		# FS LIMITATION: reiserfs, extN and jfs label is at most 16 UTF-8 char=
acters
> -		x"reiserfs_old" | x"reiserfs" | x"ext"* | x"lvm"* | x"mdraid"* | x"jfs=
" | x"jfs_caseins")
> +		x"reiserfs_old" | x"reiserfs" | x"ext"* | x"lvm"* | x"luks"* | x"mdrai=
d"* | x"jfs" | x"jfs_caseins")
>  		    FSLABEL=3D"g;/=C3=A9=D1=82 =F0=AF=A6=9B=F0=9F=98=81";;
>  		# FS LIMITATION: No underscore, space, semicolon, slash or internation=
al characters in UFS* in label. Limited to 32 UTF-8 characters
>  		x"ufs1" | x"ufs1_sun" | x"ufs2")
> @@ -804,6 +811,12 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGS=
ECSIZE" 1); do
>  		    MOUNTDEVICE=3D"/dev/mapper/grub_test-testvol"
>  		    MOUNTFS=3Dext2
>  		    "mkfs.ext2" -L "$FSLABEL" -q "${MOUNTDEVICE}"  ;;
> +		x"luks"*)
> +		    echo -n pass | cryptsetup luksFormat --type $fs --sector-size $SEC=
SIZE --pbkdf pbkdf2 $LODEVICE
> +		    echo -n pass | cryptsetup open $LODEVICE grub_luks_test

Small nit, I'd like to see grub_luks_test be a shell variable defined
at the top and made reasonably unique per test run. As it is now, two
simultaneous test runs of LUKS* will use the same device, not what we
want. I'm thinking this is fine as is for now and I'll create a patch
after this is merged to do that.

> +		    MOUNTDEVICE=3D"/dev/mapper/grub_luks_test"
> +		    MOUNTFS=3Dext2
> +		    "mkfs.ext2" -L "$FSLABEL" -q "${MOUNTDEVICE}"  ;;
>  		xf2fs)
>  		    "mkfs.f2fs" -l "$FSLABEL" -q "${MOUNTDEVICE}" ;;
>  		xnilfs2)
> @@ -916,6 +929,20 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGS=
ECSIZE" 1); do
>  		    GRUBDEVICE=3D"mduuid/`mdadm --detail --export $MOUNTDEVICE | grep =
MD_UUID=3D|sed 's,MD_UUID=3D,,g;s,:,,g'`";;
>  		xlvm*)
>  		    GRUBDEVICE=3D"lvm/grub_test-testvol";;
> +		xluks*)
> +		    if test x"$fs" =3D xluks2 && ! (cryptsetup luksDump --dump-json-me=
tadata $LODEVICE | grep -q "\"sector_size\":$SECSIZE"); then

Use --debug-json instead of --dump-json-metadata because the latter is
not available for cryptsetup version 2.3.7 which is what is available on
Debian 11, the test system target machine.

> +			    echo "Unexpected sector size for $LODEVICE (expected: $SECSIZE)"
> +			    exit 1

When this fails, there is no code to cleanup /dev/mapper/grub_luks_test,
the LUKS mapping. In master there is now a way to do this in the
cleanup() function near the top. Code should be added similar to ZFS
which tries to remove/close the LUKS device if it exists.

> +		    fi
> +
> +		    uuid=3D$(cryptsetup luksUUID $LODEVICE | tr -d '-')
> +		    probe_uuid=3D$(@builddir@/grub-probe --device $MOUNTDEVICE --targe=
t=3Dcryptodisk_uuid)

These variable should be upper case to follow the (mostly) convention.
Also I would rather have @builddir@/grub-probe be $GRUBPROBE and set at
the top where GRUBFSTEST is set.

> +		    if [ x"$uuid" !=3D x"$probe_uuid" ]; then
> +			echo "$fs probe command FAIL"

This instead should be:
  echo "UUID FAIL"
  echo "$UUID"
  echo "$PROBE_UUID"

> +			exit 1
> +		    fi
> +		    GRUBDEVICE=3D"cryptouuid/${uuid}"

s/uuid/UUID/

> +		    ;;
>  	    esac
>  	    GRUBDIR=3D"($GRUBDEVICE)"
>  	    case x"$fs" in
> @@ -1071,6 +1098,15 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLO=
GSECSIZE" 1); do
>  		    sleep 1
>  		    vgchange -a n grub_test
>  		    ;;
> +		xluks*)
> +		    for try in $(range 0 20 1); do
> +			if umount "$MNTPOINTRW" ; then
> +			    break;
> +			fi
> +		    done
> +		    UMOUNT_TIME=3D$(date -u "+%Y-%m-%d %H:%M:%S")
> +		    cryptsetup close grub_luks_test
> +		    ;;
>  		xmdraid*)
>  		    sleep 1
>  		    for try in $(range 0 20 1); do
> @@ -1117,6 +1153,9 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOG=
SECSIZE" 1); do
>  		    vgchange -a y grub_test
>  		    sleep 1
>  		    mount -t "$MOUNTFS" "${MOUNTDEVICE}" "$MNTPOINTRO" -o ${MOUNTOPTS}=
${SELINUXOPTS}ro ;;
> +		xluks*)
> +		    echo -n pass | cryptsetup open $LODEVICE grub_luks_test
> +		    mount -t "$MOUNTFS" "${MOUNTDEVICE}" "$MNTPOINTRO" -o ${MOUNTOPTS}=
${SELINUXOPTS}ro ;;

After rebasing to master, there should be a line 'MOUNTS=3D"$MOUNTS
$MNTPOINTRO"', like the cases around it.

>  		xmdraid*)
>  		    mdadm --assemble /dev/md/"${fs}_$NDEVICES" $LODEVICES
>  		    sleep 1
> @@ -1558,6 +1597,9 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOG=
SECSIZE" 1); do
>  		    vgchange -a n grub_test
>  		    sleep 1
>  		    ;;
> +		xluks*)
> +		    cryptsetup close grub_luks_test
> +		    ;;
>  	    esac
>  	    case x"$fs" in
>  		x"tarfs" | x"cpio_"* | x"iso9660" | xrockridge | xjoliet | xrockridge_=
joliet | x"ziso9660" | x"romfs" | x"squash4_"* | x"iso9660_1999" | xrockrid=
ge_1999 | xjoliet_1999 | xrockridge_joliet_1999) ;;

Glenn

