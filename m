Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD4C9C27C40
	for <grub-devel@archiver.kernel.org>; Thu, 24 Aug 2023 09:03:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qZ6FZ-0006mg-Ek; Thu, 24 Aug 2023 05:03:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qZ6FQ-0006lj-HV
 for grub-devel@gnu.org; Thu, 24 Aug 2023 05:03:24 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([81.169.146.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qZ6FN-000621-QU
 for grub-devel@gnu.org; Thu, 24 Aug 2023 05:03:24 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692867781; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=O9RominOdsFUyBDFQh1S2r23knCGsMoxFMQ2LowdZVnpKMi0xYAgnqTZjRX14ii1No
 JPpZcAq9i4CAxbG934zpMwKZXvhsouG4xrWklL9ljrkAWznrP1EZoDw42Qip+RaDObVZ
 f2wvR1xFd49/DfaVLe9/HTkrAA+SytELXa9/lmqtFU/Se3KK8D+C8o9TQn4nKykE4DXY
 gmb4tvmERtyjP0ggK46yvOU218sn/cMhjDznlBClL1w/fqHR3KXar/kL5dzfOKILwXLY
 CDsIH8mFNpSLogfuVdK6ZvC4Pq4AjKS5b1BgNygK9PFSwbc76cKxpmH892pgG5FCkRld
 Taiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692867781;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=XzTYO9wU+2AVYIWOCUQ6R4W9vfRaAWZwTPFbmgKoKso=;
 b=m+ZAbQPliqZuxqy2Wa92gk3KeOp7eEW174GR4Uucw/AVheBxwHqfnFpUJ7KQxgWxA/
 hfaUonyAzcypG5o0qI5H7q8Yo6G1jCm43hmmpEJ2u7ijeV3fOEtA14kqWhHPZRHGBsoM
 d1+DmOrBJEC+yTBnAfk4rOT6+qO2sMSInn8Fimawii8uSmWxN8a9HJb/G396ivwQApZb
 EU3mx24uriStTXKEILMYTadXozK2y+Ty40Fb8w9vlEsD0CZfFnajBece+riWQxzOuLHf
 SiQuVsbwXoXkj77ifNJFh3JGYV0quM2SpLBYub1r1cpQW8ZAmJoMNPRJOMLS7TzIbw98
 yWtA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692867781;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=XzTYO9wU+2AVYIWOCUQ6R4W9vfRaAWZwTPFbmgKoKso=;
 b=P1RpWjswt8lR6rAuzmmCM/9TqvH4QXWiF0kF6mMBlwnmoqECmscAnwryJNGZIAh0gT
 TiGxrWk5u/ST++FiT3iu/bnbOg3FonyRg1HHOVmXOA3bNcPlxdpaPOx1Ev3XetNyygWi
 Dex0t/uwbMxtlCyAaWj3MY3QWmE3vkQGtQk+6Sebiea3PnSMdz82B85GXUfkdU7k9+rQ
 rli2S0OKA0nKSNbXMlQU5LbITPKC2D/iRautZ33x20TKx/KusaeaxWx0BIw65r+1wp52
 5zSJsH3NoCzJWDehbjiaUZAbTz6H1Rc29HaHcM/OHL80+pOK/5H7Kmei/1sFhdaCPAwF
 LaXw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692867781;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=XzTYO9wU+2AVYIWOCUQ6R4W9vfRaAWZwTPFbmgKoKso=;
 b=7RjeQ11OE7+MGw0ls+ZN8jVd8EhG3KuJUKgkLZ9Y3Bqdk300nNaGibURF0C5GX00pw
 8NOB4yofX6ej4aVe6mDw==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR4ABCIbR/s8zIA1zUifO7+7vghc7XR7nT8G6VGcQ=="
Received: from sender by smtp.strato.de (RZmta 49.8.1 AUTH)
 with ESMTPSA id gb2fcdz7O92xBiT
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Thu, 24 Aug 2023 11:02:59 +0200 (CEST)
Date: Thu, 24 Aug 2023 11:02:49 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, Oskari Pirhonen
 <xxc3ncoredxx@gmail.com>
Subject: Re: [PATCH v2 0/2] Fix documentation issues reported by Olaf
Message-ID: <20230824110249.3b19f52c.olaf@aepfle.de>
In-Reply-To: <cover.1692728553.git.development@efficientek.com>
References: <cover.1692728553.git.development@efficientek.com>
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
Content-Type: multipart/mixed; boundary="===============2726451908531534751=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2726451908531534751==
Content-Type: multipart/signed; boundary="Sig_/_6hbYdyHmMx9u+Nnd9Uy2j5";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/_6hbYdyHmMx9u+Nnd9Uy2j5
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Tue, 22 Aug 2023 13:26:27 -0500 Glenn Washburn <development@efficientek.com=
>:

> Olaf, would you see if this updated patch series fixes your issues?

Yes, this fixes building the documentation in SLE12SP5. Thanks.


Olaf

--Sig_/_6hbYdyHmMx9u+Nnd9Uy2j5
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTnHLkACgkQ86SN7mm1
DoCOAw/9FZOwATtKJkxlU7l4RUiVYw5bY0aakBz4rr0El/R2nT2TOxEw2E8Duegq
Z1rwjsI1I40uPOmD1uM+ldsntiCen2+le0osMTV9AwIiqVVanzxcjgHCAc2nqlOa
GMfjhm/F4LGzvRB0Xfo+dAKfwgFp4CJ5iL5lEOb4fx4wym1mQlO6O6mHcf7+1GMw
LwPYvTMGQdiMwX06WMUaNd+b0/mcNBVH/d6MjsU6BwCXYwHKFSIJKnLWGPExCRoF
TxFL1UmfttsBPDo1uOU7MtsnFGT1rSN2pXfvlI+VI/me8slxz0IK5LaaHmjiZaUd
o9ecjri+GfxahWm0z9G2oXJCwqQdtsMwIgawE333h4OsCY77adkV04iFb6wO53wE
z4EeQ4sHN8Ze0vmBk9e1NnEbqdT+7WF2MDyxu9TbkXr818qIwNsrFlz+jjOn/AAx
EthboqQR25OSXQu3ly/dO0XYW6HBUhSrBsgYPEleWC2RaML80HyHTKF9CgoFf/V8
fAkqG3HzGJgbJQwm13r7cy8DxmJP78+pwJMRyQbZaRIx8H1fBURt4eNTE6AkRjNc
aeXSFKrQxNUnmXRCA7T7mcDVTUFovAnZ9oh88hNtVYVPaDpWfXgEhwYjwf6xwpID
gW4juCBRwmU34g2+aTBcKGcoodMrNrnxpaT6QUgZBAYIatsWcWA=
=PxlT
-----END PGP SIGNATURE-----

--Sig_/_6hbYdyHmMx9u+Nnd9Uy2j5--


--===============2726451908531534751==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2726451908531534751==--

