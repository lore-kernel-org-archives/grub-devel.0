Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fffpq-0004OM-CV
	for mharc-grub-devel@gnu.org; Wed, 18 Jul 2018 02:21:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36683)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1fffpo-0004OG-Jk
	for grub-devel@gnu.org; Wed, 18 Jul 2018 02:21:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1fffpl-0008WJ-FX
	for grub-devel@gnu.org; Wed, 18 Jul 2018 02:21:12 -0400
Received: from mx.mylinuxtime.de ([2a01:4f8:13a:16c2::25]:34286)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <list@eworm.de>) id 1fffpl-0008Rw-32
	for grub-devel@gnu.org; Wed, 18 Jul 2018 02:21:09 -0400
Received: from leda (unknown [87.190.244.126])
	(using TLSv1.2 with cipher DHE-RSA-CHACHA20-POLY1305 (256/256 bits))
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id 099B7D66A4;
	Wed, 18 Jul 2018 08:21:06 +0200 (CEST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mx.mylinuxtime.de 099B7D66A4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1531894866; bh=ow3vY/Js2YEjB2j0qNTQYZImWQkkrvZAYXSy8rGg0G4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AN6NMZkUYOgRCDlZrk3RUD9kkvZl5b+QddZSxMLycow+282iMKOwaatG9FU722Yky
	0yfA9HuM4JFAtNA/TkzRRrWNdccN4m5mWRMtGJw6QrkJEeNHvsbUB1vRBgQMVtPAwQ
	8G5rtFs1C5DSjqqAZUqQn3doEyYMXgg593hVPeRw=
Date: Wed, 18 Jul 2018 08:21:01 +0200
From: Christian Hesse <list@eworm.de>
To: Brian Finn <bfinn@nutanix.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Signing keys for releases on ftp.gnu.org
Message-ID: <20180718082101.7087ce36@leda>
In-Reply-To: <BYAPR02MB40244BDE8C64114F357AD3B3A95C0@BYAPR02MB4024.namprd02.prod.outlook.com>
References: <BYAPR02MB40244BDE8C64114F357AD3B3A95C0@BYAPR02MB4024.namprd02.prod.outlook.com>
X-Mailer: Claws Mail 3.16.0 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
	|\QFlOg>\Bt!b#{;
	dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
	ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/cZn/VjAQKC5OsNwqAchrpv5";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a01:4f8:13a:16c2::25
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
X-List-Received-Date: Wed, 18 Jul 2018 06:21:13 -0000

--Sig_/cZn/VjAQKC5OsNwqAchrpv5
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Brian Finn <bfinn@nutanix.com> on Tue, 2018/07/17 23:42:
> Hey grub-devel,
>=20
>=20
> I see that grub2 releases on ftp://ftp.gnu.org/gnu/grub/ have detached
> signatures, but I can't find the corresponding public key anywhere. gpg
> tells me I should be looking for key ID E82E4209. Can any of you point me
> in the right direction?<ftp://ftp.gnu.org>

It's a key by Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0xE53D497F3FA42AD8C9B4D1E8=
35A93B74E82E4209
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/cZn/VjAQKC5OsNwqAchrpv5
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAltO3E0ACgkQiUUh18yA
9HYmAQgAj6/LFE94MZmRB6VZ98mI6l80nsdEybfhUbEnRhAQruU20qKkiAIlGLhg
Lr8kDcIHo2AHB8xk82I3dO00Q6d/hdxyE6AUG0N9YAD4OJ04cobPh+8AHWXPgwlC
LqoGHhkTj/I8XFgaXGroauNeIVuP9sBzvF2o5DbXL+v4k5yjot8yLHQILjFIhHpw
xF38vW2P4WjuQ5CSKaW/ZD6HGGjPyLZrwkm7dDwlJGuVyjjyFcX8d+mNBiDbobk0
NbtD5ULjjtNu1EjCwAsP2wCOcQIqc6BfmJQqlPci09vewO/cQVBhMXRqonZcD93p
Zx78q3OOn9teu3yGyId9zqWhqgtVOA==
=h7Yx
-----END PGP SIGNATURE-----

--Sig_/cZn/VjAQKC5OsNwqAchrpv5--

