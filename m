Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDs39-0007Og-5y
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2019 10:48:35 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1hDs37-0007N9-23
	for grub-devel@gnu.org; Tue, 09 Apr 2019 10:48:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1hDs36-0002jG-0n
	for grub-devel@gnu.org; Tue, 09 Apr 2019 10:48:32 -0400
Received: from mx.mylinuxtime.de ([2a01:4f8:13a:16c2::25]:52914)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <list@eworm.de>) id 1hDs35-0002h4-BN
	for grub-devel@gnu.org; Tue, 09 Apr 2019 10:48:31 -0400
Received: from leda (unknown [IPv6:2001:470:99c1:714:e078:5e8f:bc9c:af22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id C2923F758E;
	Tue,  9 Apr 2019 16:48:27 +0200 (CEST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mx.mylinuxtime.de C2923F758E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1554821308; bh=W+p6QbOD+IkOBiV+zT+TFdgHYTKApQqP7iLiyzuaAdI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QCTxKZSeVPnfN7A3WEOdRQAZm0raDa6lqZTCa3NLDjCcT9xO+o6m3ExFWcEJ7fWRf
	SoByAKpsPhNTRoeEfWL+x+gGodPiAHT+hQ1mEoFWZ0S7zw2ZMmcusPZzBDR5aLMPcd
	bEBZiAYoU0ZgGA6tdGie36+Ot0GryHhnBLO2mLYE=
Date: Tue, 9 Apr 2019 16:48:26 +0200
From: Christian Hesse <list@eworm.de>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.04 RC01 released
Message-ID: <20190409164826.782f95c4@leda>
In-Reply-To: <CAEaD8JOgaGCKDe3aO78G=ENCGMXX6X6q6WMpjzY55CPrX1vqTA@mail.gmail.com>
References: <CAEaD8JOgaGCKDe3aO78G=ENCGMXX6X6q6WMpjzY55CPrX1vqTA@mail.gmail.com>
X-Mailer: Claws Mail 3.17.3 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
	|\QFlOg>\Bt!b#{;
	dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
	ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/P+akOV1fvOZETQ77b9=aUWx";
	protocol="application/pgp-signature"; micalg=pgp-sha256
Authentication-Results: mx.mylinuxtime.de;
	auth=pass smtp.auth=mail@eworm.de smtp.mailfrom=list@eworm.de
X-Rspamd-Server: mx
X-Stat-Signature: yw57igw49t7sgepjnupqdo8cjfgq8de1
X-Rspamd-Queue-Id: C2923F758E
X-Spamd-Result: default: False [-4.33 / 15.00]; ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_GOOD(-0.20)[multipart/signed,text/plain];
	TO_DN_ALL(0.00)[]; RCPT_COUNT_TWO(0.00)[2];
	NEURAL_HAM(-2.63)[-0.878,0]; SIGNED_PGP(-2.00)[];
	FREEMAIL_TO(0.00)[gmail.com]; RCVD_COUNT_ZERO(0.00)[0];
	FROM_EQ_ENVFROM(0.00)[]; MID_RHS_NOT_FQDN(0.50)[];
	ASN(0.00)[asn:6939, ipnet:2001:470::/32, country:US];
	RCVD_TLS_ALL(0.00)[]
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
X-List-Received-Date: Tue, 09 Apr 2019 14:48:34 -0000

--Sig_/P+akOV1fvOZETQ77b9=aUWx
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> on Tue, 2019/04/09 20:5=
3:
> Hello all. GRUB maintainers team is proud to announce 2.04~rc1 that we
> have just released.
>=20
> We=E2=80=99re not aware of any of the release-critical bugs but we=E2=80=
=99re sure
> that there are some so we need your help finding them.

Built an Arch Linux package, successfully tested booting on i386-pc and
x86_64-efi. This is ready to go from my point of view.
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/P+akOV1fvOZETQ77b9=aUWx
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAlyssLoACgkQiUUh18yA
9HZbzAgAunjZWllCHK5F7OizkWfAkYHx4SOMx3sJeBrPy5xPFg5mfZnuEPK0fsN4
T2IlpgDovRnwgAyNYVgA5JVZS5+AkJkIEuxSHgmIIgNw5d8bKiYoeJVPHwmQPOE9
5fFJeWbIcWn4yWtqI+OmLnoS0AU5MSRYM+YZOLOQuSIOh1wXwdAlBP04pl9nsrh/
NxkzCutpHMZbE0fvIGbL57yyET2eBfS3eRz4EYRNUMEiCH1yEGX1fv5iwB6MIjay
pAVZN66/nQCWGey8keTQAPIojR/dJSik/7SR2j1RDx68MSWYRoWjetO4p1UoYhXg
aDIgsu+k2HFxkBn8zlOClF4V9YA9KA==
=ljUQ
-----END PGP SIGNATURE-----

--Sig_/P+akOV1fvOZETQ77b9=aUWx--

