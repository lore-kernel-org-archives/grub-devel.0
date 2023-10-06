Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F91EE81E1E
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 18:34:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qopex-0003YG-5o; Fri, 06 Oct 2023 14:34:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qopev-0003Y5-KB
 for grub-devel@gnu.org; Fri, 06 Oct 2023 14:34:45 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qopet-0005cd-GI
 for grub-devel@gnu.org; Fri, 06 Oct 2023 14:34:45 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9C844DCF0F9; Fri,  6 Oct 2023 21:34:36 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696617280;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=Fr45dwVbXLHXY5SB/16XuJWul4r9RliUA+LtCphNYmY=;
 b=3Yy0uQnVUXr4mXSnfYdvbYYX0J9RhFBw5KW7+UkeRpnES8uYkAvbvwCNBUnRR4LYKURXXE
 ot2gm5IHWbodYlGqZ3WPH6U7JZXYUGJJvfXHJYGhbE7UHn4bvneI/Xs0lHTTy49m3iXdoI
 klFVOTZLPMwXmV3/dhbyR+WIexrxsz37guuDuyUbFBHLeyepcCuwRlOZzRjpPVYzvJ9Hd+
 gnUoYyW5T4OJSkgQRBeYUpcOCJtYW2G9Wn5S8RQ9cWIfNB+BMyavrZ3q77/yN0sfQDvbpX
 anfbabqu0ot421l+Ev5YZkwMLqqF5JVEmBxzYamVJX8iMOgEhGe08IaRpialnQ==
Message-ID: <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
Date: Fri, 6 Oct 2023 21:34:26 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
Content-Language: en-US, ru-RU
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
In-Reply-To: <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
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
Content-Type: multipart/mixed; boundary="===============3628388313051854796=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============3628388313051854796==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------dS8qmajANVbj0FBF5ADcVQwk"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------dS8qmajANVbj0FBF5ADcVQwk
Content-Type: multipart/mixed; boundary="------------3WbuMu0HRAwK7kFrUlM5hW0J";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
In-Reply-To: <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>

--------------3WbuMu0HRAwK7kFrUlM5hW0J
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDUuMTAuMjAyMyAyMDo1MywgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3Jv
dGU6DQo+IFRoaXMgaGFzIGEgdmVyeSBoaWdoIHJpc2sgb2YgYnJlYWtpbmcgZXhpc3Rpbmcg
Y29uZmlncy4gIlNwZWNpZmljYXRpb24gDQo+IGFsbG93cyIgZG9lc24ndCBtZWFuIHRoYXQg
cmVhbC13b3JsZCBCSU9TZXMgYWN0dWFsbHkgcmVhY3Qgd2VsbCB0byBpdC4gDQo+IFNvbWUg
QklPUyBtYXkgcmVhZCBqdXN0IHJlYWRzIDYzIGluc3RlYWQgb2YgMTI3IHNlY3RvcnMgYW5k
IHdlIGVuZCB1cCANCj4gd2l0aCBnYXJiYWdlIGluIHRoaXMgY2FzZS4gSSBmaWxsIGl0IHNo
b3VsZG4ndCBjb21lIGludG8gcmVsZWFzZS4gQWZ0ZXIgDQo+IGl0IHdlIGNhbiBkaXNjdXNz
Lg0KDQpJJ3ZlIGNoZWNrZWQgc3lzbGludXggY29kZSwgdGhleSBhbHNvIHVzZSAxMjcgc2Vj
dG9yIHJlYWRzIGluIExCQSBtb2RlLg0KaHR0cHM6Ly9naXRodWIuY29tL2dlbmVDL3N5c2xp
bnV4L2Jsb2IvNWU0MjY1MzIyMTBiYjgzMGQyZDc0MjZlYjhkOGMxNTRkOWRmY2JhNi9jb3Jl
L2ZzL2Rpc2tpb19iaW9zLmMjTDM0OQ0KDQpHUlVCIGhhcyB0aGlzIGxpbWl0IGFzIHdlbGws
IGJ1dCBpdCBpcyBub3QgYXBwbGllZCBkdWUgdG8gb3RoZXIgY29uc3RyYWludHMuDQpodHRw
czovL2dpdGh1Yi5jb20vcmhib290L2dydWIyL2Jsb2IvMTBmOGZmYzEzMzU1MzIwOWVjMWRk
YWFkYzZmNGE4YTI1ZDNkZWE0ZS9ncnViLWNvcmUvZGlzay9pMzg2L3BjL2Jpb3NkaXNrLmMj
TDQzNA0KDQpXaGF0IGNhbiBjaGFuZ2UgbXkgbWluZDoNCj4gMSkgUHJvb2YgdGhhdCB3aW5k
b3dzIGRvZXMgc3VjaCBjYWxscw0KDQpXaW5kb3dzIFhQICoqYm9vdGxvYWRlcioqIHVzZXMg
c2luZ2xlLXNlY3RvciByZWFkcyB3aXRoIGludCAxM2ggdG8gcmVhZCANCnRoZSBrZXJuZWwg
KGp1c3QgY2hlY2tlZCB3aXRoIHFlbXUpLiBCdXQgdGhlIGtlcm5lbCBzZWVtIHRvIHVzZSBk
aXJlY3QgDQpJREUgY29udHJvbGxlciBtZXRob2QgcmVhZGluZy4NCg0KSWYgeW91IGJlbGll
dmUgdGhhdCAxMjcgc2VjdG9ycyBjb3VsZCBicmVhayB0aGluZ3MsIHRoZW4gdGhpcyBwYXRj
aCANCmNvdWxkIGJlIGlnbm9yZWQuIEl0IHByb3ZpZGVzIG9ubHkgbWFyZ2luYWwgc3BlZWQt
dXAgdnMgNjMgc2VjdG9ycy4NCg0K

--------------3WbuMu0HRAwK7kFrUlM5hW0J--

--------------dS8qmajANVbj0FBF5ADcVQwk
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgUzIFAwAAAAAACgkQXNcgLu+I93Im
ZhAA1iAxdibOy6mK8BcD8o/rloE7MRqgG3aLHX1lvqJNKVLqpjLWJWuhLCLhNWWHqoNQPL4OLw52
1G4DUHn52J5o7ukP95zTUdl3X0O1KL3h9w2Ll3zUSvmWR5wD0Ds+7x7cZnq0nsADIw383zVFFi86
Nd5QtVmVXNHYHPIBZ3r6AOCGFM31SqpOg8SzJcIDQeHW4alhJ/0kTu8l0wmE3btqOGPGRFfRwobr
0zLiqzX/8Qcop4EsuO9WGLd8flCPbmFPw4//IEXojZFOFd5ysmx2MUtSNbZdNUmWurmCP+eIrPiV
EyBRUMlrX5TlS7VeITHj53P9EEuH6H1MrWMnqziRjOw2Fp+WVLf1NkybJuoZWVFxsyNriauhJ2pL
UDwVNCQMDDsdzkc1HJoq1o07G7cbCmfrZ4c/h15LLpbGmDGLZMQZWfA7lChyTEpDg5pHX3k8Kv5H
1R9XQzRUHPAGV69FhzAPeGMpZiHxp5mevVMYBdZ0+b9/AbEq5bC19brB7wXUu8RKYuLqdiTfFGWt
PHvuod4bDe56MXW2G/wVpQGvL1/wTPsSXOAolBRD3nc1m4KM4DEFZcW4g+LopIyWjLfDG9QkMQfK
4tdvS3/wDUW/1HcV7t4TWowyQw/ajL0e8WpTv5K+X8GbgN/LoxyEith/LkM0AIv/g3rCEPTjUubD
9is=
=xk3e
-----END PGP SIGNATURE-----

--------------dS8qmajANVbj0FBF5ADcVQwk--


--===============3628388313051854796==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3628388313051854796==--

