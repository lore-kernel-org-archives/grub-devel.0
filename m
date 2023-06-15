Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q9ufE-0006w7-5T
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2023 17:37:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1q9ufB-0006vR-E9
 for grub-devel@gnu.org; Thu, 15 Jun 2023 17:37:53 -0400
Received: from mx.mylinuxtime.de ([2a01:4f8:13a:16c2::25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1q9uf9-0007my-TN
 for grub-devel@gnu.org; Thu, 15 Jun 2023 17:37:53 -0400
Received: from leda.eworm.net
 (p200300CF2F043900896823aFEaA0f98a.dip0.t-ipconnect.de
 [IPv6:2003:cf:2f04:3900:8968:23af:eaa0:f98a])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mx.mylinuxtime.de (Postfix) with ESMTPSA id 329181EBE99;
 Thu, 15 Jun 2023 23:37:50 +0200 (CEST)
Date: Thu, 15 Jun 2023 23:37:49 +0200
From: Christian Hesse <list@eworm.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, antiz@archlinux.org,
 ardb@kernel.org, development@efficientek.com
Subject: Re: [PATCH] efi: Add missing __grub_efi_api attributes
Message-ID: <20230615233749.636733bf@leda.eworm.net>
In-Reply-To: <20230615144500.13001-1-daniel.kiper@oracle.com>
References: <20230615144500.13001-1-daniel.kiper@oracle.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
 |\QFlOg>\Bt!b#{; dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
 ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/GL_40YLT+MTKYpRIIvj1SlL";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: pass client-ip=2a01:4f8:13a:16c2::25; envelope-from=list@eworm.de;
 helo=mx.mylinuxtime.de
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 15 Jun 2023 21:37:53 -0000

--Sig_/GL_40YLT+MTKYpRIIvj1SlL
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Daniel Kiper <daniel.kiper@oracle.com> on Thu, 2023/06/15 16:45:
> The commit bb4aa6e06 (efi: Drop all uses of efi_call_XX() wrappers) did
> not add some __grub_efi_api attributes to the EFI calls. Lack of them
> led to hangs on x86_64-efi target. So, let's add missing __grub_efi_api
> attributes.
>=20
> Fixes: bb4aa6e06 (efi: Drop all uses of efi_call_XX() wrappers)

I can confirm this fixes the issue for me. Thanks a lot!
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/GL_40YLT+MTKYpRIIvj1SlL
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAmSLhK0ACgkQiUUh18yA
9HYvcwf/RXoz2Y8g14TSJSS309wVzIwAo82QmRXMwGMXrQn9+aYwiASqa10qqGEM
PvRxfuEUwj4K1FDMdmo7ooWugRYq2eGYXBHKzm3i2cHNaTOKIlcGVP+MocUeRSQb
XEIHNK0EVYkRMzXKFLL0ISzwGEoCGeXYumCIFGCtbIXo71Cz6Qs0sGZVdMlB4ay3
rtm/3B9h/tetsxO+KyWfVi01DeIWotwHQyxeN46Vvm6LZcC6zWPnUvsLQKKBFNn1
OS4+dAWj01/uupDiDVVnJKJJksriN2FLmdu31fCtYkhCjYZW3mkhKBVFBshM92sP
dD2EXs3anD0yQBduBRZJ2AHfmjNGvw==
=REjT
-----END PGP SIGNATURE-----

--Sig_/GL_40YLT+MTKYpRIIvj1SlL--

