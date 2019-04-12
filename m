Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hEp70-00054s-MY
	for mharc-grub-devel@gnu.org; Fri, 12 Apr 2019 01:52:30 -0400
Received: from eggs.gnu.org ([209.51.188.92]:45633)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1hEp6y-00054j-NK
	for grub-devel@gnu.org; Fri, 12 Apr 2019 01:52:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1hEp6x-0003t3-Oa
	for grub-devel@gnu.org; Fri, 12 Apr 2019 01:52:28 -0400
Received: from mx.mylinuxtime.de ([195.201.174.144]:47262)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <list@eworm.de>) id 1hEp6x-0003qe-2Q
	for grub-devel@gnu.org; Fri, 12 Apr 2019 01:52:27 -0400
Received: from leda (unknown [IPv6:2001:470:99c1:714:e078:5e8f:bc9c:af22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id 031C5106C8D;
	Fri, 12 Apr 2019 07:52:22 +0200 (CEST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mx.mylinuxtime.de 031C5106C8D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1555048343; bh=txg2aYzypvaZB9qIL7ZoJniZaJY0rHpR1jJuWl8V4Ro=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nHHahmvUR4Nm0h+m6SYS8MZWc1oiXlaKr/+cm1NFxQpIAc5oI3JO6gY/55XWqF/pb
	Is4K1iYaCzbUNZiMTOAJcjFhfgofJGLxly6kSSmiP8abaOwUQAGMlyoB4DAAiZAViX
	tQwqEm4NpTLf1Gre4O7qEAnzZszWcoypwgZkQ5FE=
Date: Fri, 12 Apr 2019 07:52:16 +0200
From: Christian Hesse <list@eworm.de>
To: adrian15 <adrian15sgd@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, =?UTF-8?B?SmVzw7pz?=
	=?UTF-8?B?IERpw6lndWV6IEZlcm7DoW5kZXo=?= <jesusdf@gmail.com>
Subject: Re: GRUB 2.04 RC01 does not build on Debian Jessie
Message-ID: <20190412075216.3ec0577e@leda>
In-Reply-To: <c2d1d15d-8dc4-9e74-bbce-367a95d6f7a8@gmail.com>
References: <c2d1d15d-8dc4-9e74-bbce-367a95d6f7a8@gmail.com>
X-Mailer: Claws Mail 3.17.3 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
	|\QFlOg>\Bt!b#{;
	dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
	ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/tcKyC5uvTzgRqepdCg+EQGE";
	protocol="application/pgp-signature"; micalg=pgp-sha256
Authentication-Results: mx.mylinuxtime.de;
	auth=pass smtp.auth=mail@eworm.de smtp.mailfrom=list@eworm.de
X-Rspamd-Server: mx
X-Stat-Signature: ko37tkqopxkkfz9iazicm5eguuhm6s7i
X-Rspamd-Queue-Id: 031C5106C8D
X-Spamd-Result: default: False [-4.48 / 15.00]; ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_GOOD(-0.20)[multipart/signed,text/plain];
	TO_DN_ALL(0.00)[]; NEURAL_HAM(-2.78)[-0.926,0];
	SIGNED_PGP(-2.00)[]; FREEMAIL_TO(0.00)[gmail.com];
	RCVD_COUNT_ZERO(0.00)[0]; FROM_EQ_ENVFROM(0.00)[];
	MID_RHS_NOT_FQDN(0.50)[];
	ASN(0.00)[asn:6939, ipnet:2001:470::/32, country:US];
	RCVD_TLS_ALL(0.00)[]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 195.201.174.144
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
X-List-Received-Date: Fri, 12 Apr 2019 05:52:29 -0000

--Sig_/tcKyC5uvTzgRqepdCg+EQGE
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

adrian15 <adrian15sgd@gmail.com> on Fri, 2019/04/12 07:37:
>  --target=3D"i386-pe" \

No idea if it make a difference, but I guess this should read "i386-pc"?
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/tcKyC5uvTzgRqepdCg+EQGE
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAlywJ5AACgkQiUUh18yA
9HYImggAphSYw3OZwPl7rIaY/1y7n0/SSIOmHTqsPT+y5lBuj/JkI7oxRym5JQGd
Nc3cfU6l6ExfmU4xi70R4MDFhxt0tF2gb1RRPhuxCPc5Is1HGdCtusWfuXaFA3FE
VHJADvDDf1weM/2ootx7fL/EWdpb5fa+ZCqhH3bT13WbY/CaSewewFuC5vNsdTrI
FDd13yMlQ+wolhUcHy7EoK1M7dlCDXrEWwLsBD7G7vBe7XPDkuGI8fR0/u//ZLDY
4FN2ObRrbi3pOWHbEBDrjhtQSM5JJFsH/KWsdBfV50iI8VuaDIN4a4uDDWv4yIaS
HgrKGf+2HkOtxmqdu/h7SZbaoMLTSA==
=ga4+
-----END PGP SIGNATURE-----

--Sig_/tcKyC5uvTzgRqepdCg+EQGE--

