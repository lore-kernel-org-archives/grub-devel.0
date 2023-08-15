Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0E87DC001B0
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 20:37:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qW0nA-0006aW-GN; Tue, 15 Aug 2023 16:37:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qW0n6-0006aG-GL
 for grub-devel@gnu.org; Tue, 15 Aug 2023 16:37:24 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([81.169.146.220])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qW0n3-00015G-SI
 for grub-devel@gnu.org; Tue, 15 Aug 2023 16:37:24 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692131836; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=G2cCTxdA6wbfWWZzWophW2BWxKJoYuAxgsXCVJUOxVYESYEFba5Z2cuM9+vxly2ZT+
 CEQIq51PMEZWKI8pgAtBkIdsSs1unq/CEZY4dkPdC7KHPNr61//xUj5sZDEtKmpZNFcB
 GuR+BMDQH06uIMFlsmr8BzUtZvX8h4F7WRK6ptYTLLHZLpPUNoJFupmqcrzVZQJopMNz
 cdqMEgatUd/muXnRlFSKdrwwBwafaRVQMmI5oPjNFQknR5N1BfJtRvKLPID/wtXt8Szy
 nI0uwQpjCvMvzOyEOV6WMv2Pu7MPxsm2Q6QSeHBbxYjEp9/0P7zMbX/6NGC6DQP+VdeV
 eylw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692131836;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=vFY1e5JEoens0y/oG/0wRs8jvNPq0C+m0cLZRvWiiGw=;
 b=mY7FqYwJ+woPI52S2a0b2+9Ov7VG4Gs+xADWMGfwCa9FltFDtuincc366DljsWmEU2
 V8Pug4abedSFeZDxw57x2FWBGncvmZ+Y5lr/PLtzIGIwMduJxnwY1CNN/aXv4yuJXVRN
 2GIm5TxuaiNARwUspv4PrFo2D8/O9FvHyRAiJCYa5CBXpyLLsMGDg43xQ6lSWWGKdLtr
 CtsKHU4Mrcoolj43kRrJNf8cAB94QGdjfXg9IojnW8S4jckPVOeEZUszn5DAkjILur/j
 e5aHi+B8y6C1xAgTyCgnyclw3ZagLf+b2s0DbdRRhuS3Bv/BLzsvz0iZqNQsWbdwU3CD
 b5lQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692131836;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=vFY1e5JEoens0y/oG/0wRs8jvNPq0C+m0cLZRvWiiGw=;
 b=pGH0O+6Nv43qWLL7zFK04EfR6F4JeEa8HgDdWBsasvtP92DtdvaLyF+TEv/zINd/Pz
 emt1jTlOzffq/PoNsaswRjFHOz0loDvasj8Xem8PqMfLp32W+61F99eVWdit6LXFjoGi
 IdsS3yxEzlwOTiLRTL9bWqTp4lhH9uw7KIVeuJQRntkpQEA4I1Z9JMjMxlneyBKIjm8X
 i7vFnUN/1UuBZwgPMRITMUgkQ9Mckgf1ccPZI5ebCTFuUUPBzbp8X0tq0lAtXvb+O6w5
 ZV+CRXheU111Ic3L599SIQnevK0A5rJ/Sm4echKSI46qsNFG88OD6kXyVl7slnKZQVNg
 RBHQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692131836;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=vFY1e5JEoens0y/oG/0wRs8jvNPq0C+m0cLZRvWiiGw=;
 b=CXHlWEdX8oxIyAAjDlNGgo1CY7vPmeFxipFm0efbLlis10P5ZZg4WN1SHXZC/oYkvJ
 LjCBgVq0+hMf+P1ifnBg==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5W0GIOBLsFlYBLP6a70ck8itmkUBIgogr7HPCVw=="
Received: from sender by smtp.strato.de (RZmta 49.8.0 AUTH)
 with ESMTPSA id n86f7az7FKbG0xi
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 15 Aug 2023 22:37:16 +0200 (CEST)
Date: Tue, 15 Aug 2023 22:37:08 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Glenn Washburn <development@efficientek.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, The development of GNU GRUB
 <grub-devel@gnu.org>, xxc3ncoredxx@gmail.com
Subject: Re: [PATCH v3] docs: Add debugging chapter to development
 documentation
Message-ID: <20230815223708.779e712d.olaf@aepfle.de>
In-Reply-To: <20230815123129.57bc8207@crass-HP-ZBook-15-G2>
References: <20230606054839.212197-1-development@efficientek.com>
 <ZIquBbQsf53q6NYb@dj3ntoo>
 <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
 <20230815101407.6123b042.olaf@aepfle.de>
 <20230815123129.57bc8207@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 20230724T063118.58ae3d58 hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=81.169.146.220; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============3193968334757335783=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3193968334757335783==
Content-Type: multipart/signed; boundary="Sig_/ntx9E.Pm8KHUHf5p4_RClm7";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/ntx9E.Pm8KHUHf5p4_RClm7
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Tue, 15 Aug 2023 12:31:29 -0500 Glenn Washburn <development@efficientek.com=
>:

> I'm not seeing this issue when building on Debian 11. I'm successfully
> building the info, html, and pdf documentation from the texi files
> using debians texinfo package at version 6.7.0.dfsg.2-6. Are you sure
> you are building from clean sources? What version of texinfo are you at?

The sources are clean, makeinfo 4.13a is used.


Olaf

--Sig_/ntx9E.Pm8KHUHf5p4_RClm7
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTb4fQACgkQ86SN7mm1
DoCOvA/8D1Sxc2/fgJJ2Fk9kLE2wS75wVn7AyRwrRUFe4ODx+MyysoPH/uuU7o++
twQ4HPurLsUtYiMex5SYcm6JAUAInVqQ1VOLiux7WVgL7EeUdAK2PNAL3fv+KVs0
Z/eBTO/g63E/q6yMEkD1bTy+Nwe+GUwtwhhf6eOeqT3WtAlQ7mx9E9k9u/KhgVR+
xa3uoJZo6ooRUpRa+4j8KpMWvnq1WNS+HjN5ULukOQgJjJ4FrUZ0FG+gM699Lsc1
jV0BoxyFs98uexTQlaOzfGdlAmnnMDKkIyyBpxhme26pzZFLdPABW/pHq6XRCtxO
O30RUBBVlpkvp5esR112N7fZh7BRQnJxO3CvqfQFdduLoqwpdquaIw+6eUtPdgsj
hZsmcVmc81RrZJNbVzigk1eD+8VjPEGpb668q8b8K6biVCW4yS/hzGVqjQviuU3m
77VMLeVP/9ivYI26QIj9PxzDG/xy6uRgqn0iqROPP9UtXNJEoufbWoHmwWBGk1dv
DzijmzHxtOfHY1PMNdtjd3jzDVOnOB1f5//NhKzFifi/9JP5EulF7LjZPeDFM4iL
JgG/hD5xS+qOj86wVBze6QK4A39MylvuSo2WP18oBHIAZR3oExgQOywy1w+lRYxQ
FkNBScv5umAGTPtlihbGDwhOviyQFrhfWxtHK7qc8RRxUaAUCE0=
=6/q8
-----END PGP SIGNATURE-----

--Sig_/ntx9E.Pm8KHUHf5p4_RClm7--


--===============3193968334757335783==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3193968334757335783==--

