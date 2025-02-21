Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF523C021AA
	for <grub-devel@archiver.kernel.org>; Fri, 21 Feb 2025 09:01:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlOuW-000527-6G; Fri, 21 Feb 2025 04:01:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1tlOuU-00051s-B9
 for grub-devel@gnu.org; Fri, 21 Feb 2025 04:01:26 -0500
Received: from mx.mylinuxtime.de ([46.4.70.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1tlOuS-0004Ab-BM
 for grub-devel@gnu.org; Fri, 21 Feb 2025 04:01:26 -0500
Received: from leda.eworm.net (p5085a8ac.dip0.t-ipconnect.de [80.133.168.172])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (4096 bits)
 server-digest SHA256) (No client certificate requested)
 by mx.mylinuxtime.de (Postfix) with ESMTPSA id A24E1255988;
 Fri, 21 Feb 2025 10:01:15 +0100 (CET)
Authentication-Results: mx.mylinuxtime.de;
 auth=pass smtp.auth=mail@eworm.de smtp.mailfrom=list@eworm.de
Date: Fri, 21 Feb 2025 10:01:11 +0100
From: Christian Hesse <list@eworm.de>
To: Michael Chang via Grub-devel <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Tobias Powalowski
 <tobias.powalowski@googlemail.com>
Subject: Re: Arch Linux latest git snapshot has too many issues to be a new
 release base
Message-ID: <20250221100111.3554ca2a@leda.eworm.net>
In-Reply-To: <72rffodssuonk4nktl2msx6tl5n6u6aiklh2byudbe4x7d65fg@g37h4ti4bwuz>
References: <24fb88cb-b5b5-43e3-a02a-a2598b67a93c@googlemail.com>
 <72rffodssuonk4nktl2msx6tl5n6u6aiklh2byudbe4x7d65fg@g37h4ti4bwuz>
X-Mailer: Claws Mail 4.3.0 (GTK 3.24.48; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
 |\QFlOg>\Bt!b#{; dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
 ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
X-Rspamd-Server: mx
X-Rspamd-Queue-Id: A24E1255988
X-Spamd-Bar: /
X-Stat-Signature: pmmp1a3618mgjq4jpgrdti5jcp3rt871
X-Rspamd-Action: no action
X-Spamd-Result: default: False [0.00 / 15.00];
	TAGGED_RCPT(0.00)[]
Received-SPF: pass client-ip=46.4.70.188; envelope-from=list@eworm.de;
 helo=mx.mylinuxtime.de
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5569064725171836017=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5569064725171836017==
Content-Type: multipart/signed; boundary="Sig_/p0njq.qXMSkkEhd_ZQ.PIjw";
 protocol="application/pgp-signature"; micalg=pgp-sha256

--Sig_/p0njq.qXMSkkEhd_ZQ.PIjw
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Michael Chang via Grub-devel <grub-devel@gnu.org> on Fri, 2025/02/21 15:55:
> On Thu, Feb 20, 2025 at 12:27:12PM +0100, Tobias Powalowski via Grub-devel
> wrote:
> > It failed for my co-maintainer in 2 cases:
> >=20
> > - loopback device seems to be broken =20
>=20
> Is the loopback file placed on an ext2/3/4 file system?

It is...

> If so, it might
> be affected by '7e2f750f0a fs/ext2: Fix out-of-bounds read for inline
> extents'. Please test if this new patch helps.
>=20
> https://lists.gnu.org/archive/html/grub-devel/2025-02/msg00115.html

... and that patch fixes the loopback functionality for me.

Just for reference... Without that patch the files were read with their
correct size, but contained just null bytes:

grub> loopback loop archlinux.iso
grub> cat (loop)/arch/version
<0><0><0><0><0><0><0><0><0><0><0><0><0><0><0><0><0>
grub>

So one fixed, thanks!
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/p0njq.qXMSkkEhd_ZQ.PIjw
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAme4QNcACgkQiUUh18yA
9Hbn8ggA6RMcCqHeYgH1ozXDTZye4DUsJ6LIck8rzEA5QGoO6XJuyUzOagHeUPMf
YsADg57kKNUFDt9M80AQWmBSv2a3ZhHk6PQcv2nYEywTvVEcO3Gk7DKl4mdGcN3k
szncY3CCqeLiKN6QRS9D4fIaHUW0jWispno+QO1OT8frntAcef5lgcIjFLvQaScQ
D3fwXq0wXCKZUTTW5D7C0N6fC6LycAH4NY2yDMfq2jokMZvSUniFMFCJ7U8Q1QXw
VwrPqkh4hUnGf1Ulnh2etdiX0posdSZcPzDM5Vq5k7uQ1WszNcd8A7PBKiiftm5K
3dRcPxykcXZE9v39qmdYtDluIuoG5Q==
=yh+L
-----END PGP SIGNATURE-----

--Sig_/p0njq.qXMSkkEhd_ZQ.PIjw--


--===============5569064725171836017==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5569064725171836017==--

