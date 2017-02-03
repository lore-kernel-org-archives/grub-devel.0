Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZgZP-0000mk-Ul
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2017 11:18:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45459)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1cZgZO-0000l6-2U
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:18:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1cZgZK-00048f-Rf
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:18:42 -0500
Received: from mx.mylinuxtime.de ([148.251.109.235]:59072)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <list@eworm.de>) id 1cZgZK-00042k-H1
	for grub-devel@gnu.org; Fri, 03 Feb 2017 11:18:38 -0500
Received: from leda.eworm.de (unknown [10.10.1.2])
	(using TLSv1.2 with cipher DHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id 3F845262B8;
	Fri,  3 Feb 2017 17:18:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 mx.mylinuxtime.de 3F845262B8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1486138706; bh=1l0rEqHt5TZ1ks5RFU1B0+bALGzy5GnwOGM5E9DhRC8=;
	h=Date:From:To:Subject;
	b=XTPDxSVmcBHw/L2wJ/n35fYc1qPzQmiaI6G4cJ9e1774dXUD+NlSOHKktyHW+21mu
	UOTSQlAlKwv4mGcP4FNTJ4tKG/L3Jk4YxsLlkMsIMMUhbn4HGe6dV9Wp046so9uKcO
	MiGe5UFi/CWTttGff92cpkLUqov32UcmTtyij2mY=
Received: from leda (localhost.localdomain [127.0.0.1])
	by leda.eworm.de (Postfix) with ESMTP id 0C5DA101480;
	Fri,  3 Feb 2017 17:18:21 +0100 (CET)
Date: Fri, 3 Feb 2017 17:18:20 +0100
From: Christian Hesse <list@eworm.de>
To: The development of GNU GRUB <grub-devel@gnu.org>, Vladimir Serbinenko
	<phcoder@gmail.com>
Subject: truncated checksums.h
Message-ID: <20170203171337.1672a7c3@leda>
X-Mailer: Claws Mail 3.14.1 (GTK+ 2.24.31; x86_64-unknown-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
	|\QFlOg>\Bt!b#{;
	dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
	ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/UYj0rl8zznP67cuucmpZznk";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 148.251.109.235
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
X-List-Received-Date: Fri, 03 Feb 2017 16:18:43 -0000

--Sig_/UYj0rl8zznP67cuucmpZznk
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Hello everybody,

just wanted to build grub from git master / tag 2.02-rc1. Looks like
checksums.h is truncated... This broke with commit fcb1528d93.
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"C7?Bj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/UYj0rl8zznP67cuucmpZznk
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEvYTecfST32gUsBZyVO3JFgm8kYMFAliUrUwACgkQVO3JFgm8
kYP7tBAAjiL25GKwLqoqJ9utSLOt4jLCK6bxogY26uC51X73dMYPG49TbnTrUkP8
HgI0T0bhguIhmJFtBsIV/68FxwnlQ83wRzw6qj5APGKcZMGAjT9TakniOLCfN6GQ
Xss8KcwnMKNhCgZevfRFWRUEK4oWiJVmoKzFReVkwxM03RAA4Zg/uIBKzsxLlaHE
mKsyAMDa6bVVkkXNq2v9C+tj7Eca/9/Ae1pyevNdD6Y2f2u2ACBVes52P+mw6WvF
5K7icWYJI08WWrA+tFBh/CRGNglRNPB4II+CzQPIrbXZsVRYZiNUYjcO+CUAO9nA
Hvd4bmYoFmjs1hIqx3OtyJ8x7O72E20DkTF8XcwIC2yl722JYRJm2UgN+xFwGcAC
KI7paKzrA06eQnn14IXCtCBqWO0VF7kU+GkRP0mwXLfsX1pF222Q6Uljm8CJFOuo
Spc/sLMoTfeSoRFa0v52tXBCYdTpziUVDGX+rN2YOu6IjFZL0n3sZ3RgfB27TJLl
9ZxhkpqeyltLwlIqraQrx66GjdgwX64ThCfQg7GreyYJMwd0dks666annzg36/9P
fZqmvYung7/9t1dYwDQyKKiI02vo1aPr2knindD/gy04mLoQhlf9DWauDXI6gj47
tBEEsHaUrxohaJHw2AELCJSTxPO3nOEakn+itzkovOyp/kGeDFc=
=Rpg5
-----END PGP SIGNATURE-----

--Sig_/UYj0rl8zznP67cuucmpZznk--

