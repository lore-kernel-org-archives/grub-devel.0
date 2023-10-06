Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A57E0E94133
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 21:56:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qosoJ-00080u-Gj; Fri, 06 Oct 2023 17:56:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qosoI-00080k-Ew
 for grub-devel@gnu.org; Fri, 06 Oct 2023 17:56:38 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qosoG-0003NN-Uo
 for grub-devel@gnu.org; Fri, 06 Oct 2023 17:56:38 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EBEA8DCFD62; Sat,  7 Oct 2023 00:56:34 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696629395;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=rftI1AhBpZmGkxoqP8xpC+T/XCvc6jSqlax5ubJauAo=;
 b=ErDy8DQyxIYt54qAhRTtoUUpNv7+V90MQVh3ShBE9Xbvt9OP3J7g9q52euikMLOxZitDgK
 NarNuLX022kEXFO6qhPSa+AZvMZes3nASy5Fh7Q5AKr6PZjk7mXfawUggiFHZL63utkMOW
 9w83GRt7bLN470n8FCB75nqKR1oigOiFk9xCWdSJA2EqHNOtfUYN+lSVWorNYrWKRKnv5B
 L9kCTERw2l6x0l/eNzFfSDD8u/nnRfKQekeU41N+6TIfdt3XKdc0tp538o64oDCekeFyXA
 A07wxWmqkUZW954O6kaVzhx6ZjsBUb0XBuY0Qx09zQ/7EBO+041vTU2IklaKwA==
Message-ID: <8b5b8f1f-e19c-4fe3-be81-8591329981f1@valdikss.org.ru>
Date: Sat, 7 Oct 2023 00:56:32 +0300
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
Content-Type: multipart/mixed; boundary="===============0960068735729951300=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============0960068735729951300==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------QqHRHujnGqKbbzvWf1sGiEgU"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------QqHRHujnGqKbbzvWf1sGiEgU
Content-Type: multipart/mixed; boundary="------------6mOuZ8ae7e09zkaUkvJ5iSME";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <8b5b8f1f-e19c-4fe3-be81-8591329981f1@valdikss.org.ru>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
 <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
 <aba72088-d72f-00aa-cae1-3cfd83001257@valdikss.org.ru>
 <CAEaD8JOfPLdc4vfhjhRWuCJDfC4Y_ErX3WF=uG_id7DX5wqCAg@mail.gmail.com>
In-Reply-To: <CAEaD8JOfPLdc4vfhjhRWuCJDfC4Y_ErX3WF=uG_id7DX5wqCAg@mail.gmail.com>

--------------6mOuZ8ae7e09zkaUkvJ5iSME
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDYuMTAuMjAyMyAyMzo0OSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3Jv
dGU6DQo+IElzIFdpbmRvd3MgWFAgc2xvdyBhcyB3ZWxsPw0KPg0KKHdpbmRvd3MgZmlyc3Qt
c3RhZ2UgYm9vdGxvYWRlciBpcyByZWFsbHkgdGlueSBhbmQgdGhlc2UgMS1zZWN0b3IgcmVh
ZHMgDQpkb24ndCBmZWVsIHNsb3cgY29tcGFyZWQgdG8gMi1zZWN0b3IgcmVhZGluZyBvZiA0
LjVNQiBMaW51eCBrZXJuZWwgYnkgR1JVQikuDQo=

--------------6mOuZ8ae7e09zkaUkvJ5iSME--

--------------QqHRHujnGqKbbzvWf1sGiEgU
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUggpAFAwAAAAAACgkQXNcgLu+I93Ld
3hAAsD8SSWHiwU+gV5XObyYOj89zEugnlezfWEjKgNisN2LqwVO7LEOR7LcCWPrzzPN0kpsvwKLt
WX1tqXCAGgjooyqvWaCNxIEEKWVcq+cREKimVBiCMfolZY7kljlYIaXUlwZ77BpjLjRCOF+O+ip3
ZM0ZMHlpr7zCkkqz/KbIHG1wPycsNdtyBpg9qknUvPgapMH6H8B8s/BZR8Xd0wNb3Yp23ez2h56d
hY6AT34nM7WL9swo3wnGcHATLo3xFVYEzfyMHVIWUzA/BnjP+NlURx5SM4j+HaZ0CTPjVnvSPV3n
H/kLqHh0P3tSxWoz/gqlA6sIQnAObeguiR4O1iz9nT1tclDe195r5IWLixTY4d46Tc6oBaGplysr
vtT8Y4decIagn/icMyMiRzMUbPXGZAohBtqfIJQ3cdsy/e2KRB0n4YDfrEu4SnYphL1hIyOPMOS/
5evDrXCYzUNiT6LYo9Znwutb3+XNx7II4o3u2mip1T8PRMAYBuKYNxpijzcY4BYGZO1+6eSTjjEX
lF9FggKPQJT8VYIAeObPhFFxm2SsVSxLGRsOF/O3b0tbbOfwb8Djd6MvevTo3pXewYQzmr2zvkbo
k2+EtdLaNA0g8WrRyiRuJBTkX9twpiqJZg3XiKVOtXIUaWp3M4cXF9CWpLCLHu56e/7dss+VoasU
wM0=
=qmRJ
-----END PGP SIGNATURE-----

--------------QqHRHujnGqKbbzvWf1sGiEgU--


--===============0960068735729951300==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0960068735729951300==--

