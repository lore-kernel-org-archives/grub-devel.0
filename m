Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09C99C021AA
	for <grub-devel@archiver.kernel.org>; Fri, 21 Feb 2025 10:07:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlPw0-0002I3-AC; Fri, 21 Feb 2025 05:07:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1tlPvy-0002Hl-Eb
 for grub-devel@gnu.org; Fri, 21 Feb 2025 05:07:02 -0500
Received: from mx.mylinuxtime.de ([46.4.70.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <list@eworm.de>) id 1tlPvv-0004y1-Sq
 for grub-devel@gnu.org; Fri, 21 Feb 2025 05:07:01 -0500
Received: from leda.eworm.net (p5085a8ac.dip0.t-ipconnect.de [80.133.168.172])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (4096 bits)
 server-digest SHA256) (No client certificate requested)
 by mx.mylinuxtime.de (Postfix) with ESMTPSA id 7BA8A2563BA;
 Fri, 21 Feb 2025 11:06:56 +0100 (CET)
Authentication-Results: mx.mylinuxtime.de;
 auth=pass smtp.auth=mail@eworm.de smtp.mailfrom=list@eworm.de
Date: Fri, 21 Feb 2025 11:06:54 +0100
From: Christian Hesse <list@eworm.de>
To: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 b@horn.uk, dja@axtens.net, jan.setjeeilers@oracle.com,
 jonathanbaror@gmail.com, lidong.chen@oracle.com, mbenatto@redhat.com,
 mchang@suse.com, nils@langius.de, ross.philipson@oracle.com
Subject: Re: [SECURITY PATCH 00/73] GRUB2 vulnerabilities - 2025/02/18
Message-ID: <20250221110654.29b597c1@leda.eworm.net>
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.3.0 (GTK 3.24.48; x86_64-pc-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
 |\QFlOg>\Bt!b#{; dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
 ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
X-Rspamd-Server: mx
X-Rspamd-Queue-Id: 7BA8A2563BA
X-Spamd-Bar: /
X-Stat-Signature: izxs7pf8axeq7sxwtobnzuyh5ucns7pn
X-Rspamd-Action: no action
X-Spamd-Result: default: False [0.00 / 15.00]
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
Content-Type: multipart/mixed; boundary="===============4590894747406057199=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4590894747406057199==
Content-Type: multipart/signed; boundary="Sig_/LZYMfO2Of.FCFvWL7/poSp.";
 protocol="application/pgp-signature"; micalg=pgp-sha256

--Sig_/LZYMfO2Of.FCFvWL7/poSp.
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Daniel Kiper via Grub-devel <grub-devel@gnu.org> on Tue, 2025/02/18 19:00:
> I am posting all the GRUB2 upstream patches which fix all security bugs
> found and reported up until now. Major Linux distros carry or will carry
> soon one form or another of these patches. Now all the GRUB2 upstream
> patches are in the GRUB2 git repository [2] too.

Let me investigate here...

Most people do consider Arch Linux a major Linux distro, no? I do.
So it is expected that we do ship a grub package "soon" that will carry "one
form or another of these patches".

Ok, what are these forms?
Let's see what we have: Current git master has 212 commits since the last
release, a whopping 73 of these being recent security fixes. That makes 139
earlier commits randomly spread over the code base.

First try: I started rebasing the 73 security commits on top of last releas=
e.
Even the very fist one had conflicts, so I gave up really soon with a really
huge amount of work still ahead. Is every package maintainer supposed to do
its own cherry-picking and backporting? IMHO this is not a viable "solution=
".

Second try: There's nothing else, no? So we pushed a package built from git
master. Soon we realized that was suffering issues and pulled it from the
repository.

Currently all Arch Linux users are left with a package of the last release -
without any fixes for the countless vulnerabilities. Wondering how other
distributions handle this. Any anybody shed some light on this?

=46rom my point of view as package maintainer I would like to see maintenance
branches, at least one for the most recent release. This should carry
important bug and security fixes. All distributions could base their packag=
es
on that, and provide really stable packages to their users, reducing the
chance of random breakage.
The current situation is just insane.

Well, one of my issues is fixed and will hopefully be committed to master
seen. I can not reproduce the other one - for what ever reason. Guess we wi=
ll
soon push another git package to our users. Holding thumbs...

Thanks for listening and have a nice day!
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/LZYMfO2Of.FCFvWL7/poSp.
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAme4UD4ACgkQiUUh18yA
9HZmkgf+NeXSj4JEGKU/PhudpiHq7KDAikfXNAJ+9X/GiIyoD7YGj/CUkAOsCROw
Qq6qhR3t9yONm/uElxbWvxhj5fHn5rg1XXQ+CzLfDHj7iYyU8CD2AgKLkuUJ9kn8
T1JzZ4T7axUqvflfjpdQAleqDv+XwrUu5Ins5w4kJmpSF0r8wLO77Pe8v/8YwT7k
1ZfSYD4OVzhOnXfXIAUiz8dHqB7798TUpoZPyrrQwM6ZzGJxusk2tl55C1WHs3/L
4231+fzG076s2FnhphWNZXA2ZB1rL5ON24iPPHrxJXl2+Rf0RIPklRvROhPrBfuS
6UTCMjBpekdH9F6Q0xet7izyQvqhWg==
=6qoy
-----END PGP SIGNATURE-----

--Sig_/LZYMfO2Of.FCFvWL7/poSp.--


--===============4590894747406057199==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4590894747406057199==--

