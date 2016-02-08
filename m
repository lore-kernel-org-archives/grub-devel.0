Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aShB6-000751-13
	for mharc-grub-devel@gnu.org; Mon, 08 Feb 2016 03:28:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58051)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aShB0-00074M-GP
	for grub-devel@gnu.org; Mon, 08 Feb 2016 03:28:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aShAx-0002ZH-AL
	for grub-devel@gnu.org; Mon, 08 Feb 2016 03:28:06 -0500
Received: from mx.mylinuxtime.de ([148.251.109.235]:56373)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1aShAx-0002Z7-0J
	for grub-devel@gnu.org; Mon, 08 Feb 2016 03:28:03 -0500
Received: from leda.localdomain (unknown [10.10.1.2])
	(using TLSv1.2 with cipher DHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id 7E97825A06;
	Mon,  8 Feb 2016 09:28:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.9.2 mx.mylinuxtime.de 7E97825A06
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1454920081; bh=ByEPGv1H9vh7QIJfYmkzVSmM2CpySjglSXmFe64zxNU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=L+i52ILnzVhg4EsdYLWCyNLVeUbDVCj6H1U3emwKtqdL5GU7jkkvOUh6NwgoeVmb+
	pTI6JbS7wxtUJYOIt7UnUayBVH8DsWynxufqXqkVMU3INMw/bvzPEGTN0NuP/mHE5L
	+KJfVUJomsWfmuhnPXkyOQAxx+S3JErLmzErG8lo=
Date: Mon, 8 Feb 2016 09:27:56 +0100
From: Christian Hesse <list@eworm.de>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [PATCH 1/1] support loading of custom initrd images
Message-ID: <20160208092756.71be7c1d@leda.localdomain>
In-Reply-To: <CAEaD8JMOJcfVgZZXTih4A2JmCS9S8KJQ8=jeR4tOUDmed0f+2w@mail.gmail.com>
References: <1454668980-25352-1-git-send-email-list@eworm.de>
	<CAEaD8JMOJcfVgZZXTih4A2JmCS9S8KJQ8=jeR4tOUDmed0f+2w@mail.gmail.com>
X-Mailer: Claws Mail 3.13.2 (GTK+ 2.24.29; x86_64-unknown-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
	|\QFlOg>\Bt!b#{;
	dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
	ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/JNYF_=IwNEYpE4nDpzMSrrO";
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
X-List-Received-Date: Mon, 08 Feb 2016 08:28:11 -0000

--Sig_/JNYF_=IwNEYpE4nDpzMSrrO
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> on Fri, 2016/02/05 18:2=
3:
> What is the name of ucode? What takes care of putting it under /boot? Can
> we just add ucode if it's under standard name under /boot and not have
> extra config? Ucode is something highly technical and we don't want user =
to
> bother about it

The image filename is /boot/intel-ucode.img and it is placed there by packa=
ge
intel-ucode [0].

Hard coding this would solve the issue of loading Intel ucode. (Though other
distribution may have other file names/pathes.)

I still can not load my custom initrd then. ;)

[0] https://www.archlinux.org/packages/extra/any/intel-ucode/
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Chris           get my mail address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*               gcc -o sig sig.c && ./sig    */b/42*2-3)*42);}

--Sig_/JNYF_=IwNEYpE4nDpzMSrrO
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQEcBAEBCAAGBQJWuFGMAAoJEIlFIdfMgPR2trMH/3leDR4OWjczH3rHU/Ty/pB2
G0VtDCGgWg9QV9slt121H78suR/JezOQIKuBXdN/r66BSTknueDgQ+8f5w+D/3gE
KNW40nJZ4tib+t3yiaQFWS+EFBcggaICZm7HWKY6WDhCh3xht3O/JovAWZQtarcW
9FoplsTcLP+wcOoJeBQ1TirRZabMjGZn2S2nGGswzWwZGioHtTvjWDLaHcYgPDum
M7Rr/QzhNaXEQgi89ZOBs4Ium3CR/VnNA9ErWOn4a888EH1O54Dwj2/SrTUGh6fA
u6bX4jMplfXj3wuJHpfzDj0pc4BeBi+D+8wxhVWEUI280pKAkiqx0RpLhaxRcn0=
=FVU7
-----END PGP SIGNATURE-----

--Sig_/JNYF_=IwNEYpE4nDpzMSrrO--

