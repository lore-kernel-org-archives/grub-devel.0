Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3C944E94131
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 21:55:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qosmg-0007ga-B4; Fri, 06 Oct 2023 17:54:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qosme-0007gL-Up
 for grub-devel@gnu.org; Fri, 06 Oct 2023 17:54:56 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qosmd-0002o5-BV
 for grub-devel@gnu.org; Fri, 06 Oct 2023 17:54:56 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B49C3DCFD3A; Sat,  7 Oct 2023 00:54:47 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696629291;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=/hjYJaffRhw+6PqHkGP5wSDHUMPMDR9YeVBBmmtjNyM=;
 b=AcLiJTyKjcO7GCo1U0TK9+WDioDDBzLfVy09/69tJ//KdGijIrS6Shq/h4ff7LbVbl/Us5
 x02yPYO5FkLu3GjGbgCZRGLetn5A1AYhF6AhVKGFgfJ0inqiWTRd1GQ7hgFTgPTxZo/wbp
 TilCPhYe1ygCaTiJxrAjhbd13S2M9ymdmpmolhwciBlLOhWNhn6AwzEDgpIH/XTEncj/y4
 8PgV7rKmttvVozwtAMgNs88Kt4leQFk1yWwoNXFUkgpWM9HQZqJ3N44N5fsYtPPP6HiOGS
 eAw44LU82qXI0BkYFIWgPP0aEf6lgBWO5tyf+egiVUlfk/ZENAbpYCdclr8SNw==
Message-ID: <5e5c5dcd-0e8b-eeeb-3d41-72062ed02d92@valdikss.org.ru>
Date: Sat, 7 Oct 2023 00:54:33 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Content-Language: en-US, ru-RU
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
 <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
 <aba72088-d72f-00aa-cae1-3cfd83001257@valdikss.org.ru>
 <CAEaD8JOfPLdc4vfhjhRWuCJDfC4Y_ErX3WF=uG_id7DX5wqCAg@mail.gmail.com>
In-Reply-To: <CAEaD8JOfPLdc4vfhjhRWuCJDfC4Y_ErX3WF=uG_id7DX5wqCAg@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -48
X-Spam_score: -4.9
X-Spam_bar: ----
X-Spam_report: (-4.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-2.797,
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
From: ValdikSS via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2630289375310691409=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============2630289375310691409==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------1TlxGH0Pry97QNLXo16NYwc1"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------1TlxGH0Pry97QNLXo16NYwc1
Content-Type: multipart/mixed; boundary="------------CB50yb45w5BEY04AXYKnSiwy";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <5e5c5dcd-0e8b-eeeb-3d41-72062ed02d92@valdikss.org.ru>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
 <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
 <aba72088-d72f-00aa-cae1-3cfd83001257@valdikss.org.ru>
 <CAEaD8JOfPLdc4vfhjhRWuCJDfC4Y_ErX3WF=uG_id7DX5wqCAg@mail.gmail.com>
In-Reply-To: <CAEaD8JOfPLdc4vfhjhRWuCJDfC4Y_ErX3WF=uG_id7DX5wqCAg@mail.gmail.com>

--------------CB50yb45w5BEY04AXYKnSiwy
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDYuMTAuMjAyMyAyMzo0OSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3Jv
dGU6DQo+IElzIFdpbmRvd3MgWFAgc2xvdyBhcyB3ZWxsPw0KDQpOb3BlLCBpdCdzIGZhc3Qu
IFRoZSBzbG93bmVzcyBpcyBmaXhlZCBieSB0aGUgZmlyc3QgcGF0Y2ggKDEvMiksIHdpdGhv
dXQgDQp3aGljaCBHUlVCIHJlYWRzIGJ5IG9ubHkgMiBzZWN0b3JzIGF0IG9uY2UuIFdpdGgg
dGhlIHBhdGNoLCBHUlVCIHJlYWRzIA0KdXAgdG8gNjMgc2VjdG9ycy4NCg0KVGhlIHNlY29u
ZCBwYXRjaCBvbmx5IGluY3JlYXNlcyA2MyB0byAxMjcsIHdoaWNoIGJyaW5ncyBtaW5vciBz
cGVlZCBnYWluLg0KDQoNCg==

--------------CB50yb45w5BEY04AXYKnSiwy--

--------------1TlxGH0Pry97QNLXo16NYwc1
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgghkFAwAAAAAACgkQXNcgLu+I93LY
AA/+PMGzZTNInBBFKiAFwyPlA4ofx0DQS42UVDV67UaTk6PR92WjU4fO473PgPbcdpEdgA/hktAk
FU8NwEo0/+XFZfcuN1i2I+5Bpe9J9jq+/oh85gNMZIzxB36m3t2t3XK4gFHShx8GomxDD0HK4/Ai
svz03nU/+IkNPGFe7x03OuUmy8iSjmx38JFnQg9VR6Xm6WlwGIS7JLoGpxSAw5fAE9pkULDrc/Er
PPxVYV8fjjTCkghi+HAdGwlQ4Ycl5kxW06OAcjYB/XCPpRsfK9TPaFSgZJQ4rwfHekIKUpEPpVwX
FN4X/ifRggOtlCrnwLcn5siaE0M7Nq/LKxV+BCs6DrOZXlGJCVSgdTq17ADBf5GcU9Y7p99cHUjF
/iGI+Wt0dUkiyMiFnk0tgLdgRs4nEJz/j59K9hC7BfA8YIhMlvIJWzupWkHKL2z/FieNWbhXGK8N
uj0PRTYifB2TOzPypWnkAXq8pjPlt4DjI5i9Rgx1k79J0G5bSU6uNF87Tmg3uNLDcYkxd/FGWQir
Dee7zh8XXsx3IqBiMZJ9dG2Ihg3KRH0J6nNtWw8EQYdZix5Xom8eGuuIxiYYjRpFoAsQ+2Oiwdvx
77YFtBiHrWLqbH/VEiB9xCo9CYEw0rlLTn/SqVA3sXo8d1BlBvaTNNdEkhgVuDvJzF0ko3Adj+Ag
tvY=
=RZP+
-----END PGP SIGNATURE-----

--------------1TlxGH0Pry97QNLXo16NYwc1--


--===============2630289375310691409==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2630289375310691409==--

