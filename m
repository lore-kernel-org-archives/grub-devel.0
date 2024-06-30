Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66D77C30653
	for <grub-devel@archiver.kernel.org>; Sun, 30 Jun 2024 22:44:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sO3He-0006CS-RY; Sun, 30 Jun 2024 18:44:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1sO3Hc-0006C2-9G
 for grub-devel@gnu.org; Sun, 30 Jun 2024 18:44:32 -0400
Received: from cyberdimension.org ([79.143.250.36]
 helo=rockpro64.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1sO3Ha-0006xh-4a
 for grub-devel@gnu.org; Sun, 30 Jun 2024 18:44:32 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=dkim; bh=Ow/3JTyF/9N+eFN
 OsDstJ3lfNS98BjsddAKqvD4Yay8=;
 h=references:in-reply-to:subject:cc:to:
 from:date; d=cyberdimension.org; b=jURYe1LpHtdncaH7gOxcU+3wvSxVR8omxOi
 1FpLF0wOlLDGF6FMK+7MmQxTIPC4917iicMqkMJhh/liji0lTcDwt51YlbLEK2bzasdUl1
 HziW/FArJk7jMeIm+XCk8HVD1KPIkcvzo0dEfkc0Dy4tLf13qckfHmOnvOTdXg9LsZGSKe
 zQzLITQuB5zNLy6YgvBYSKaIG6R/jNjoPPIXm9tE1UBMliKjQZ3Y8dIE2hrqcKErm0Q6zH
 k3wirXshawa8s7kceRR+EU0rKwCjK7NaR1a/iYf7ou0bCpvc3Bsum3IuuyPv2b7lruojw8
 jBbGqpa55D8Qp5Lps90Vsqn0wsA==
Received: from primary_laptop (localhost [127.0.0.1])
 by rockpro64.cyberdimension.org (OpenSMTPD) with ESMTP id 256634a2;
 Sun, 30 Jun 2024 22:44:25 +0000 (UTC)
Date: Mon, 1 Jul 2024 00:44:10 +0200
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Adrien 'neox'
 Bourmault <neox@a-lec.org>
Subject: Re: [RFC][PATCH v1 0/4] How to add --set=VARNAME to the ls command?
Message-ID: <20240701004410.3221896f@primary_laptop>
In-Reply-To: <CAEaD8JMhCeiiOBeZwQECkTmU0qbj3gssJoF_1xDP819j0eh7OA@mail.gmail.com>
References: <20240630162519.25173-1-GNUtoo@cyberdimension.org>
 <CAEaD8JMhCeiiOBeZwQECkTmU0qbj3gssJoF_1xDP819j0eh7OA@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=79.143.250.36;
 envelope-from=GNUtoo@cyberdimension.org; helo=rockpro64.cyberdimension.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============2549138547163927105=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2549138547163927105==
Content-Type: multipart/signed; boundary="Sig_/fJURA8/ABrqLdnMuGNxULL1";
 protocol="application/pgp-signature"; micalg=pgp-sha256

--Sig_/fJURA8/ABrqLdnMuGNxULL1
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Sun, 30 Jun 2024 20:05:10 +0300
"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:

> Did you try:
> insmod regexp
> for x in (*); do
> ....
> done
> Just trying to understand the problem
I didn't know that was possible, the command you gave me works fine and
fits the bill even better than my half-baked patches.

Thanks a lot.

Denis.

--Sig_/fJURA8/ABrqLdnMuGNxULL1
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAmaB37oACgkQX138wUF3
4mPPHQ/7B+kksRbVzBYJUGqSCVxoxJLvjWdk+8oaEimZK6Ce/RPj81J/gjL05EEo
ZSPbentlC3+nonJYwltFjhdTH78WKYw+IoZjVhaiaGoWc7ivUxbFNnUc3/UFB9R1
0kNoW9P7yRc1WpEjYi9GBe4ByWwt1vuB6/kf4GuWUvUmGOcjNhNRqaoXLyf+QkGD
YNn1wPvckAGwF9hFglu+FLmLnWBzgtsYxe5j3f/aYGLzxZBLvanI+DMur8Z23qbV
DBNHH2kAl/MwqlT71yEVClFTT2RYjzvIciK7iDObtZYo4GRnWr3L289yhC5uGuvn
K88r7Qh7b+4Z4z8ZjiVJTXn7j+Zhs743wz9hmBVmRyYve47YYWU38DdKS2lDbX75
1l34jX4DZiHw33gMSVjT8wVKuMxGabKqVgRXXdElDgDzmPAe3KgtRlrECCluL2a7
TBfE938qHuT9bAdTVZTuZyaYh01H8cbnskSyKc72rxJJbLc+0yMQ5zIbg52zPkSL
1xfRZWVjt8TjkeWFQ6KUnY58ye6UuK6jhRnkrVcmSHNyXbzbaQzRRFu7u7YxwMXw
9vZGtqcuP/ONMJ639g5Yp43NF6yiYmm7ycddFe+KfGAZKEkgM+zBHz/+W79VynwQ
2bASF7XGKGQit0Xa0x4XAZiNjHVPO6gUb7o6otN/RYmU/SJM2qo=
=WZ1b
-----END PGP SIGNATURE-----

--Sig_/fJURA8/ABrqLdnMuGNxULL1--


--===============2549138547163927105==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2549138547163927105==--

