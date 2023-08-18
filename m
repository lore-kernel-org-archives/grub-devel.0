Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 865B3C001DE
	for <grub-devel@archiver.kernel.org>; Fri, 18 Aug 2023 11:22:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWxXc-0003dQ-Aq; Fri, 18 Aug 2023 07:21:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWxW4-0003DZ-JC
 for grub-devel@gnu.org; Fri, 18 Aug 2023 07:19:44 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qWxW2-0001uB-6B
 for grub-devel@gnu.org; Fri, 18 Aug 2023 07:19:44 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692357578; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=kZ7CEmHJgDAicOT25VUfuh1RZIiMQPogHatcTNqrHtedXIziEqwRDINYUucQMOr8J8
 cq7/sPlIQcASreO1uBzuE0OHX1yHG0pZp5bSmmR2PdmlslUJdQnNEvmbdGaNODM7/EX6
 3Uw5MD5RDSz+/ZyORi9be2NO6vDw/173+bA74AMmh4GaC+CfJhzFkQlIPN0IQKDHX/zY
 T1EEAu2+CLUwR+emsO7447PNTPA5Fggj4wRQPmpNYKHrJkgHdb+vZEiCVU83vKRBVmiK
 ZhPGr5DLvz23InEgcSQP2b4kpvzvRpVVDnaZ23wxTaU9Uwy5MJ4JM2iYKxe7KLb36+Tr
 hNUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692357578;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=WuuI/od3zUpp/cHmV5smM9aWMHlHnkz8eKlXK+DdkIc=;
 b=rCRUVpg8vbCMSFfIsZLL9kYmc56v2j5f8ze2Minv7pXBwaxxZ/5xCeMaGq8ABdZBKf
 lhZDDWbGtGXVppKVWErM3wPxOw7SvMH4fI2RPM9RJ6FWs/oQexIfH2GsEAYPpUooUSkg
 4OxPmBi1tMPwO8TOAq/bV4Svyg/XbWoaSb+2bs6tVnn3Z2QdFSsXJ0MiD0xqXvTEzAJe
 ImcDAykCbQIXph9Q/RW8fJSAJP4pfeTczujlS+j6L+ygbmep/7De6N+gLD/sYeQgWZvN
 eGzSIePIXshTSZ4fZUxCBAfo+cIa55PTjadnIOEyhHc87JSXWHqgm37OxIgYE/4HW4CR
 yEkQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692357578;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=WuuI/od3zUpp/cHmV5smM9aWMHlHnkz8eKlXK+DdkIc=;
 b=XNBxVIo/oCusMl8NwfDT8kv2Tj75y6PgQK9ez2RwnCPVKOCQMXpJUV6z5x/rEkUDR0
 Sx/2JDcRcTOUlRhcrANH7EoruUjdlc3tmtTeBpJxzjmIVSZiEKyCdpX1exeSutpvutnh
 ZZLex2jOPrRVFLx6ZHlxwO+dKMQNKlKUg9FxU5NdVTHactIA3U6XD+KF1pnbBMO7M1VZ
 74m6JTaAJlgzHuF5UtF0xEX6sxpMg9bhOE0v+YBqPkAqxPULoetY5nVupsX1bMDAmNCr
 Y+VM/XUthHxbX4R6YSdIcjfLanmIJZfSr/jlYLXPcBkSEwi2xRmIYzzyc5IqcZsaNM3Y
 EbFg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692357578;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=WuuI/od3zUpp/cHmV5smM9aWMHlHnkz8eKlXK+DdkIc=;
 b=UuktFNNeNXG6jKivd7hrNGwev4H28PlMN1mppXoUDVLiO1fxLGGLe+E6r7uR6hwDN7
 mdOjVifVMI7Ji4YJY1DA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR4UUWIPk3s9GjW1rTEFhlMSmfDklnsWI0rggmn"
Received: from sender by smtp.strato.de (RZmta 49.6.6 AUTH)
 with ESMTPSA id tf602fz7IBJb8KD
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Fri, 18 Aug 2023 13:19:37 +0200 (CEST)
Date: Fri, 18 Aug 2023 13:19:31 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: regression in cryptomount -u
Message-ID: <20230818131931.7b82a204.olaf@aepfle.de>
In-Reply-To: <20230817153152.43d4091b@crass-HP-ZBook-15-G2>
References: <20230817105037.13760a4a.olaf@aepfle.de>
 <20230817153152.43d4091b@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 20230724T063118.58ae3d58 hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.20; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============0251679839301934693=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0251679839301934693==
Content-Type: multipart/signed; boundary="Sig_/ndJyW.uvj0dw1OpK.VX6A4r";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/ndJyW.uvj0dw1OpK.VX6A4r
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Thu, 17 Aug 2023 15:31:52 -0500 Glenn Washburn <development@efficientek.com=
>:

> Would you like to send a proper patch to the list or should I?

Please go ahead and propose a proper patch/fix.


Thanks,
Olaf

--Sig_/ndJyW.uvj0dw1OpK.VX6A4r
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTfU8MACgkQ86SN7mm1
DoDtxg//V/xzuqjVkFUwKqDIoHLtzL/sK/VyVvAhnYmP2PXiHSmQyEo2wZAFBA9X
GhM9fksXQiptxRucfmkqgBCRNbLGC3I835F/hpfKXqNzOzG17kZWWyW6kXc9XO2I
7Wi6/mBxkQI2mEhn3pgqm+Am3bulfVsLMwRFIm4+0NBbbPvDX6/xnY/NPFZhH+FB
aZTI5onr4TAsxgihPks6rSbYib9DLOcaIZcujEvDwpCByKKhnrkKLhuYoLtHQkMt
mXZxasMs5my1rK6gz6ByQLllhPC+wLhN7b7xp+MogFnVhTzVx5bHQ6QTzFakYrSm
AiaRR7JPLTnhmMCAbXq5QcZuw/jLLnAI3Uce9oAkC5FzxwA5LJwx1rQlPtTPlcxz
XKAGL1x884F5tsZudymCPUULDrWdql4hw8NZvkfD0q065HZe45bYiMk+0mEslrbL
XJBblNpEvHbZDRrsWchPObhSlzHbs9Nep1RztGTe1cJlctFCSvwlC0IfqgYU5TQn
Z3SjklylBzsaupcww/6fNxnj4/TlOBK8NAekqL/ODhU4RwOR87T4V8gDtaNjHah8
fMBplWdaHYi5BBcb3B7OeV5HA1yS7xkXJD+lTRnN5t+w7LIAO5H7V1JHGbCavZh5
gD9C2o4J2ULjL/jd5jktJ3iIu/j2Q6leL191s4v13q5Go4DsDEI=
=c1ED
-----END PGP SIGNATURE-----

--Sig_/ndJyW.uvj0dw1OpK.VX6A4r--


--===============0251679839301934693==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0251679839301934693==--

