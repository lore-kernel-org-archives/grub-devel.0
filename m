Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHgLe-0003XY-S6
	for mharc-grub-devel@gnu.org; Wed, 09 Feb 2022 01:21:02 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51000)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHgLd-0003X6-LA
 for grub-devel@gnu.org; Wed, 09 Feb 2022 01:21:01 -0500
Received: from [2607:f8b0:4864:20::72d] (port=46633
 helo=mail-qk1-x72d.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHgLb-0007ip-33
 for grub-devel@gnu.org; Wed, 09 Feb 2022 01:21:01 -0500
Received: by mail-qk1-x72d.google.com with SMTP id 13so838094qkd.13
 for <grub-devel@gnu.org>; Tue, 08 Feb 2022 22:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=mWl74IDB7C97wmpDQkotHFlEkIqCc4k5IVbMyReFN2g=;
 b=fAJwxtlOrbDnyS+Fsko4PwL468R9ivmt7JWwy+irCLiA4NSBihsjDQB4xyi3fqgb36
 CCUKTbhrDQUGwJUXH3flVuy/5V9ZRobzdIo/x5nblDj/96jIamJNpo5K6Z4jXQeYXzWf
 rLlkznGQil0CrvWgTRwF5p82j+y7upi0Iyt2feCt6zflIlO7fgfDQuUiSuBO9QvVkjjZ
 bfeMQBRKL+4O/8AeziIpoDuU/S+sN0wxvKIryDqWslDTcZ3TxFJwIRU7IP5aHDphk4cn
 w2JDh48M5h57YLW57iDTJZlsF9jZt2uhPdDEVqxIbihmAp0GSz+BWzES2Pbc7fwtkDvW
 Mthg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=mWl74IDB7C97wmpDQkotHFlEkIqCc4k5IVbMyReFN2g=;
 b=OirNpG2NCU/x97dO3qMZd+irQkVvIIL96Sfko0r8Sewxmqv2EqdKHa6SyeXLQ3u3BD
 +oez/1qJl28Pk9KY3fc7gKCagjKZzlB+tzilXHF1cHwkEDwxYqO+0QNnOt49r7X3UUeB
 3So620l+/ggqidyfYJ83tK+QwR++u+8sSjh8iZBmgN1fpgogvAQuBl9pdODgopUO9lUb
 wcgVxA0yV4mcbUNWbjUdU614OKBFmIrXM9PxYRm/M3xU4IrF4NCGvzjBw2PKt4vUptsk
 thqGB2td0PGrZkDleW7SD6pDQvO+0+nzRIfNLEojHt3JcPWeh5pRCbbakGj2e9QwWrys
 apcA==
X-Gm-Message-State: AOAM5311dDkl4DqVIPyA8by79UWq5OpQccrWcdfYPy+j97V3PrABwRD+
 QlB/8vi1Ql6FGUduOZqRhxkB2werz1O/pg==
X-Google-Smtp-Source: ABdhPJwd/uqoQxk3oq63otXrAzAZjE529En/DD6FjH82PhZVA1HmxaLiOpCSNcaEmkmVXnbTFTS8Og==
X-Received: by 2002:a37:9f94:: with SMTP id i142mr328316qke.66.1644387657808; 
 Tue, 08 Feb 2022 22:20:57 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id 6sm8236839qtx.20.2022.02.08.22.20.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Feb 2022 22:20:57 -0800 (PST)
Date: Wed, 9 Feb 2022 00:20:23 -0600
From: Glenn Washburn <development@efficientek.com>
To: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/3] grub-fs-tester: add luks1 and luks2 support
Message-ID: <20220209002023.527150d4@crass-HP-ZBook-15-G2>
In-Reply-To: <20220203172105.2582124-2-pierre-louis.bonicoli@libregerbil.fr>
References: <20220203172105.2582124-1-pierre-louis.bonicoli@libregerbil.fr>
 <20220203172105.2582124-2-pierre-louis.bonicoli@libregerbil.fr>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72d
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 09 Feb 2022 06:21:02 -0000

On Thu,  3 Feb 2022 18:21:03 +0100
Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr> wrote:

> The logical sector size used by LUKS1 is 512 bytes. LUKS2 uses 512 to
> 4069 bytes.

I like that this has been added here. However there's no test that
actually runs this new code. Please add another two fs tests one for
LUKS and one for LUKS2.

>=20
> Signed-off-by: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.f=
r>
> ---
>  tests/util/grub-fs-tester.in | 58 ++++++++++++++++++++++++++++++++++--
>  1 file changed, 55 insertions(+), 3 deletions(-)
>=20
> diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> index aa72b2174..7ed275fd0 100644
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

Why do this here instead of leaving this function alone and doing the
pipe and -C arg below when calling run_grubfstest?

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
> +	MAXLOGSECSIZE=3D12;;
>      xntfs*)
>  	MINLOGSECSIZE=3D8
>  	MAXLOGSECSIZE=3D12;;
> @@ -335,7 +342,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSE=
CSIZE" 1); do
>  		    #FSLABEL=3D"g;/_=C3=A9=F0=AF=A6=9B=F0=AF=A6=9D=F0=9F=98=81=D0=BA=
=D0=B8=D1=82 u"
>  		    ;;
>  	    # FS LIMITATION: reiserfs, extN and jfs label is at most 16 UTF-8 c=
haracters
> -		x"reiserfs_old" | x"reiserfs" | x"ext"* | x"lvm"* | x"mdraid"* | x"jfs=
" | x"jfs_caseins")
> +		x"reiserfs_old" | x"reiserfs" | x"ext"* | x"lvm"* | x"luks"* | x"mdrai=
d"* | x"jfs" | x"jfs_caseins")
>  		    FSLABEL=3D"g;/=C3=A9=D1=82 =F0=AF=A6=9B=F0=9F=98=81";;
>              # FS LIMITATION: No underscore, space, semicolon, slash or i=
nternational characters in UFS* in label. Limited to 32 UTF-8 characters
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
tadata $LODEVICE | grep "\"sector_size\":$SECSIZE"); then
> +			    echo "Unexpected sector size for $LODEVICE (expected: $SECSIZE)"
> +			    exit 1
> +		    fi
> +
> +		    uuid=3D$(cryptsetup luksUUID $LODEVICE | tr -d '-')
> +		    probe_uuid=3D$(@builddir@/grub-probe --device $MOUNTDEVICE --targe=
t=3Dcryptodisk_uuid)
> +		    if [ x"$uuid" !=3D x"$probe_uuid" ]; then
> +			echo "$fs probe command FAIL"
> +			exit 1
> +		    fi
> +		    GRUBDEVICE=3D"cryptouuid/${uuid}"
> +		    ;;
>  	    esac
>  	    GRUBDIR=3D"($GRUBDEVICE)"
>  	    case x"$fs" in
> @@ -1071,6 +1098,18 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLO=
GSECSIZE" 1); do
>  		    sleep 1
>  		    vgchange -a n grub_test
>  		    ;;
> +		xluks*)
> +			sleep 1

Bad indention. Why is this sleep desirable if there's a sleep in the
loop below?

> +		    for try in $(range 0 20 1); do
> +			if umount "$MNTPOINTRW" ; then
> +			    break;
> +			fi
> +			sleep 1;
> +		    done
> +		    UMOUNT_TIME=3D$(date -u "+%Y-%m-%d %H:%M:%S")
> +		    sleep 1

Why sleeping here again? We already slept in the loop above. We need
more time?

> +		    cryptsetup close grub_luks_test
> +		    ;;
>  		xmdraid*)
>  		    sleep 1
>  		    for try in $(range 0 20 1); do
> @@ -1117,6 +1156,10 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLO=
GSECSIZE" 1); do
>  		    vgchange -a y grub_test
>  		    sleep 1
>  		    mount -t "$MOUNTFS" "${MOUNTDEVICE}" "$MNTPOINTRO" -o ${MOUNTOPTS}=
${SELINUXOPTS}ro ;;
> +		xluks*)
> +		    echo -n pass | cryptsetup open $LODEVICE grub_luks_test
> +		    sleep 1

Is this sleep really needed? Seems like you're trying to avoid a race,
but is the dm device ever never fully setup after cryptsetup returns?

> +		    mount -t "$MOUNTFS" "${MOUNTDEVICE}" "$MNTPOINTRO" -o ${MOUNTOPTS}=
${SELINUXOPTS}ro ;;
>  		xmdraid*)
>  		    mdadm --assemble /dev/md/"${fs}_$NDEVICES" $LODEVICES
>  		    sleep 1
> @@ -1281,7 +1324,12 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLO=
GSECSIZE" 1); do
>  		exit 1
>  	    fi
> =20
> -	    LSOUT=3D`run_grubfstest ls -- -l "($GRUBDEVICE)"`
> +	    case x"$fs" in
> +		x"luks"*)
> +		    LSOUT=3D`run_grubfstest ls -- -l "($GRUBDEVICE)"|tail -n 1`;;

Here is where I'm think if would be better to do the pipe and add -C.
And why is this tail needed?

> +		*)
> +		    LSOUT=3D`run_grubfstest ls -- -l "($GRUBDEVICE)"`;;
> +	    esac
>  	    if [ x"$NOFSLABEL" =3D xy ]; then
>  		:
>  	    elif echo "$LSOUT" | grep -F "Label \`$FSLABEL'" > /dev/null; then
> @@ -1558,6 +1606,10 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLO=
GSECSIZE" 1); do
>  		    vgchange -a n grub_test
>  		    sleep 1
>  		    ;;
> +		xluks*)
> +		    cryptsetup close grub_luks_test
> +		    sleep 1
> +		    ;;
>  	    esac
>  	    case x"$fs" in
>  		x"tarfs" | x"cpio_"* | x"iso9660" | xrockridge | xjoliet | xrockridge_=
joliet | x"ziso9660" | x"romfs" | x"squash4_"* | x"iso9660_1999" | xrockrid=
ge_1999 | xjoliet_1999 | xrockridge_joliet_1999) ;;

Glenn

