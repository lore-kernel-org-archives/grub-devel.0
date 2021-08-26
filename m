Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJMlv-0001wF-SB
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 17:18:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40860)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJMlt-0001om-LY
 for grub-devel@gnu.org; Thu, 26 Aug 2021 17:18:49 -0400
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835]:44619)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJMlq-0002Fi-GP
 for grub-devel@gnu.org; Thu, 26 Aug 2021 17:18:49 -0400
Received: by mail-qt1-x835.google.com with SMTP id r21so3697955qtw.11
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 14:18:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=id5e9ZB24EVHcfJqsV/o+GaziUZdEhwzPTlx1bdXVAw=;
 b=VVaDXnog+aPq76dA+II/XhChd91Skzf6nWlxw8BwY45Y6Owwb+XnLI3ZJdIlLQMMYS
 tTbsTRs5mbDJybnDGrm8+JrQRrqk94a3JqzJMGlpdc65f+SVXN3yz+1+5YXG+dt6b607
 gpdzxd0MHuTUAD7kqnPmi++xSnLGncp5YXuNSWYM5MTj8hK4nSDOHsSwmdeYKkMM6r3p
 iDdE60rRxJMknhjkmGsWWMoP0IDwgp53Be15ZStgSudgHLTfGee55WUDq3vno4mAo0cY
 UNVbiflKQFs+69ds2/nlt0qHVj1vNlm4WZsgndCa52DPJIpsvDwb2tGXufcwaYsM3/Zc
 H4LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=id5e9ZB24EVHcfJqsV/o+GaziUZdEhwzPTlx1bdXVAw=;
 b=ceeuk43EQeLy/zfvYzJ/WirEw1Nv4tL9V9kA720nCrTF2/vggK+O20o9INjlu6zAc2
 mhm72QPio3bqREVJumOz9tVaREQX7ucgvpjuTQVj+c4bjTIN9XKjU5NFMQTO0W8RuBC/
 vEVzCprIQGr0K7nu3hZ4f+xaN8QFiBwv7HMdTolvX8GZgcwqdfcSvnroaMssevzkXwpx
 SWFvBp1mhh6al7vDeH3yMzibC71hvMQqZycT1TzFgXF9pk4fZJ/bMwSwUjGzgLS1kDmh
 5OIgloXBeDCK7zTgxcicWbqKOnaDCmawB/XPPsRiKv85poX5x2V14FZEeZ8c/RC3ywPt
 rcww==
X-Gm-Message-State: AOAM532SyTGPb5cWWMPL72SdPWNVMDvDIdpV9mLz0xpl8QsfV/bZK4o/
 DsmikUcev6zBiZfs0zGkAVaPow==
X-Google-Smtp-Source: ABdhPJxEoQzATI+HIEtiML7kYVe2ialFcdmGtIPSJ0hb1AwxER62yQh96nkQpm9fstCeL4P9e2qarw==
X-Received: by 2002:ac8:70d7:: with SMTP id g23mr5429167qtp.150.1630012724849; 
 Thu, 26 Aug 2021 14:18:44 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id i14sm2597690qtx.64.2021.08.26.14.18.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Aug 2021 14:18:44 -0700 (PDT)
Date: Thu, 26 Aug 2021 16:18:37 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [grub-fs-tester.in] zisofs test looks unsuitable
Message-ID: <20210826161837.5438ced7@crass-HP-ZBook-15-G2>
In-Reply-To: <4162360898493653930@scdbackup.webframe.org>
References: <26478360869664256672@scdbackup.webframe.org>
 <4162360898493653930@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Aug 2021 21:18:49 -0000

On Thu, 26 Aug 2021 22:07:29 +0200
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
>=20
> i managed to get the ziso9660 test running with actual compression.
>=20
>   ./grub-fs-tester ziso9660
>=20
> now produces an ISO image but seems not to be happy with it.
>=20
> If i get it right then it sees the compressed size 1124519 of file
> "1.img" but expects its uncompressed size 5242879.
> Linux mount sees
>   -rw-r--r-- 2 thomas thomas 5242879 Aug 26 21:52 1.img
>=20
> So grub-fstest.c CMD_LS seems not yet ready for dealing with zisofs.

This confirms my suspicions. I think the changes to get the test
working are worthy of inclusion so that the tests are ready when this
feature gets implemented. I'm not familiar with that code nor the
format details, but it sounds like you might be able to determine if
its something somewhat easy to add to GRUB.

> This is the change which brought me that far, including a draft for a
> commit message:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>=20
> The grub-fs-tester test "ziso9660" failed early with a xorriso error
> because it was not in the list of tests which tolerate at most 32
> bytes of FSLABEL.
> The xorriso run of ziso9660 did not actually compress the data files
> because the xorriso command for installing zisofs filters was applied
> before any files had populated the emerging ISO image.
> So add "ziso9660" where other ISO 9660 tests get a shorter FSLABEL and
> re-arrange the commands of the xorriso run to bring -add and -zisofs
> before -set_filter_r.
>=20
> Signed-off-by: Thomas Schmitt <scdbackup@gmx.net>
>=20
> diff --git a/tests/util/grub-fs-tester.in
> b/tests/util/grub-fs-tester.in index bfc425e1f..834c05728 100644
> --- a/tests/util/grub-fs-tester.in
> +++ b/tests/util/grub-fs-tester.in
> @@ -314,7 +314,8 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE"
> "$MAXLOGSECSIZE" 1); do FSLABEL=3D"grub_;/test=C3=A9=D1=82i
> u=F0=9F=98=81=F0=AF=A6=9D=F0=AF=A6=99=D0=BA=D0=B8=D1=80=D0=B8rewfceniuewr=
uevrewnuuireurevueurnievrewfne";; # FS
> LIMITATION: afs and iso9660 label is at most 32 UTF-8 characters
> x"afs" | xiso9660 | xrockridge | xrockridge_joliet\
> -                     | xiso9660_1999 | xrockridge_1999 |
> xrockridge_joliet_1999)
> +		      | xiso9660_1999 | xrockridge_1999\
> +		      | xrockridge_joliet_1999 | xziso9660)
>  		     FSLABEL=3D"gr_;/=C3=A9=F0=AF=A6=9B=F0=AF=A6=9D=F0=9F=98=81=D0=BA=
=D0=B8=D1=80=D0=B8=D1=82 u";;
>   	            # FS LIMITATION: bfs label is at most 32 UTF-8
> characters # OS LIMITATION: bfs label can't contain ; or /
> @@ -1020,7 +1021,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE"
> "$MAXLOGSECSIZE" 1); do (cd "$MASTER"; find . | cpio -o -H "$(echo
> ${fs} | sed 's@^cpio_@@')" > "${FSIMAGEP}0.img" ) ;; x"ziso9660")
>  		    FSUUID=3D$(date -u +%Y-%m-%d-%H-%M-%S-00);
> -		    xorriso -compliance rec_mtime -set_filter_r
> --zisofs -- -zisofs default -as mkisofs -iso-level 3 -graft-points -R
> -J -joliet-long -V "$FSLABEL" --modification-date=3D$(echo ${FSUUID} |
> sed 's/-//g;') -o "${FSIMAGEP}0.img"  -- -set_filter_r --zisofs --
> -zisofs default -add /=3D"$MASTER" ;;
> +		    xorriso -compliance rec_mtime -as mkisofs
> -iso-level 3 -graft-points -R -J -joliet-long -V "$FSLABEL"
> --modification-date=3D$(echo ${FSUUID} | sed 's/-//g;') -o
> "${FSIMAGEP}0.img" -- -add /=3D"$MASTER" -- -zisofs default
> -set_filter_r --zisofs / -- ;; x"iso9660") FSUUID=3D$(date -u
> +%Y-%m-%d-%H-%M-%S-00); xorriso --rockridge off -compliance rec_mtime
> -as mkisofs -iso-level 3 -graft-points -V "$FSLABEL"
> --modification-date=3D$(echo ${FSUUID} | sed 's/-//g;') -o
> "${FSIMAGEP}0.img" /=3D"$MASTER"  ;;
>=20
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>=20
> Here is a run with this change:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>=20
> $ ./grub-fs-tester ziso9660
> GNU xorriso 1.5.4.pl02 : RockRidge filesystem manipulator, libburnia
> project.
>=20
> Drive current: -outdev
> 'stdio:/tmp/tmp.iIXC5zIfEd/ziso9660_512_512_1_0.img' Media current:
> stdio file, overwriteable Media status : is blank
> Media summary: 0 sessions, 0 data blocks, 0 data,  400g free
> xorriso : WARNING : -volid text problematic as automatic mount point
> name xorriso : WARNING : -volid text is too long for Joliet (31 > 16)
> xorriso : WARNING : -volid text does not comply to ISO 9660 / ECMA
> 119 rules Added to ISO image: directory
> '/'=3D'/tmp/tmp.iIXC5zIfEd/master' xorriso : UPDATE :     227 files
> added in 1 seconds xorriso : UPDATE :      10 file filters processed
> in 1 seconds libisofs: WARNING : Cannot add /longsym to Joliet tree.
> Symlinks can only be added to a Rock Ridge tree. libisofs: WARNING :
> Cannot add /psym to Joliet tree. Symlinks can only be added to a Rock
> Ridge tree. libisofs: WARNING : Cannot add /sdir/ssym to Joliet tree.
> Symlinks can only be added to a Rock Ridge tree. libisofs: WARNING :
> Cannot add /sdir/usym to Joliet tree. Symlinks can only be added to a
> Rock Ridge tree. libisofs: WARNING : Cannot add /sym to Joliet tree.
> Symlinks can only be added to a Rock Ridge tree. libisofs: WARNING :
> Filename not suitable for Joliet character set UCS-2 :
> "=C3=A9=C3=A0=C3=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=B1=D0=BA=D0=B8=D1=80=D0=B8=
=D0=BB=D0=B8=D1=86=D0=B0=F0=AF=A6=9B=F0=AF=A6=9D=F0=AF=A6=99=CE=95=CE=BB=CE=
=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=F0=9F=98=81=F0=9F=98=9C=F0=9F=98=92" libi=
sofs: WARNING : Filename
> not suitable for Joliet character set UCS-2 :
> "=CE=95=CE=BB=CE=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=D0=BA=D0=B8=D1=80=D0=B8=
=D0=BB=D0=B8=D1=86=D0=B0=F0=9F=98=81=F0=9F=98=9C=F0=9F=98=92=C3=A9=C3=A0=C3=
=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=B1=F0=AF=A6=9B=F0=AF=A6=9D=F0=AF=A6=99" libi=
sofs: WARNING : Cannot add
> /=CE=95=CE=BB=CE=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=D0=BA=D0=B8=D1=80=D0=B8=
=D0=BB=D0=B8=D1=86=D0=B0=F0=9F=98=81=F0=9F=98=9C=F0=9F=98=92=C3=A9=C3=A0=C3=
=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=B1=F0=AF=A6=9B=F0=AF=A6=9D=F0=AF=A6=99 to Jo=
liet tree. Symlinks can
> only be added to a Rock Ridge tree. xorriso : UPDATE : Writing:
> 1658s   32.2%   fifo   0%  buf  50% libisofs: WARNING : Sum of
> filenames not suitable for Joliet character set UCS-2: 2 ISO image
> produced: 4978 sectors Written to medium : 5152 sectors at LBA 32
> Writing to 'stdio:/tmp/tmp.iIXC5zIfEd/ziso9660_512_512_1_0.img'
> completed successfully.

It seems to me that we should only be testing ziso9660 here, not joliet
or Rock Ridge extensions (although perhaps a complete testing of file
compression should include these tests??). So to get rid of these
warnings the I'm thinking we should not be building the iso with Joliet
or Rock Ridge extensions.

> Device proc: Filesystem type procfs - Sector size 512B - Total size
> 0KiB Device loop0: Filesystem type iso9660 - Label `gr_;/=C3=A9=F0=AF=A6=
=9B=F0=AF=A6=9D=F0=9F=98=81=D0=BA=D0=B8=D1=80=D0=B8=D1=82
> u' - Last modifition time 2021-08-26 19:17:46 Thursday, UUID
> 2021-08-26-19-17-46-00 - Sector size 512B - Total size 10368KiB
> Device host: Filesystem type hostfs - Sector size 512B - Total size
> 0KiB
>=20
> LIST FAIL
> DIR          20210826191746 ./
> DIR          20210826191746 ../
> DIR          20210826191745 0/
> 1124311      20210826191746 1.img
> 257343       20210826191746 american-english
> 1124219      20210826191746 CaSe
> 1124683      20210826191746 cAsE
> 1124311      20210826191746 hard
> 1124653      20210826191746 longsym
> 1124353      20210826191746 psym
> 1124653      20210826191746
> qwertzuiopasdfghjklyxcvbnm1234567890qwertzuiopasdfghjklyxcvbnm1234567890o=
iewqfiewioqoiqoiurqruewqoiuwoieoiiuewqroreqiufieiuwrnureweriuvceoiroiewqoir=
icdsalkcndsakfirefoiwqeoircorejwoijfreoijojoiewjfwnfcoirenfoirefnreoifenoiw=
fnoi
> DIR          20210826191746 sdir/ 1124311      20210826191746 sym
> 1124813      20210826191746 .?*\!"#%@$%&'()+ ,-.:;<=3D>^{_}[]`|~.
> 1124638      20210826191746 =C3=A9=C3=A0=C3=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=
=B1=D0=BA=D0=B8=D1=80=D0=B8=D0=BB=D0=B8=D1=86=D0=B0=F0=AF=A6=9B=F0=AF=A6=9D=
=F0=AF=A6=99=CE=95=CE=BB=CE=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=F0=9F=98=81=F0=
=9F=98=9C=F0=9F=98=92
> 1124638      20210826191746 =CE=95=CE=BB=CE=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=
=AC=D0=BA=D0=B8=D1=80=D0=B8=D0=BB=D0=B8=D1=86=D0=B0=F0=9F=98=81=F0=9F=98=9C=
=F0=9F=98=92=C3=A9=C3=A0=C3=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=B1=F0=AF=A6=9B=F0=
=AF=A6=9D=F0=AF=A6=99
> total 31692
> drwxr-xr-x 3 thomas thomas    4096 Aug 26 19:17 0
> -rw-r--r-- 2 thomas thomas 5242879 Aug 26 19:17 1.img
> -rw-r--r-- 1 thomas thomas 5242879 Aug 26 19:17 CaSe
> -rw-r--r-- 1 thomas thomas  972398 Aug 26 19:17 american-english
> -rw-r--r-- 1 thomas thomas 5242879 Aug 26 19:17 cAsE
> -rw-r--r-- 2 thomas thomas 5242879 Aug 26 19:17 hard
> lrwxrwxrwx 1 thomas thomas     227 Aug 26 19:17 longsym ->
> qwertzuiopasdfghjklyxcvbnm1234567890qwertzuiopasdfghjklyxcvbnm1234567890o=
iewqfiewioqoiqoiurqruewqoiuwoieoiiuewqroreqiufieiuwrnureweriuvceoiroiewqoir=
icdsalkcndsakfirefoiwqeoircorejwoijfreoijojoiewjfwnfcoirenfoirefnreoifenoiw=
fnoi
> lrwxrwxrwx 1 thomas thomas     806 Aug 26 19:17 psym ->
> /0//1/2/3//4/5/6//7/8/9//10/11/12//13/14/15//16/17/18//19/20/21//22/23/24=
//25/26/27//28/29/30//31/32/33//34/35/36//37/38/39//40/41/42//43/44/45//46/=
47/48//49/50/51//52/53/54//55/56/57//58/59/60//61/62/63//64/65/66//67/68/69=
//70/71/72//73/74/75//76/77/78//79/80/81//82/83/84//85/86/87//88/89/90//91/=
92/93//94/95/96//97/98/99//100/101/102//103/104/105//106/107/108//109/110/1=
11//112/113/114//115/116/117//118/119/120//121/122/123//124/125/126//127/12=
8/129//130/131/132//133/134/135//136/137/138//139/140/141//142/143/144//145=
/146/147//148/149/150//151/152/153//154/155/156//157/158/159//160/161/162//=
163/164/165//166/167/168//169/170/171//172/173/174//175/176/177//178/179/18=
0//181/182/183//184/185/186//187/188/189//190/191/192//193/194/195//196/197=
/198//199/200/201//202/203/204//205/206/207//208/209/p.img
> -rw-r--r-- 1 thomas thomas 5242879 Aug 26 19:17
> qwertzuiopasdfghjklyxcvbnm1234567890qwertzuiopasdfghjklyxcvbnm1234567890o=
iewqfiewioqoiqoiurqruewqoiuwoieoiiuewqroreqiufieiuwrnureweriuvceoiroiewqoir=
icdsalkcndsakfirefoiwqeoircorejwoijfreoijojoiewjfwnfcoirenfoirefnreoifenoiw=
fnoi
> drwxr-xr-x 2 thomas thomas    4096 Aug 26 19:17 sdir lrwxrwxrwx 1
> thomas thomas       5 Aug 26 19:17 sym -> 1.img -rw-r--r-- 1 thomas
> thomas 5242879 Aug 26 19:17 =C3=A9=C3=A0=C3=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=
=B1=D0=BA=D0=B8=D1=80=D0=B8=D0=BB=D0=B8=D1=86=D0=B0=F0=AF=A6=9B=F0=AF=A6=9D=
=F0=AF=A6=99=CE=95=CE=BB=CE=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=F0=9F=98=81=F0=
=9F=98=9C
> lrwxrwxrwx 1 thomas thomas      72 Aug 26 19:17
> =CE=95=CE=BB=CE=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=D0=BA=D0=B8=D1=80=D0=B8=
=D0=BB=D0=B8=D1=86=D0=B0=F0=9F=98=81=F0=9F=98=9C=F0=9F=98=92=C3=A9=C3=A0=C3=
=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=B1=F0=AF=A6=9B=F0=AF=A6=9D=F0=AF=A6=99 ->
> =C3=A9=C3=A0=C3=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=B1=D0=BA=D0=B8=D1=80=D0=B8=
=D0=BB=D0=B8=D1=86=D0=B0=F0=AF=A6=9B=F0=AF=A6=9D=F0=AF=A6=99=CE=95=CE=BB=CE=
=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=F0=9F=98=81=F0=9F=98=9C=F0=9F=98=92 $ ech=
o $? 1
>=20
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D

Glenn

