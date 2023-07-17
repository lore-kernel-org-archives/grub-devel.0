Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qLFMf-0002nP-Mz
	for mharc-grub-devel@gnu.org; Sun, 16 Jul 2023 23:57:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qLFMe-0002n6-On
 for grub-devel@gnu.org; Sun, 16 Jul 2023 23:57:36 -0400
Received: from mail-il1-x12f.google.com ([2607:f8b0:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qLFMc-0002KA-Ug
 for grub-devel@gnu.org; Sun, 16 Jul 2023 23:57:36 -0400
Received: by mail-il1-x12f.google.com with SMTP id
 e9e14a558f8ab-3459baa237bso26273395ab.3
 for <grub-devel@gnu.org>; Sun, 16 Jul 2023 20:57:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689566253;
 x=1692158253; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=O3SJkIobmHcr8YGRZP03CSsZrsPi4qcHxsf/JazM6zA=;
 b=SditN6K/INLRebTYH85MvZA0uiPnQcR7wQI1+NM9T4tPMkiHu0Cb/dgg0WxS5SOpDO
 m5wJ/pVjbvirmQbjjtc2g3FlqPE/jXMVX3h0LC9QARPl9Cs8Hv9M1J56sWzI6J0hvS05
 bdCNnWqUnm0HwRAkHsLw7JvHXuufXE34vS8K82dqRq3tH/mJe1+pVo88lsdvp8BQmKGh
 2sGfnGC2FSFvtcOV6/tMP8vB7rbTm0/DaolDN9YFfbQXRB1e2u69r/KwKBmfwKhh/2rH
 eUtNWJRUJBNySYqbIHHDdvU/KJjtkCrj4xGnx5K8bJts7jTG9dycfAT4x6rxObw/Q9sF
 ssPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689566253; x=1692158253;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=O3SJkIobmHcr8YGRZP03CSsZrsPi4qcHxsf/JazM6zA=;
 b=MnKlZ3RNoS3jfYsh0a3axCqyu7ae8W2JMfcivI8MO0itu11So/zD3aHRulqhk1JQ2V
 u/U8gN7i0aB3GGM5sJsgaklMC2/BuxhD3IRFWq99Sa8CXbu0fsdJbFjn1VkM4KFuFFvh
 vqOyfeEyQ+72Gu7I5s5A3IyuR8WZljujBcBpp8fa4sQT3ZYQrQV9066SR6h9OfKfnGm3
 zrqZVANtvBV0pBGQikyIWHgaW5uHBZoNEWncLjwfTSkWGArXkdIZsDC54P1y5DgBn4No
 QMT+uxj4+cd584DUo5fGRBQCC5ENpk7S7GVlKho2hRxcindBLQ0jIjIvl9kBrDXN6s5M
 /LfQ==
X-Gm-Message-State: ABy/qLYk4JrU/QWKEAseSsD4Ir8ndNHLZmETJFs2XUrAgGgIs9I0ZBsW
 oRc2HRCNif+XQS0kwseRVxxcOA==
X-Google-Smtp-Source: APBJJlGopIYJdxB0AYwfsszZdy9+lpnWj2Jt8TFsjIozUZ4bDR8N5phov6koO6sjh/1Tc2rPvWt+Bg==
X-Received: by 2002:a92:cf05:0:b0:345:c769:3bd3 with SMTP id
 c5-20020a92cf05000000b00345c7693bd3mr11221083ilo.7.1689566253245; 
 Sun, 16 Jul 2023 20:57:33 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([204.13.164.84])
 by smtp.gmail.com with ESMTPSA id
 h12-20020a92d84c000000b0034267d3fcc5sm4516177ilq.55.2023.07.16.20.57.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 16 Jul 2023 20:57:33 -0700 (PDT)
Date: Sun, 16 Jul 2023 22:57:24 -0500
From: Glenn Washburn <development@efficientek.com>
To: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 hsiangkao@linux.alibaba.com, jefflexu@linux.alibaba.com
Subject: Re: [PATCH 2/2] fs/erofs: Add tests for EROFS in grub-fs-tester
Message-ID: <20230716225724.2e308308@crass-HP-ZBook-15-G2>
In-Reply-To: <20230716160329.24991-1-zhaoyifan@sjtu.edu.cn>
References: <20230716160329.24991-1-zhaoyifan@sjtu.edu.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::12f;
 envelope-from=development@efficientek.com; helo=mail-il1-x12f.google.com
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
X-List-Received-Date: Mon, 17 Jul 2023 03:57:37 -0000

On Mon, 17 Jul 2023 00:03:27 +0800
Yifan Zhao <zhaoyifan@sjtu.edu.cn> wrote:

> In this patch, three tests of EROFS are introduced and they cover
> compact, extended and chunk-based inodes, respectively.
>=20
> The current release of erofs_utils does not support variable block sizes
> yet. We will add the corresponding test cases once a subsequent version
> is released.
>=20
> Signed-off-by: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
> ---
> To test erofs, run `make TESTS=3Derofs_test check` (maybe need sudo).
>=20
>  .gitignore                   |  1 +
>  Makefile.util.def            |  6 ++++++
>  tests/erofs_test.in          | 20 ++++++++++++++++++++
>  tests/util/grub-fs-tester.in | 32 +++++++++++++++++++++++++-------
>  4 files changed, 52 insertions(+), 7 deletions(-)
>  create mode 100644 tests/erofs_test.in
>=20
> diff --git a/.gitignore b/.gitignore
> index 11fcecf5c..4c1f91db8 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -104,6 +104,7 @@ widthspec.bin
>  /docs/version-dev.texi
>  /docs/version.texi
>  /ehci_test
> +/erofs_test
>  /example_grub_script_test
>  /example_scripted_test
>  /example_unit_test
> diff --git a/Makefile.util.def b/Makefile.util.def
> index ca2a32a7f..4d6125c1b 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -764,6 +764,12 @@ script =3D {
>    dependencies =3D 'garbage-gen$(BUILD_EXEEXT)';
>  };
> =20
> +script =3D {
> +  testcase =3D native;
> +  name =3D erofs_test;
> +  common =3D tests/erofs_test.in;
> +};
> +
>  script =3D {
>    testcase =3D native;
>    name =3D ext234_test;
> diff --git a/tests/erofs_test.in b/tests/erofs_test.in
> new file mode 100644
> index 000000000..51111627a
> --- /dev/null
> +++ b/tests/erofs_test.in
> @@ -0,0 +1,20 @@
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
> +if ! which mkfs.erofs >/dev/null 2>&1; then
> +   echo "mkfs.erofs not installed; cannot test erofs."
> +   exit 99
> +fi
> +
> +"@builddir@/grub-fs-tester" erofs_compact
> +"@builddir@/grub-fs-tester" erofs_extended
> +"@builddir@/grub-fs-tester" erofs_chunk
> diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> index ea8b2d1f6..9d643a7b6 100644
> --- a/tests/util/grub-fs-tester.in
> +++ b/tests/util/grub-fs-tester.in
> @@ -227,6 +227,10 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGS=
ECSIZE" 1); do
>  	xsquash*)
>  	    MINBLKSIZE=3D4096
>  	    MAXBLKSIZE=3D1048576;;
> +	x"erofs_"*)
> +		MINBLKSIZE=3D4096
> +		MAXBLKSIZE=3D4096
> +		;;
>  	xxfs|xf2fs)
>  	    MINBLKSIZE=3D$SECSIZE
>  	    # OS Limitation: GNU/Linux doesn't accept > 4096
> @@ -382,8 +386,8 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSE=
CSIZE" 1); do
>  		    FSLABEL=3D"g;/_=C3=A9=E4=8F=8C=E4=90=93=E4=8F=95=E4=8E=9B=E4=8E=BE=
=E4=8F=B4=D0=BA=D0=B8=D1=82 u"
>  		    #FSLABEL=3D"g;/_=C3=A9=F0=AF=A6=9B=F0=AF=A6=9D=F0=9F=98=81=D0=BA=
=D0=B8=D1=82 u"
>  		    ;;
> -		# FS LIMITATION: reiserfs, extN and jfs label is at most 16 UTF-8 char=
acters
> -		x"reiserfs_old" | x"reiserfs" | x"ext"* | x"lvm"* | x"luks"* | x"mdrai=
d"* | x"jfs" | x"jfs_caseins")
> +		# FS LIMITATION: reiserfs, extN, jfs and erofs label is at most 16 UTF=
-8 characters
> +		x"reiserfs_old" | x"reiserfs" | x"ext"* | x"lvm"* | x"luks"* | x"mdrai=
d"* | x"jfs" | x"jfs_caseins" | x"erofs_"*)
>  		    FSLABEL=3D"g;/=C3=A9=D1=82 =F0=AF=A6=9B=F0=9F=98=81";;
>  		# FS LIMITATION: No underscore, space, semicolon, slash or internation=
al characters in UFS* in label. Limited to 32 UTF-8 characters
>  		x"ufs1" | x"ufs1_sun" | x"ufs2")
> @@ -661,7 +665,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSE=
CSIZE" 1); do
>  		x"tarfs" | x"cpio_"*| x"ziso9660" | x"romfs" | x"squash4_"*\
>  		    | x"iso9660" | xjoliet | xrockridge | xrockridge_joliet \
>  		    | x"iso9660_1999" | xjoliet_1999 | xrockridge_1999 \
> -		    | xrockridge_joliet_1999)
> +		    | xrockridge_joliet_1999 | x"erofs_"*)
>  		    MNTPOINTRW=3D"$MASTER"
>  		    MNTPOINTRO=3D"$MASTER"
>  		    mkdir -p "$MASTER";;
> @@ -805,7 +809,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSE=
CSIZE" 1); do
>  		    sleep 1
>  		    "zfs" create "$FSLABEL"/"grub fs"
>  		    sleep 1;;
> -		x"tarfs" | x"cpio_"* | x"iso9660" | xjoliet | xrockridge | xrockridge_=
joliet | x"iso9660_1999" | xjoliet_1999 | xrockridge_1999 | xrockridge_joli=
et_1999 | x"ziso9660" | x"romfs" | x"squash4_"*)
> +		x"tarfs" | x"cpio_"* | x"iso9660" | xjoliet | xrockridge | xrockridge_=
joliet | x"iso9660_1999" | xjoliet_1999 | xrockridge_1999 | xrockridge_joli=
et_1999 | x"ziso9660" | x"romfs" | x"squash4_"* | x"erofs_"*)
>  		    INSTDEVICE=3D/dev/null;;
>  		x"reiserfs")
>  		    "mkfs.reiserfs" --format=3D3.6 -b $BLKSIZE -l "$FSLABEL" -q "${MOU=
NTDEVICE}" ;;
> @@ -990,7 +994,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSE=
CSIZE" 1); do
>  		x"zfs"*)
>  		    OSDIR=3D"grub fs/"
>  		    GRUBDIR=3D"($GRUBDEVICE)/grub fs@";;
> -		x"tarfs" | x"cpio_"* | x"iso9660" | xjoliet | xrockridge | xrockridge_=
joliet | x"iso9660_1999" | xjoliet_1999 | xrockridge_1999 | xrockridge_joli=
et_1999 | x"ziso9660" | x"romfs" | x"squash4_"* | xafs)
> +		x"tarfs" | x"cpio_"* | x"iso9660" | xjoliet | xrockridge | xrockridge_=
joliet | x"iso9660_1999" | xjoliet_1999 | xrockridge_1999 | xrockridge_joli=
et_1999 | x"ziso9660" | x"romfs" | x"squash4_"* | xafs | x"erofs_"*)
>  		    ;;
>  		*)
>  		    if ! mount -t "$MOUNTFS" "${MOUNTDEVICE}" "$MNTPOINTRW" -o ${MOUNT=
OPTS}${SELINUXOPTS}rw  ; then
> @@ -1116,6 +1120,18 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLO=
GSECSIZE" 1); do
>  		xsquash4_*)
>  		    echo mksquashfs "$MASTER" "${FSIMAGEP}0.img" -always-use-fragments=
 -comp "${fs/squash4_/}" -b $BLKSIZE
>  		    mksquashfs "$MASTER" "${FSIMAGEP}0.img" -always-use-fragments -com=
p "${fs/squash4_/}" -b $BLKSIZE ;;
> +		x"erofs_compact")
> +			echo mkfs.erofs -Eforce-inode-compact -L "$FSLABEL" "${FSIMAGEP}0.img=
" "$MNTPOINTRW"
> +			mkfs.erofs -Eforce-inode-compact -L "$FSLABEL" "${FSIMAGEP}0.img" "$M=
NTPOINTRW"
> +			;;
> +		x"erofs_extended")
> +			echo mkfs.erofs -Eforce-inode-extended -L "$FSLABEL" "${FSIMAGEP}0.im=
g" "$MNTPOINTRW"
> +			mkfs.erofs -Eforce-inode-extended -L "$FSLABEL" "${FSIMAGEP}0.img" "$=
MNTPOINTRW"
> +			;;
> +		x"erofs_chunk")
> +			echo mkfs.erofs --chunksize=3D1048576 -L "$FSLABEL" "${FSIMAGEP}0.img=
" "$MNTPOINTRW"
> +			mkfs.erofs --chunksize=3D1048576 -L "$FSLABEL" "${FSIMAGEP}0.img" "$M=
NTPOINTRW"
> +			;;
>  		x"bfs")
>  		    sleep 1
>  		    fusermount -u "$MNTPOINTRW"
> @@ -1187,6 +1203,8 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOG=
SECSIZE" 1); do
>  		    ;;
>  		xsquash4_*)
>  		    ;;
> +		x"erofs_"*)
> +			;;

The last tab should be 4 spaces.

Glenn

>  		xlvm*)
>  		    vgchange -a y grub_test
>  		    sleep 1
> @@ -1624,7 +1642,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOG=
SECSIZE" 1); do
>  			sleep 1;
>  		    done
>  		    sleep 5;;
> -		x"tarfs" | x"cpio_"* | xrockridge | xjoliet | xrockridge_joliet | x"zi=
so9660" | x"romfs" | x"squash4_"* | xiso9660 | xiso9660_1999 | xrockridge_1=
999 | xjoliet_1999 | xrockridge_joliet_1999)
> +		x"tarfs" | x"cpio_"* | xrockridge | xjoliet | xrockridge_joliet | x"zi=
so9660" | x"romfs" | x"squash4_"* | xiso9660 | xiso9660_1999 | xrockridge_1=
999 | xjoliet_1999 | xrockridge_joliet_1999 | x"erofs_"*)
>  		    rm -rf "$MNTPOINTRW";;
>  		x"afs")
>  		    rm -rf "$MNTPOINTRO"
> @@ -1651,7 +1669,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOG=
SECSIZE" 1); do
>  		    ;;
>  	    esac
>  	    case x"$fs" in
> -		x"tarfs" | x"cpio_"* | x"iso9660" | xrockridge | xjoliet | xrockridge_=
joliet | x"ziso9660" | x"romfs" | x"squash4_"* | x"iso9660_1999" | xrockrid=
ge_1999 | xjoliet_1999 | xrockridge_joliet_1999) ;;
> +		x"tarfs" | x"cpio_"* | x"iso9660" | xrockridge | xjoliet | xrockridge_=
joliet | x"ziso9660" | x"romfs" | x"squash4_"* | x"iso9660_1999" | xrockrid=
ge_1999 | xjoliet_1999 | xrockridge_joliet_1999 | x"erofs_"*) ;;
>  		*)
>  		    for lodev in $LODEVICES; do
>  			while ! losetup -d "$lodev"; do

