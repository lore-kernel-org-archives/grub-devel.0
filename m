Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aSoOy-00033r-Ti
	for mharc-grub-devel@gnu.org; Mon, 08 Feb 2016 11:11:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55943)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aSoOw-00032j-O5
	for grub-devel@gnu.org; Mon, 08 Feb 2016 11:10:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aSoOv-0001As-Qs
	for grub-devel@gnu.org; Mon, 08 Feb 2016 11:10:58 -0500
Received: from mx.mylinuxtime.de ([2a01:4f8:202:62a9:5054:ff:fe05:a137]:42904)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aSoOv-0001AE-7p
	for grub-devel@gnu.org; Mon, 08 Feb 2016 11:10:57 -0500
Received: from leda.localdomain (unknown
	[IPv6:2001:470:1f0b:a5b:6257:18ff:fe7f:1598])
	(using TLSv1.2 with cipher DHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id ABAD120791
	for <grub-devel@gnu.org>; Mon,  8 Feb 2016 17:10:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 mx.mylinuxtime.de ABAD120791
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1454947855; bh=W2m2riOjdBfYO+Af9Fr4rL6bL+yS5C61X3aYxRHillc=;
	h=Date:From:To:Subject:In-Reply-To:References;
	b=ij1al/RQvT6osU/WT3TvCEjG/xHRjeOm8lvBEvfgAofbAriKPH3Wl0heoXimVN3ag
	9Ic+llwJYEcVeG6m1sWxPr00eF8hEvPvhRUdi/g3+X65/gKbZWqPG+v7a+bg/UWX3C
	DXYqBeVnao7W2M3x9xvlPRyvzxYG7jqdO1L0TVK8=
Date: Mon, 8 Feb 2016 17:10:30 +0100
From: Christian Hesse <list@eworm.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/1] support loading of custom initrd images
Message-ID: <20160208171030.797c87b4@leda.localdomain>
In-Reply-To: <1454920240-1345-1-git-send-email-mail@eworm.de>
References: <20160205184450.197ddab7@leda.localdomain>
	<1454920240-1345-1-git-send-email-mail@eworm.de>
X-Mailer: Claws Mail 3.13.2 (GTK+ 2.24.29; x86_64-unknown-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
	|\QFlOg>\Bt!b#{;
	dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
	ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/YCTrINAaQxZQ/pyprnTCKnE";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:4f8:202:62a9:5054:ff:fe05:a137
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
X-List-Received-Date: Mon, 08 Feb 2016 16:10:59 -0000

--Sig_/YCTrINAaQxZQ/pyprnTCKnE
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Christian Hesse <mail@eworm.de> on Mon, 2016/02/08 09:30:
>    initrd=3D
> +  for i in ${GRUB_CUSTOM_INITRD}; do

To hardcode know images we could add file names here...

[...]
  for i in intel-ucode.img ${GRUB_CUSTOM_INITRD}; do
[...]
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Chris           get my mail address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*               gcc -o sig sig.c && ./sig    */b/42*2-3)*42);}

--Sig_/YCTrINAaQxZQ/pyprnTCKnE
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQEcBAEBCAAGBQJWuL32AAoJEIlFIdfMgPR2Vv4H/2H2dY0/y7Dc7/uyQ9zaFdp6
Mwydb1N4uoM2xdz66IvKXD4evVTJp7FvJlVmGVLs32eUQSRL6N+lRXVpGoQWbpU6
TSr42T8QBOFmT7KOW5poBhBmuqzDu8CQDrPeyaIHMz/bV0xC9me0C32BpnQs1Kj2
vKK+x3nVmeLfc9XiPRl4uUpYUqCm1miSmmvJWQm9Q6BgcP2+tz+q7Nh2onjTRhLh
y4yny/nHyP6XoMwT7VGJm1jt/hBKbQQ67/LtyGlxROfXb9Sjyx/nEMAZeZ6U7Dyk
qDlQH541tUuOczPatmA93QjrW+Xtm/a36hMTz/XZ4pxjbAmvGjb7StVENjfMdFs=
=490A
-----END PGP SIGNATURE-----

--Sig_/YCTrINAaQxZQ/pyprnTCKnE--

