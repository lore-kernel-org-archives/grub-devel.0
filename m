Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB812E81E1B
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 17:22:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qooWu-0000Ay-9k; Fri, 06 Oct 2023 13:22:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qooWs-0000Ab-DN
 for grub-devel@gnu.org; Fri, 06 Oct 2023 13:22:22 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qooWq-00042K-Re
 for grub-devel@gnu.org; Fri, 06 Oct 2023 13:22:22 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 79F95DCEC47; Fri,  6 Oct 2023 20:22:14 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696612936;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=TrR+9OanaQC/S6uMdz7YY8zeIetkpFl4On0RM26IYHw=;
 b=YIEeXFFWwGbY6SVC/d8zzfsjUxZgCjR07cDVWlWrXyAweEy2dJ/m6anYMU2DK1d8zC6sc9
 O/cI8qjE01YfYNFyTFGj74pA9J8VQG8zo/mwPk+c0SGKKtdzjSw4hDmgOOu1qQS5TJ7WM0
 tfmJEcbO+53ir3yO5BCxHAt9WvUjeifJCGmZElA9+D+XdXTthpbJb0Ouf7cCJto1xINBW0
 Tc/3dd+CL19IvGUUKwXgHM2lLZdGBXd/N7cnKhxOdyis7mXMIe7ANzNz5Oc8wea6QU+C9q
 Zlpyq3cdN17gmlsM9XIBxzeUhL4Te6km0Xjavlj6OJrPCFlD0b+cZUcEudk7DA==
Message-ID: <0b544ee3-5fd2-74d6-0ce8-51fe62a95fdf@valdikss.org.ru>
Date: Fri, 6 Oct 2023 20:22:12 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH v2] i386: flush cache only on VIA C3 and earlier
To: Daniel Kiper <dkiper@net-space.pl>
References: <20230706213340.73858-1-iam@valdikss.org.ru>
 <20231005165744.vbhbvqfyu274hywz@tomti.i.net-space.pl>
Content-Language: en-US, ru-RU
In-Reply-To: <20231005165744.vbhbvqfyu274hywz@tomti.i.net-space.pl>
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
Cc: ValdikSS <iam@valdikss.org.ru>, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============8334104508624270229=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============8334104508624270229==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------xLovuEhbzRDxhFCLhq2CGXLg"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------xLovuEhbzRDxhFCLhq2CGXLg
Content-Type: multipart/mixed; boundary="------------0YXxgMpPAXe01roqz2XcjgDe";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Message-ID: <0b544ee3-5fd2-74d6-0ce8-51fe62a95fdf@valdikss.org.ru>
Subject: Re: [PATCH v2] i386: flush cache only on VIA C3 and earlier
References: <20230706213340.73858-1-iam@valdikss.org.ru>
 <20231005165744.vbhbvqfyu274hywz@tomti.i.net-space.pl>
In-Reply-To: <20231005165744.vbhbvqfyu274hywz@tomti.i.net-space.pl>

--------------0YXxgMpPAXe01roqz2XcjgDe
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDUuMTAuMjAyMyAxOTo1NywgRGFuaWVsIEtpcGVyIHdyb3RlOg0KPiBPbiBGcmksIEp1
bCAwNywgMjAyMyBhdCAxMjozMzozMkFNICswMzAwLCBWYWxkaWtTUyB2aWEgR3J1Yi1kZXZl
bCB3cm90ZToNCj4+IFRoZSBjb2RlIHVzZWQgdG8gZmx1c2ggdGhlIGNhY2hlIG9uIFZJQSBw
cm9jZXNzb3JzIHVuY29uZGl0aW9uYWxseSwNCj4+IHdoaWNoIGlzIGV4Y2Vzc2l2ZS4NCj4+
IENoZWNrIGZvciBjcHVpZCBmYW1pbHkgYW5kIGV4ZWN1dGUgd2JpbnZkIG9ubHkgb24gQzMg
YW5kIGVhcmxpZXIuDQo+Pg0KPj4gU2VlOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVn
cy8/NDUxNDkNCj4+IFNlZTogY29tbWl0IDI1NDkyYTBmMDQ3Y2I3YTY1ODNhZTE5NTU2ODU5
OWMyOTZhNjA0ZDYNCj4gDQo+IHMvU2VlL0ZpeGVzLw0KDQpEb25lLCBjaGVjayB2My4NCg0K
PiANCj4gVGhlIHBhdGNoIG1pc3NlcyBTaWduZWQtb2ZmLWJ5IGxpbmUgdG9vLiBJIGNhbiBh
ZGQgaXQgb24geW91ciBiZWhhbGYgaWYNCj4geW91IGFyZSBPSyB3aXRoIGl0Lg0KPiANCj4g
T3RoZXJ3aXNlIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPi4uLg0KDQorKysNCg0KPiANCj4gRGFuaWVsDQo=

--------------0YXxgMpPAXe01roqz2XcjgDe--

--------------xLovuEhbzRDxhFCLhq2CGXLg
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUgQkQFAwAAAAAACgkQXNcgLu+I93Lq
jRAAsxkffZmxx/Pp/K30XSffKpqGOn5VbVCa63IAhDf+CSP3JF1NGiJvqxAdN0QwxcstGJbOUklq
A0zfvsK+wkJbEe3K7STqfg/zEmtkhvVBa8F7hExK/H5ln/cbI6qOBKTaBE708A2pAfu+MAGSNxFw
HKISyUwtzSIDlypQCK9Eek4G289cKS3PHASmcoFiz73+qXGHTLwnb34H07iXL7uYpp3+p3IcRXML
YoxZJCCxPX4INnPEMENiWdtcqzLHTa3OERePEZ5sJ3jJhKL3QOf7e3cB4+Oo4pccKPuGdNVIacUr
3FKibk0DDPV+mcpOJ0pf+Z2kwGhCAiXG7q2rTvczhyoNiOv/hbW69OsGiSXd+179JS1TS+pc/+RB
jBr7htuOWLKl9698mZR44X5oxs3pW4xMqO3IzXTchOir/1x7/A6YYrEK5hHFYj4bR5i3S1YNL3uD
Rr9pW5IjeicEy+kiWYdnJmxflSigiucf9pWhbGKIwBOyJ8KHxfgnDEAtDN6p0l1YIO/gmaXcZK0f
05+Wzvpn66nl0rtquKZmXV2lgUGv/dfhzLG2lWJaNLOab9JLPHZ3yg2CaN+Q1G2bSYjFGapMQb71
aNUzAh5fSEql+Xz0T+qdUr04d1kJfo4hzD52++NKLeyiMPEK4ZqFJLKuW3ymnX24ajaq/vcZlgd+
O4A=
=VfTW
-----END PGP SIGNATURE-----

--------------xLovuEhbzRDxhFCLhq2CGXLg--


--===============8334104508624270229==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8334104508624270229==--

