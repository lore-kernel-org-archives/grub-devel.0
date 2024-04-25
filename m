Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C4A68C4345F
	for <grub-devel@archiver.kernel.org>; Thu, 25 Apr 2024 21:28:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s06dS-0005wB-Rj; Thu, 25 Apr 2024 17:28:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s06dQ-0005vp-ET
 for grub-devel@gnu.org; Thu, 25 Apr 2024 17:28:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s06dO-0006Rc-DR
 for grub-devel@gnu.org; Thu, 25 Apr 2024 17:28:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58796 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78846AbkDYV15 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Apr 2024 23:27:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Apr 2024 23:27:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Marek =?iso-8859-1?Q?Marczykowski-G=F3recki?= 
 <marmarek@invisiblethingslab.com>
Cc: grub-devel@gnu.org
Subject: Re: Release signing key still uses SHA1
Message-ID: <20240425212753.ebszpuo45fcbhekn@tomti.i.net-space.pl>
References: <Ze_WZe2HVrNnn2oG@mail-itl>
MIME-Version: 1.0
In-Reply-To: <Ze_WZe2HVrNnn2oG@mail-itl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============7307772275440855378=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============7307772275440855378==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rarkkwynkqbt5hbn"
Content-Disposition: inline


--rarkkwynkqbt5hbn
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hey,

On Tue, Mar 12, 2024 at 05:13:24AM +0100, Marek Marczykowski-G=F3recki wrot=
e:
> Hi,
>
> The key used to sign release tarballs and git tags still uses SHA1 for
> its self-signature. Is updated key somewhere already?

I have just updated it. You can find it at
  https://keys.openpgp.org/vks/v1/by-fingerprint/BE5C23209ACDDACEB20DB0A28C=
8189F1988C2166

Please drop me a line it works or not...

Daniel

--rarkkwynkqbt5hbn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvlwjIJrN2s6yDbCijIGJ8ZiMIWYFAmYqytkACgkQjIGJ8ZiM
IWaWOA//aABqnv0bQTA1/ppB8y9O1UJ4uUU3BL1f0WDKyAJ+oXIviQ7rQ8IOgIQC
WptRnrkKCl2EpB+vZk6Wu1Z0pQYWmePl79lWuWSCI7CKvZ2cJSJR7E9Jj2A2Ubgb
ln7ezDOGdpsKdtyPUKFQpo3g/768Zg0a3qfPEhDq6d0h9897WZOph64esS/Epxco
DOCiFJ4EbVdSZ7y59fMCQptFtReNU1SWRneQBJIqts1U+AMn5AtqAATz2SLTAKAk
YyulB7gLfxkF8pdeeDHml+l1wkA+8iko+M5ITXkLUBh+SZ2Fjab+cHTEvHm9TvsI
ohP5NSX0UWb+0AZNfEVQocDL7JmItkwIVzPlA88y1VF472JeYalJQyuTaVVZra7v
EpF1nz49t0JkZ3Tfye1hnQWfyoZBwY1YBajC7/AqQ30UQO5BlgpZDee7SNMTYI+D
pLQ4HH7YAY/Gq+ZIS2m4YNAFWNcCB/sdS8l3mMjTSreYZFKmAKOIQcbuiv/9mBma
MdiASZbt8DtCwEAstveUO8eIinMhqIH5Vsj81x4YdJNZ8cySHgkI3K8fC94fDL2+
RgewZa/YN6SYINPPuXQdlAYweV+A3vsseUylUua3g9yKUN9WA1g71FPLkTwcn4B4
sZJN4iDgdDjA02hHnbAmPi8vip5LC2xJ3/jAuK5EXvjcuyqly4o=
=GqX7
-----END PGP SIGNATURE-----

--rarkkwynkqbt5hbn--


--===============7307772275440855378==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7307772275440855378==--

