Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p3Xdk-0008WF-97
	for mharc-grub-devel@gnu.org; Fri, 09 Dec 2022 02:17:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1p3XdU-0008Pq-S5
 for grub-devel@gnu.org; Fri, 09 Dec 2022 02:17:38 -0500
Received: from mx.mylinuxtime.de ([2a01:4f8:13a:16c2::25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1p3XdT-0007KK-2n
 for grub-devel@gnu.org; Fri, 09 Dec 2022 02:17:32 -0500
Received: from leda.eworm.net (unknown [194.36.25.21])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mx.mylinuxtime.de (Postfix) with ESMTPSA id 5D8F617ADD6;
 Fri,  9 Dec 2022 08:17:25 +0100 (CET)
Date: Fri, 9 Dec 2022 08:17:24 +0100
From: Christian Hesse <list@eworm.de>
To: Daniel Axtens <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Steve McIntyre
 <steve@einval.com>, 1021846@bugs.debian.org, programmer11180@programist.ru,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [programmer11180@programist.ru: Bug#1021846: grub-install is
 broken since 2.06-3: error: unknown filesystem]
Message-ID: <20221209081724.1c8f062b@leda.eworm.net>
In-Reply-To: <87wn79eukw.fsf@dja-thinkpad.axtens.net>
References: <20221115183132.GJ3245702@tack.einval.com>
 <87wn79eukw.fsf@dja-thinkpad.axtens.net>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.35; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
 |\QFlOg>\Bt!b#{; dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
 ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/jHZy9MHFZERD/UNH0XqChB0";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: pass client-ip=2a01:4f8:13a:16c2::25; envelope-from=list@eworm.de;
 helo=mx.mylinuxtime.de
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 09 Dec 2022 07:17:46 -0000

--Sig_/jHZy9MHFZERD/UNH0XqChB0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Daniel Axtens <dja@axtens.net> on Sat, 2022/12/03 01:41:
> Please try the following:
>=20
> diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
> index df6beb544cbd..855e24618c2b 100644
> --- a/grub-core/fs/f2fs.c
> +++ b/grub-core/fs/f2fs.c
> @@ -650,7 +650,7 @@ get_blkaddr_from_nat_journal (struct grub_f2fs_data
> *data, grub_uint32_t nid, grub_uint16_t n =3D grub_le_to_cpu16
> (data->nat_j.n_nats); grub_uint16_t i;
> =20
> -  if (n >=3D NAT_JOURNAL_ENTRIES)
> +  if (n > NAT_JOURNAL_ENTRIES)
>      return grub_error (GRUB_ERR_BAD_FS,
>                         "invalid number of nat journal entries");

I have a confirmation in Arch downstream bug report that this indeed does
fix the issue.

https://bugs.archlinux.org/task/76168#comment213505

Pleas commit into master. Thanks a lot!
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/jHZy9MHFZERD/UNH0XqChB0
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAmOS4QQACgkQiUUh18yA
9HavdQgA4ZHdAnVLs6dI33Fv/eES3QKixAtw3XVRvB0vT4QV/jfCLeXa+DQm8jdB
jqmeYEM6dTEX/P55MwOWTn944IMu9LOwoNrr4GwccmygS1a+DN7JhpFVt/LwXtXX
G1BI7cMT1KUUZ8IteRLid2UAnBLoj+R/ShHSMa1TmUgRSfipTAagJVRCm+HP1b9p
5p4giKUaR+WFBHqcBl/4NKMg8jvtukubABpFwO8GbFiFuemjQ88PfnPKRxaJDX1D
wIcA08ZfkNVezrQcLZxrl5CWI5vPIKxdZ0D5dajVRpGL1PfKzs+e7Vo/Ra/mrcC6
BvsfedGmGbP1U5tsrsmRz0UCb1EdNg==
=8xd4
-----END PGP SIGNATURE-----

--Sig_/jHZy9MHFZERD/UNH0XqChB0--

