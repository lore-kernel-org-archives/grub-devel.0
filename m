Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qA8Ve-0005op-Ku
	for mharc-grub-devel@gnu.org; Fri, 16 Jun 2023 08:24:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1qA8Vd-0005of-92
 for grub-devel@gnu.org; Fri, 16 Jun 2023 08:24:57 -0400
Received: from mx.mylinuxtime.de ([2a01:4f8:13a:16c2::25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1qA8Vb-0003IS-FG
 for grub-devel@gnu.org; Fri, 16 Jun 2023 08:24:56 -0400
Received: from leda.eworm.net
 (p200300CF2f043900094c7CB47800a7D9.dip0.t-ipconnect.de
 [IPv6:2003:cf:2f04:3900:94c:7cb4:7800:a7d9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mx.mylinuxtime.de (Postfix) with ESMTPSA id 979A61EFDA8;
 Fri, 16 Jun 2023 14:24:52 +0200 (CEST)
Date: Fri, 16 Jun 2023 14:24:51 +0200
From: Christian Hesse <list@eworm.de>
To: Robin Candau <antiz@archlinux.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Ard Biesheuvel
 <ardb@kernel.org>, The development of GNU GRUB <grub-devel@gnu.org>, Glenn
 Washburn <development@efficientek.com>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
Message-ID: <20230616142451.61938270@leda.eworm.net>
In-Reply-To: <a80c10ba-9d4f-ec85-6ddb-6f0c52c6b6b5@archlinux.org>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
 <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
 <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
 <ZIsondJJsDD10q4I@tomti.i.net-space.pl>
 <20230615233640.3b707d76@leda.eworm.net>
 <e242772d-4e8b-3885-e74c-d7aebb5ee7ef@archlinux.org>
 <ZIw6+OlOsLww+Ivw@tomti.i.net-space.pl>
 <a80c10ba-9d4f-ec85-6ddb-6f0c52c6b6b5@archlinux.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
 |\QFlOg>\Bt!b#{; dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
 ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/1Bu1tgLpLXimYJS9ny2jWuK";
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
X-List-Received-Date: Fri, 16 Jun 2023 12:24:57 -0000

--Sig_/1Bu1tgLpLXimYJS9ny2jWuK
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robin Candau <antiz@archlinux.org> on Fri, 2023/06/16 12:48:
> Le 16/06/2023 =C3=A0 12:35, Daniel Kiper a =C3=A9crit=C2=A0:
> > On Fri, Jun 16, 2023 at 09:15:19AM +0200, Robin Candau wrote: =20
> >> Le 15/06/2023 =C3=A0 23:36, Christian Hesse a =C3=A9crit=C2=A0: =20
> >>> Daniel Kiper <daniel.kiper@oracle.com> on Thu, 2023/06/15 17:05: =20
> >>>>> It looks I was able to reproduce this problem. I will be checking w=
hat
> >>>>> is going on in following days... =20
> >>>> Here [1] is the fix. Please test... =20
> >>> Works for me, thanks! =20
> >> Works for me as well, thanks! =20
> > Cool! Thanks for doing tests!
> >
> > Christian, Robin, may I add Tested-by tag on your behalf to the patch?
>
> Fine by me ;)

Sure, same for me! :)

Thanks a lot!
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/1Bu1tgLpLXimYJS9ny2jWuK
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAmSMVJMACgkQiUUh18yA
9HaYzAgAiNiuSxhvHbbBZqOH3ekHOHBudCtghSkncKBvclkeiYAha7QmqdbpcRKa
+kgG7JfjT0cz9tNyORVYe8pgnkYjK37mwcEpeK5nedFk6GMsgf8UiSK5fksodAA4
wGKDiwzbdb3rQ5JhVMIwRs7V2DecvEUvSfT1FYT4uMKc6bjga/3ndT4ODyG7LMf/
0gi1+jUcM+O43+ItnDtQ7W3YGdkATVk8W6ilwJ4kpAOeKMpYtxaagiYBBf9rPdZX
WAVSHHs01vNBqSrT7UP9FK9vetPYv6pEHk3NoddQj6cQ85Vyp/lKzPD8rt6zB2p9
mpDAV3E4TZsBTnEq3Dx3AsIOoa4lkQ==
=I++U
-----END PGP SIGNATURE-----

--Sig_/1Bu1tgLpLXimYJS9ny2jWuK--

