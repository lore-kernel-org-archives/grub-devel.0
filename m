Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED48FEE7FF4
	for <grub-devel@archiver.kernel.org>; Mon, 11 Sep 2023 10:45:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qfePO-0000sS-St; Mon, 11 Sep 2023 06:44:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qfePM-0000pr-CP
 for grub-devel@gnu.org; Mon, 11 Sep 2023 06:44:44 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([81.169.146.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qfePJ-0006zz-JV
 for grub-devel@gnu.org; Mon, 11 Sep 2023 06:44:44 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1694429078; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=m0VFHl0z4/vxgAb2fK6+u+OFMEX46D/tqsKxd1H9I2p1Lrji9OcN2JODa0NF8ZSmlo
 n4WjhPEbAjMowUAsg3h3CFvGL/Tmmj8ANrGJOvgxxFJhLzt0BfTIfdpQdV4ToAtmPb+Q
 QTnXPGk2BALx+5sFBMC9sUwB/2qRZSb4m99Cytq6oAbCYksIHZsq4pgQycsC5u/ZE6iS
 rdfQvXkcn92XwRXmnNWHTQuhsvSZXyjZ8nFH2qJtU1bXkVl5wNTbJE0mw3RyE7k3p1aD
 ZpVjAX2So+K2yyCgXuw/J//seqGg5edQxhXznSBy6giy3QjDZcvPntsnnqJ7dZVXHTyt
 Vkkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1694429078;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=rdVnbdts/IyuZUGRqAGlm+MrdfG7QUFvC5xBcLXdBLw=;
 b=aVQ7tcdnmjFl7xCS/3VYsPa6HcN0gkfUFMlCY62geb62dt7oA2o9cf89Rh+zWhG6td
 KzMyBhZoppa89kN9l1V7rXgsD9eBCzmCEecCRKZUzYrc1OQwy1g64VqT++ycKXiNyAgV
 SmWqCKjovV7Zvby26bJ07Ak8qJK4HA2dU5bMWCfXqO4TO1c1UEGtNC3ummfFd8MZzuAC
 eDPeehtZFrdHQ0JJ9YA+ZcBUVzVZFwLrvMNqsRbvft3tPHJjT5oE/6Rb4+Eymd9u/vqe
 aFKAxC5KRn0/3ZiVm4s+0D6wNzEHXAoGx1CSKhJE1HHguTV8Zh3SyxE3FTeHDrUckL4A
 3PAA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1694429078;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=rdVnbdts/IyuZUGRqAGlm+MrdfG7QUFvC5xBcLXdBLw=;
 b=RNmLDy/X09sE3UpLVqriPnurJWBcp5jdo9u6bCfOSvwGJhZwmXOr4b4nI9W0nBRclI
 ikxLWVmc528TrEWNXyPhNzlOGq3/sIrtAwUVDhbmGUeZvp01T12w1Dy4AgvBtZq+XjW1
 QsnSn5kdK/XBBNYh+gbQCNwsYUViGTM623l13jWyluBg1fSUVN2Ea/3TWCNaa0EB8w9r
 7iLyVRE+dfJ9A91xuZEagewlyuflksgW29b3S8GPhi20kcrHbGC05nLVACV22Di6jr25
 judt/3ix0nIczvU0xNWuptajuTH/v+l5uOnUGR9LYaQ8C78FfoMJCHZRH1n4qDI1m65x
 xQmg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1694429078;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=rdVnbdts/IyuZUGRqAGlm+MrdfG7QUFvC5xBcLXdBLw=;
 b=m4gkncLNjZUC2FXVvxJJy2aNFUfHG0qROFgxdgMls7VynIxRatgNpJoJQzJXPmLtqT
 gbtw33IWLD5PNUkgL/CQ==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR4VxyIPx/sgnJiEK3tD6h489jQ7BWlTjNiONwLyQ=="
Received: from sender by smtp.strato.de (RZmta 49.8.2 AUTH)
 with ESMTPSA id C041b2z8BAibSJt
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Mon, 11 Sep 2023 12:44:37 +0200 (CEST)
Date: Mon, 11 Sep 2023 12:44:30 +0200
From: Olaf Hering <olaf@aepfle.de>
To: darkpenguin <darkpenguin@posteo.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add support for specifying the boot device by label
Message-ID: <20230911124430.330bc57b.olaf@aepfle.de>
In-Reply-To: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
X-Mailer: Claws Mail 20230817T113819.a897c59c hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=81.169.146.217; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Type: multipart/mixed; boundary="===============6117958381795328311=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6117958381795328311==
Content-Type: multipart/signed; boundary="Sig_/oii.nI++aZSJ.Q+S_UJ=b0.";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/oii.nI++aZSJ.Q+S_UJ=b0.
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Sun, 10 Sep 2023 09:30:24 +0000 darkpenguin <darkpenguin@posteo.de>:

> Specifying the boot device by its label rather than its UUID can be
> pretty useful in various situations (e.g. multiple test VMs).

Yes, this is very true.

It is up to the local admin to decide how the various block devices
are supposed to be mounted. The details how it must be done is
configured by the local admin via the well establish file /etc/fstab,
and of course other block device related configuration files.

As you have noted, any such decision is outright ignored by grub2.

So instead of adding more to the existing arrogance, please remove
the offending code and implement something that respects the local
configuration files.

Thank you.


Olaf

--Sig_/oii.nI++aZSJ.Q+S_UJ=b0.
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmT+744ACgkQ86SN7mm1
DoBHJhAAj64XVXsLtKR6vhQWElfy5mGsmDroZBykQG+AkLPOc8lZvOfGRxXtclsz
ov0OJ12vm/vjDp6e0jV7TYQDqMpjaLso9BBz85TICTdIi6WmwkQOHFL7SkNqBWgs
fquIp3/KwsZS8zMMse1vZzHmmG3pk0G7UL2a33xEXomcA2esbWTSWI2oxdytgSMd
V8UAxvym68HFNMeyOc/+wh8nA8ArRI8W7w7iiuqRTikv9dlS0N8mR966vnk3HQWu
dpQaKjODBqu/UFks4tAGlkZZt2xaHyoO/OttPSGLSUDCGMG3wmtI1VkfFRDVG9JB
ON1Z+gppiafk59pndw605PFzWmMUQyFXX2LEaAUX71KQC0qTYRPGRHHz7QcHNJU7
VYC3Jeffkas4hCsFWQmOED3WyUpaE58ZPrWSA2Y6lm183sv2STlbUS8V38dCi2ku
JUxyohStzNN5a5RQpUX5ChvwkuwuoKOqi7HCT7X+73AmuNqjBfYtE5PNG3gliTty
D3cIy42hu//ZzNXRBMGKsxjEqopr7gesa+pgvqpkG4dq36yw227cUrxs4ZGM7YNO
8sHFuL7FG/BRX12XvSywZuRUvlOS6Gk0nOn9Hc+PfbtgD7WNYrSTqcd80iqdSmXE
FnGJiR+4UubGTtDxoC+Lnw/d7c558sHblEjZzBLJHKcUufS+WxE=
=vhc4
-----END PGP SIGNATURE-----

--Sig_/oii.nI++aZSJ.Q+S_UJ=b0.--


--===============6117958381795328311==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6117958381795328311==--

