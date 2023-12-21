Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D2C3C35274
	for <grub-devel@archiver.kernel.org>; Thu, 21 Dec 2023 09:13:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGF6s-0003p9-4h; Thu, 21 Dec 2023 04:12:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rGF6o-0003jf-1c
 for grub-devel@gnu.org; Thu, 21 Dec 2023 04:12:52 -0500
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <olaf@aepfle.de>) id 1rGF6m-00051W-5J
 for grub-devel@gnu.org; Thu, 21 Dec 2023 04:12:49 -0500
ARC-Seal: i=1; a=rsa-sha256; t=1703149953; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=PIpvwiDuGiIErx2gfCF1DqWXzqSSLneEBQmylOlvFm+A98VARYky267xawetyiKYK7
 9JslL+A8bZUItI4LzyAxMSoyxy72zv1nHoKD5hbHgccMbIHYj2SMKxOa0MqFas++2WXL
 AXbt2H6vO8rPVqchor7D12CCtagtQ9CIzYGzUVfONSEsWcshvihfHT+51fW2LKcKIozw
 TY8GP523xqMooQ5ADUH+vqWSsHJZ9l72EJnK6QFndOucE2yCrK0JqDtTD9q8rMxuLHE6
 d2At4W1sAMOx3tzA8xUcqzSsb8vg0JzKC5CMdNamYMVFnX9VAO8IBerdOZE3coRBaeLU
 1HYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1703149953;
 s=strato-dkim-0002; d=strato.com;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=ozFrDoaOLL7UycVDX9kd24pea36+D2amh+otC/Xz+s0=;
 b=szhHlUOwnlL6oADEMI2/3GRUvZaI8u5RVTbJFrl4WSBSw7n6y4Ld3jl18GNwYyauZg
 yAZwzjPSoG90CRAcS29ZYRyrzQILr9L9OQX/23GmWg+78snqt3aKgUjhWrXwcIKzo4/P
 8owCCVTh9/aTwrmt7odIYYX7K5BosOQz1O/tPU8drKUvtO8Y8HbLrjWFEHCaY59UzHVq
 334T8kRPqPe3GbQM3f0bOI8DZBEG9orZTL8jEbbhu9i+/f6FNRBk7vWzEJ92cvqMCD9c
 qf+xlrzGX/GMqwoCbQttgECd82a2Y9gqNMrg6ZE+uwW98Q1U7aayM7AoDerJeYfR1UdZ
 YDYQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1703149953;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=ozFrDoaOLL7UycVDX9kd24pea36+D2amh+otC/Xz+s0=;
 b=SQ8LZKnNup3E7t7Y2BvrDQmPsKOp9Am0YXNIA24ArylnY+pgC4tVltrY+Kk1zVnX6+
 SfCOZpYkYFvLMjGaP6jaer0ycjjsBpDqIcqnAKRXzqAVMmPHESJF91eWROmJz4FfuGJ+
 COkVZCj698+grkABW0IbBoYwL33naNJt/APxCPkZet/FZlki31CFI7xoMq87VGpsJ+th
 m1CeYW1JHi40Rrk4RpgvVrEmfR+Y6nJOUpOlyDkXtS4XoFIEDL7kqpS/bGsDPy2KHbpv
 P2n6L55DTokTDub715G/8oWFzsfTg3M49KxlAxlpgdUzPBLf0Y4LfBHtZ+MEc6pGopjl
 /pCw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1703149953;
 s=strato-dkim-0003; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:Cc:Date:
 From:Subject:Sender;
 bh=ozFrDoaOLL7UycVDX9kd24pea36+D2amh+otC/Xz+s0=;
 b=SwKDQTs8ZVzEvz5YJ6psRceELgN7UiN0XvLIJ7SywewDphCqmuejlqidu+mYjfVQ+1
 +IyCTuXzGGEQwbHD6GBg==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QLpd5ylWvMDX3y/OuD5rXVisR5UkGIOx/sS2MhkgrKDOImVlgA3HR5640gVpzHNQ=="
Received: from sender by smtp.strato.de (RZmta 49.10.0 AUTH)
 with ESMTPSA id Lf46f5zBL9CXvie
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Thu, 21 Dec 2023 10:12:33 +0100 (CET)
Date: Thu, 21 Dec 2023 10:12:24 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
 osteffen@redhat.com, mate.kukri@canonical.com
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
Message-ID: <20231221101224.61f9121f.olaf@aepfle.de>
In-Reply-To: <ZYPmj-z84DpRk7OQ@dj3ntoo>
References: <ZYPmj-z84DpRk7OQ@dj3ntoo>
X-Mailer: Claws Mail 20230817T113819.a897c59c hat ein Softwareproblem,
 kann man nichts machen.
MIME-Version: 1.0
Received-SPF: none client-ip=85.215.255.22; envelope-from=olaf@aepfle.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============2775977302244209220=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2775977302244209220==
Content-Type: multipart/signed; boundary="Sig_/5EzvYq6MYV/6d4SnZVJKcPT";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Content-Transfer-Encoding: 7bit

--Sig_/5EzvYq6MYV/6d4SnZVJKcPT
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Thu, 21 Dec 2023 01:17:35 -0600 Oskari Pirhonen <xxc3ncoredxx@gmail.com>:

> Fixes build failure due to the extra_deps.lst file not existing in the ta=
rball.

Maybe maybe maybe this is another slight hint that this file needs to be ge=
nerated at build time, like all the other similar files?


Olaf

--Sig_/5EzvYq6MYV/6d4SnZVJKcPT
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAmWEAXkACgkQ86SN7mm1
DoCL2w/+Kg9q4ED8C1yWwd+lm4IuiqAAdwGm7qz9CV6vpDTL49rdvzrZinw4dWYA
I/YpZnYHf8zjrp8is5AjkD3L9OxBOzzWXUGsFhHWuR6O87qD+Had5fqME/yEq+RD
iuQyfZqgGnHq7Dx4RNuVvUfy0NN+erWXOJFS51eqWJwWh1d7ohpRGwU57G/8Ozd7
Vk/nIw8y45rqr0x6INeF37p7y1rm/NAf8dtnG8WXqDNDFeAcguYUQnfHZdMvjt4v
2dBTwYX/66CiYiXcZKrd9u4PDh9IThumSvyy1g0JsyWEjbSsbgwXFabG2fbjYG7b
ej35WH+fzPigkixe8tCg76uj5x79sigb66A9ZqtAEOAfGBmaU/9qcpuDjMIenSBt
7m1IIxn0Syn9+cq59UKGhm4COGSez4syQPe0z9pm9MWf5wpyw0q4DaimK+6dhgqI
MTM65ADpe64GOMPaJGRSjDplD9UucqQfHOFYjVFgOpv9YvBltgAzOynilDYNA3TE
4MT9k/Y7om/u5K982FZqglP+39oXgM0fG0xUDhBAhD8yl1fPrRB3cBaF5YHlCKuL
9HnQ93zKh4bgaYM2PWT03j+GMiXosf+PjG26sOYkrwqsWtcSyxKTTIlWxFt+S1ni
KGXdgpIYoVsrtadZNtF1cOKW8CHGd+fD2KDx93nqiAEMrUDQ9GM=
=Qd3A
-----END PGP SIGNATURE-----

--Sig_/5EzvYq6MYV/6d4SnZVJKcPT--


--===============2775977302244209220==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2775977302244209220==--

