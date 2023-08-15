Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD983C0015E
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 08:14:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVpC9-0003cw-Th; Tue, 15 Aug 2023 04:14:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qVpC4-0003TB-St
 for grub-devel@gnu.org; Tue, 15 Aug 2023 04:14:24 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([81.169.146.163])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1qVpC1-0002Y0-QX
 for grub-devel@gnu.org; Tue, 15 Aug 2023 04:14:24 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1692087256; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=jIBW7HDV6IJv+u8h1h1jmMB9PVamPZZcNORjMPrE1BUvVqtIwWSjcTN9NQhni5ptDv
 ZEzQIG5e1fDIYJnhds8uqOy42NYXU53lYsi0uDrGanphq+Xv83tihxsuvMZPlNjT5/iH
 TnxLY+RHlU8n9svodtVJQlt+g3WYKTN71d786cXaS+8wA+D9ZD4S5Lr5OfLrScUY//YF
 LqpWg4lAb/dN1DDBgPMV+vPg/NL5KYJmD5EhCSqzq/Y88dVziOfrcCb9gOkcQBpNiP0E
 +3k5sIUrfSzn/FN/f3ID/bUfigHFBglG48R1klsRWQuqto7lp3bXi0fPC4S79IAn7NVH
 1gow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1692087256;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=0kVeSBF+SqDetV/FYhM27iS/IFu1yJGl+73RhBJ01Kg=;
 b=k/miI7UMmgi9sTTOJOQf6LqxHo8MtOCbbJTeMJ9oT9vC2wtWAB8nYdiCY7zDjkp1ml
 Lb3t34LLDOpiz1XeG4t7k+RhZELZEVWLibUPHyNX/w2TMo/OGXDPW0jrdcMhEtn0eYop
 14r88ULkX8xXTXHNxO5VX8WZdneWhYMEGxQ/U734k0S3NNd+J9NY8Ny5sYyEQuF5Zo3S
 mYeBosjYnVnV07KnmcCKG3g5SlnwXbWvYdwMV5ZnGPz0ouOIXLtfZ5upRBePJJhhvg39
 fAX1yMT7IFNcxaeeg8OwH922kfBFZTO3A2fKRDgKHwxeZ0nzqz5T+zmA4PYkUWdgnFyt
 aoyQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1692087256;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=0kVeSBF+SqDetV/FYhM27iS/IFu1yJGl+73RhBJ01Kg=;
 b=BPa21W1RxHpcZOBWz0EsPXZrxLvz3TdT/onXlEjaoBFH+dWDnfD5oqfDb7bNzBrFfD
 pBaX9HSjo6CJ8daf/NWro6fx/BQ6IER2vZK+3xvw/xZyXebvthDixubOL87f9d68Gus8
 RJUTDNx020oPR1+3eP8DIzDhMLa1WWV87mQ0MlgKY8sjGkHCoo/VWflVJko5rStmKc1o
 W1TeU3++n5IMh2pWVUy83jY2XB4dvpoge/3CM53BjHM+BiwoCVIZVLiyrIhfrXK+lnM3
 f7GPf1u/uO/HQkly86nKDypsLswjZiLX2nmkMofN6L8srzK5aOdhUBCnoSbrydQY+zQB
 2VoQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1692087256;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=0kVeSBF+SqDetV/FYhM27iS/IFu1yJGl+73RhBJ01Kg=;
 b=Vqq+8pnEV0iA6bXpY0U4YpIWNz6VzjA6Np9gZwDYFtLMTOgagoqA9e6zcxkne99NWx
 qFoAbySsnNfQzSYAq2BA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5W0GIOBLsFlYBLP6a70ck8itmkUBIgogr7HPCVw=="
Received: from sender by smtp.strato.de (RZmta 49.6.6 AUTH)
 with ESMTPSA id jd2f5az7F8EGCl7
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 15 Aug 2023 10:14:16 +0200 (CEST)
Date: Tue, 15 Aug 2023 10:14:07 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>, Glenn Washburn
 <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, xxc3ncoredxx@gmail.com
Subject: Re: [PATCH v3] docs: Add debugging chapter to development
 documentation
Message-ID: <20230815101407.6123b042.olaf@aepfle.de>
In-Reply-To: <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
References: <20230606054839.212197-1-development@efficientek.com>
 <ZIquBbQsf53q6NYb@dj3ntoo>
 <20230615110609.63hpjjf3kzfp3nye@tomti.i.net-space.pl>
X-Mailer: Claws Mail 20230724T063118.58ae3d58 hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=81.169.146.163; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Type: multipart/mixed; boundary="===============7321505386846146221=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7321505386846146221==
Content-Type: multipart/signed; boundary="Sig_//ZQ1dLP7y4tPdQ4=n9mYgnA";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_//ZQ1dLP7y4tPdQ4=n9mYgnA
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Thu, 15 Jun 2023 13:06:09 +0200 Daniel Kiper <dkiper@net-space.pl>:

> Right now patch is in the git repo. If you want to improve that part of
> doc please send a fix to grub-devel and CC interested folks.

Yeah, that is very unfortunate, because it breaks the build:
https://lists.gnu.org/archive/html/bug-grub/2023-06/msg00006.html

5a3d2b4742dfe4bfe2b51f7b712bc107f75e84ed is the first bad commit

For some reason there is no --disable-docs for configure?


Olaf

--Sig_//ZQ1dLP7y4tPdQ4=n9mYgnA
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmTbM88ACgkQ86SN7mm1
DoA70g/9EQ2F55P17bptve1KZp6F2tPIvoe11wsHukjjXaM4/vwNfT3Uo65B6jFV
wDtd05NW5SiErYs+RqBlduZbD9SQVdYQd8IytknuaOHeE7cJjLZG4J3VbJCTSiAi
pjdllyVHDiynlgfYbAQAxIZ4b6Q7YKyTA4t/17LKO+HoGd08afdZ1PoEuVijOL3e
wkvuqCukNCw90BO1AvncoghEnFUAqUiMcVYYpyXwF157fI2kinGlcwdh1ol5Hrh/
7j0oGj39LmL6BFZJtnNxHHgwpuHlNjulbV1veiz+ZhLlv3Q3a7UgS/aRXtyoaCSL
xN3G5VLtmrIPXPerzwBMMr8zooMDWV37CkN3HVt3VkTV+QiC2XtACljmMcn0oMjx
/ql5wz2wRA51N5v67ilkqCSC9CYfN5WpQF/RT3uZXTMfR2Os6PeWAh9clvZKCKf/
p9wOGrcEItDEG3hIhwFqzBS7jIC8+nLxeaUPdFoKvTZOU9rebcAhAUIMe1q33FM8
01+AHvibSKA4y0a36yibevabZ+Xawvt6CZvjD66T7fJaC7PSULytL10g6B+Kf1O3
0CMPM6uPdX14z3gweybuyzrpcTcKn0iHl3OAFLSL2Nyd4V2rVrUOc8xqloYPkgBf
PN+qURjjpMa/0yVmo6/Ha0IjU+EwJNrhQgxyFm7No+mZ7K2pa9g=
=tn75
-----END PGP SIGNATURE-----

--Sig_//ZQ1dLP7y4tPdQ4=n9mYgnA--


--===============7321505386846146221==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7321505386846146221==--

