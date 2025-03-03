Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 035D9C282C5
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 07:56:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0f4-00017n-AF; Mon, 03 Mar 2025 02:56:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1tp0eZ-00015r-Ot
 for grub-devel@gnu.org; Mon, 03 Mar 2025 02:55:55 -0500
Received: from mx.mylinuxtime.de ([46.4.70.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1tp0eX-0003o2-Kg
 for grub-devel@gnu.org; Mon, 03 Mar 2025 02:55:55 -0500
Received: from leda.eworm.net (unknown [169.150.201.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (4096 bits)
 server-digest SHA256) (No client certificate requested)
 by mx.mylinuxtime.de (Postfix) with ESMTPSA id D18CE298959;
 Mon, 03 Mar 2025 08:55:45 +0100 (CET)
Authentication-Results: mx.mylinuxtime.de;
 auth=pass smtp.auth=mail@eworm.de smtp.mailfrom=list@eworm.de
Date: Mon, 3 Mar 2025 08:55:45 +0100
From: Christian Hesse <list@eworm.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, b@horn.uk, dja@axtens.net,
 jan.setjeeilers@oracle.com, jonathanbaror@gmail.com,
 lidong.chen@oracle.com, mbenatto@redhat.com, mchang@suse.com,
 nils@langius.de, ross.philipson@oracle.com, tpowa@archlinux.org,
 eworm@archlinux.org
Subject: Re: [SECURITY PATCH 00/73] GRUB2 vulnerabilities - 2025/02/18
Message-ID: <20250303085545.6a82d9d2@leda.eworm.net>
In-Reply-To: <Z8GysaoIHU1BrYxF@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250221110654.29b597c1@leda.eworm.net>
 <Z7yDi8feZKYOQexq@tomti.i.net-space.pl>
 <20250227110344.45e8320b@leda.eworm.net>
 <Z8GysaoIHU1BrYxF@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.48; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
 |\QFlOg>\Bt!b#{; dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
 ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
X-Spamd-Bar: /
X-Stat-Signature: fx4mdyd7y51ezjsutrewqw6rnsnwks3h
X-Spamd-Result: default: False [0.00 / 15.00]
X-Rspamd-Server: mx
X-Rspamd-Queue-Id: D18CE298959
X-Rspamd-Action: no action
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
Content-Type: multipart/mixed; boundary="===============8339039133175639745=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8339039133175639745==
Content-Type: multipart/signed; boundary="Sig_/LD+We2_1VxPF4B24Ec17lPP";
 protocol="application/pgp-signature"; micalg=pgp-sha256

--Sig_/LD+We2_1VxPF4B24Ec17lPP
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Daniel Kiper <daniel.kiper@oracle.com> on Fri, 2025/02/28 13:57:
> On Thu, Feb 27, 2025 at 11:03:44AM +0100, Christian Hesse wrote:
> > Daniel Kiper via Grub-devel <grub-devel@gnu.org> on Mon, 2025/02/24
> > 15:34: =20
> > > > [...]
> > > > The current situation is just insane. =20
> > >
> > > I can understand your frustration but I am afraid we are not able to =
do
> > > much about it at this point. Sorry... We have problems with finding
> > > people doing security patches, forward porting, reviews, tests, etc.
> > > So, simply we do not have resources to maintain point releases either.
> > > Though if somebody wants step up and make it I am happy with that... =
=20
> >
> > Well, that is... unfortunate.
> > But I can understand that, my time is limited as well.
> >
> > Anyway... Any chance for better communication? Would be nice to have
> > information and access to the changes in advance (under embargo). That
> > way we could at least test and evaluation without pressure before pushi=
ng
> > anything. =20
>=20
> Sure thing! Who is GRUB security contact for Arch? Could you share
> his/her PGP key just in case?

The package page [0] lists Tobias [1] and me [2] as maintainer. The official
mail addresses alongside the keys are linked in out profile. Is that fine a=
nd
reasonable trustworthy for you?

Thanks a lot and best regards,

[0] https://archlinux.org/packages/core/x86_64/grub/
[1] https://archlinux.org/people/developers/#tpowa
[2] https://archlinux.org/people/developers/#eworm
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/LD+We2_1VxPF4B24Ec17lPP
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAmfFYIEACgkQiUUh18yA
9Hac4Qf+PKlsiyoq0i6iDvKCKLHfpgrTxroXm45y7Ph2f5LODzTBC1SMgvz0RDNp
7yPksl1j1uh14ST+9j/SaBak6cm+ATvL8UylHEwDNlv5Qb14ShXud3mI5ZAJUAkT
N8BjAymKX8gre+qL8+cN49Puioayi/ad1Y/BgWkknm3kp3nkS/psTMZAkJDrei1L
5T7+l7GXwYQehVtaDjdsCF5y7qpB/Af0URly10IwLe4VS55IBaWvbm56Jsqgkiwc
UGnDUOyDmFp2bwBK3G+AOJtNxMQbQfYTfZW6nFzabVjySIS5lhQrmMr6zWRDTcxA
rwqAKqhqt7tRiynfP0kjrQivGQCRLA==
=letW
-----END PGP SIGNATURE-----

--Sig_/LD+We2_1VxPF4B24Ec17lPP--


--===============8339039133175639745==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8339039133175639745==--

