Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aSh65-0005jU-0c
	for mharc-grub-devel@gnu.org; Mon, 08 Feb 2016 03:23:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56841)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aSh62-0005hz-UA
	for grub-devel@gnu.org; Mon, 08 Feb 2016 03:22:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aSh5z-0001MJ-3H
	for grub-devel@gnu.org; Mon, 08 Feb 2016 03:22:58 -0500
Received: from mx.mylinuxtime.de ([148.251.109.235]:55794)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aSh5y-0001IL-NC
	for grub-devel@gnu.org; Mon, 08 Feb 2016 03:22:55 -0500
Received: from leda.localdomain (unknown [10.10.1.2])
	(using TLSv1.2 with cipher DHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id E54D925A06;
	Mon,  8 Feb 2016 09:22:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.9.2 mx.mylinuxtime.de E54D925A06
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1454919768; bh=nHf3kSJCo1g0xzQsgfhLSgRc10a8Tk1LARUTZEYmocQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lWXGJpAYhRsEsUZmJ96QAM2QhWsl2jeKQEcS7yOQPEt0y9YBUgSKsyrJvCWnGPsL/
	VLUXZsPTd/wrmn7HO81jP6n3sILRIhHytNCBxeY/kKjVnFFOz1TVjS6n9fRPfrmoxO
	Gt/Qk8yacnhQlxyWHjrI9FHaHYXTs/2IshRzc3m8=
Date: Mon, 8 Feb 2016 09:22:42 +0100
From: Christian Hesse <list@eworm.de>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH 1/1] support loading of custom initrd images
Message-ID: <20160208092242.6b9ef789@leda.localdomain>
In-Reply-To: <56B597EF.9000503@gmail.com>
References: <1454668980-25352-1-git-send-email-list@eworm.de>
	<56B4D61D.5010205@gmail.com>
	<20160205184450.197ddab7@leda.localdomain>
	<56B597EF.9000503@gmail.com>
X-Mailer: Claws Mail 3.13.2 (GTK+ 2.24.29; x86_64-unknown-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
	|\QFlOg>\Bt!b#{;
	dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
	ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/w_k3+_6rStDl=jGavbX12AI";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 148.251.109.235
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 08 Feb 2016 08:22:59 -0000

--Sig_/w_k3+_6rStDl=jGavbX12AI
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Andrei Borzenkov <arvidjaar@gmail.com> on Sat, 2016/02/06 09:51:
> > Nevertheless I have another use case:
> > I do use Yubikeys in challenge/response mode to open my LUKS encrypted
> > partition. [1] (This is not specific for mkinitcpio but works with drac=
ut
> > as well.) The challenges are stored in an extra initramfs. This is
> > required if you want to update the challenge on every use - recompressi=
ng
> > the initramfs on every boot is not a good option.
> >  =20
>=20
> Why your initrd cannot simply read this file from /boot itself?

Because just having the files around is easier than handling mount and
umount. My code is run from udev when a key is inserted, I suppose fiddling
with mount will confuse systemd units.
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Chris           get my mail address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*               gcc -o sig sig.c && ./sig    */b/42*2-3)*42);}

--Sig_/w_k3+_6rStDl=jGavbX12AI
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQEcBAEBCAAGBQJWuFBSAAoJEIlFIdfMgPR2rCUH/3d5FCcvYqqMWH5Vz71wAoM2
RRpfGjwK0OthoFRQRB8+0A5zMSXiQrVeDAYa6P+4ST6RTlHQL1QpzjZCOtL0eGQt
mNYWsAy8yi0B5VbI0LuFYMeYYguYbQdBOZYb5SGwjNve69QxJPXUc36hf8weDnVv
Ip8mJCRPFXian4DmBmu5fm8gZKM7MlVMUHMiy+QyGRkVDSW/LhyM+4Am4r8MtOcC
HpU4lWm/mv4D9LijsJCrcgJd4N3gSJKRK3satUOP6JnV9f66pZLNZo1pnnHnAZrT
nzh/FTm2PZfB/KUPrg2U0Ro20MfqhBWHzcmUd17vQzpR98VLBFmMr6FPS6FzbnM=
=EpuR
-----END PGP SIGNATURE-----

--Sig_/w_k3+_6rStDl=jGavbX12AI--

