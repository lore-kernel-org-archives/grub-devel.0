Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89D33C46CD2
	for <grub-devel@archiver.kernel.org>; Tue, 30 Jan 2024 19:38:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rUtvU-0008Ht-71; Tue, 30 Jan 2024 14:37:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1rUtvO-0008HJ-MW
 for grub-devel@gnu.org; Tue, 30 Jan 2024 14:37:39 -0500
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1rUtvL-0007RW-CE
 for grub-devel@gnu.org; Tue, 30 Jan 2024 14:37:37 -0500
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8F65110760DD; Tue, 30 Jan 2024 22:37:31 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1706643452;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references:autocrypt;
 bh=1d4rGUj6+u5VMl2vL/+fYup5EclQSg68p/vt4R6Ihqg=;
 b=jTmVXr1qGneUY6N9eF71RhO5CdHTh5zVaX7TSEAs1OGnMEAn0TB1sSUbv6NIVrbzT69Cg/
 rHNXrFhycA6zha76Y9O81FPTOiREXIpzPJnRSZja4a58t27zv0w8eBx3+Faa8RnIdA8Lka
 8FBOIGW9OU+K0CYhG2t9TwcF0LOG08BvswRdMIXJnVHtIx83MfvcG8UwBQAmdjxaNBe/lX
 /9i0JUbJls1b0p2CDDKZ74DRtoXIyTXDNApt9Qbphp70zl1biawU7x6R4qVzvn+dbmio7s
 ps9MtwtU/0O8UvwWQu6AjTI5hT1ZkhPAIaTfqV+6DWKTJcKsUG5khmjHEYwWPA==
Message-ID: <d45f1251-ba6d-4fd7-8386-f62214e7042e@valdikss.org.ru>
Date: Tue, 30 Jan 2024 22:37:30 +0300
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
Content-Language: en-MW
To: Daniel Kiper <dkiper@net-space.pl>
References: <20231010182906.18846-1-iam@valdikss.org.ru>
 <20231010182906.18846-3-iam@valdikss.org.ru>
 <20240129181654.qxp3wpdkcpdpqkvn@tomti.i.net-space.pl>
 <a1cad5f4-556e-4fb1-865a-3f3353e87c34@valdikss.org.ru>
Autocrypt: addr=iam@valdikss.org.ru; keydata=
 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
 OEcVmRU/pw5/zoQyQg==
In-Reply-To: <a1cad5f4-556e-4fb1-865a-3f3353e87c34@valdikss.org.ru>
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============2727243740972525632=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============2727243740972525632==
Content-Language: en-MW
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------12PWqkQ0coVv2tzlETPc9PjU"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------12PWqkQ0coVv2tzlETPc9PjU
Content-Type: multipart/mixed; boundary="------------v8UGoKOX36iMnnbWMzu8BliZ";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Message-ID: <d45f1251-ba6d-4fd7-8386-f62214e7042e@valdikss.org.ru>
Subject: Re: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
References: <20231010182906.18846-1-iam@valdikss.org.ru>
 <20231010182906.18846-3-iam@valdikss.org.ru>
 <20240129181654.qxp3wpdkcpdpqkvn@tomti.i.net-space.pl>
 <a1cad5f4-556e-4fb1-865a-3f3353e87c34@valdikss.org.ru>
In-Reply-To: <a1cad5f4-556e-4fb1-865a-3f3353e87c34@valdikss.org.ru>

--------------v8UGoKOX36iMnnbWMzu8BliZ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

RGFuaWVsLCBqdXN0IEZZSSwgSSBjYW4ndCBzZW5kIGVtYWlscyB0byB5b3VyIGVtYWlsIHNl
cnZlci4gSXQgd2FzIHRoZSANCmlzc3VlIGJhY2sgdGhlbiBhbmQgaXQgaXMgc3RpbGwgbm93
LiBUaGVyZSdzIG5vIHdlYiBzaXRlIG9uIHRoaXMgZG9tYWluIA0KYW5kIG5vIGNvbnRhY3Qg
aW5mb3JtYXRpb24gaW4gd2hvaXMuDQoNCjxka2lwZXJAbmV0LXNwYWNlLnBsPjogaG9zdCBk
aWJlZC5uZXQtc3BhY2UucGxbODQuMTAuMjIuODZdIHNhaWQ6IDU1MyA1LjcuMQ0KICAgICBI
ZWxsbyBbMTg1LjE3Ny4xNTAuMTNdLCBmb3IgeW91ciBNQUlMIEZST00gYWRkcmVzcyANCjxp
YW1AdmFsZGlrc3Mub3JnLnJ1Pg0KICAgICBwb2xpY3kgYW5hbHlzaXMgcmVwb3J0ZWQ6IFlv
dXIgYWRkcmVzcyBpcyBub3QgbGlrZWQgc291cmNlIGZvciANCkUtbWFpbCAhISENCiAgICAg
KGluIHJlcGx5IHRvIE1BSUwgRlJPTSBjb21tYW5kKQ0KDQoNCk9uIDMwLjAxLjIwMjQgMjI6
MzQsIFZhbGRpa1NTIHdyb3RlOg0KPiBJbmNyZWFzZSB0aGUgdmFsdWUgZnJvbSA2MyB0byBz
cGVlZCB1cCByZWFkaW5nIHByb2Nlc3MuDQo+IA0KPiBUaGlzIGNvbW1pdCBpbmNyZWFzZXMg
dHdvIGxpbWl0czogdGhlIGxvdy1sZXZlbCBpbnQgMTNoIHJlYWRpbmcgY29kZQ0KPiBhbmQg
YSBoaWdoLWxldmVsIHJlYWRpbmcgY29kZSB3aXRoIGRpc2sgY2FjaGUuDQo+IFRoZSBkaXNr
IGNhY2hlIGltcG9zZXMgYW4gb3ZlcmFsbCBsaW1pdGF0aW9uIG9mIGEgaGlnaGVyLWxheWVy
IHJlYWRpbmcNCj4gY29kZS4gVGhlIG9yaWdpbmFsIGNvbW1lbnQgcmVnYXJkaW5nIDE2SyBp
cyBpbmNvcnJlY3QsIGl0IHdhcw0KPiA1MTI8PDYgPSAzMjc2OCwgYW5kIG5vdyBpdCBpcyA1
MTI8PDcgPSA2NTUzNi4NCj4gDQo+IEFjY29yZGluZyB0byBbV2lraXBlZGlhXVsxXSBhbmQg
W09TRGV2XVsyXSwgdGhlIHVwcGVyIHNhZmUgdmFsdWUgZm9yIExCQQ0KPiByZWFkIHVzaW5n
IElCTS9NUyBJTlQxMyBFeHRlbnNpb25zIGlzIDEyNyBzZWN0b3JzIGR1ZSB0byB0aGUNCj4g
bGltaXRhdGlvbnMgb2Ygc29tZSBCSU9TZXMuDQo+IEdSVUIgW2FscmVhZHkgZW5mb3JjZWRd
WzNdIHRoZSBsaW1pdCwgYnV0IGl0IHdhcyBuby1vcCBkdWUgdG8gb3RoZXINCj4gY29uc3Ry
YWludHMuIFRoaXMgdmFsdWUgaXMgYWxzbyB1c2VkIGluIFtzeXNsaW51eF1bNF0uDQo+IA0K
PiBBcyB3ZSdyZSBub3cgcmVhZGluZyB1cCB0byAxMjcgc2VjdG9ycyBvZiA1MTIgYnl0ZXMs
IHdlIG5lZWQgdG8gYmUgYWJsZQ0KPiB0byBzdG9yZSBpbiB0aGUgY2FjaGUgdXAgdG8gNjUw
MjQgYnl0ZXMuIFdpdGhvdXQgdGhpcyBjaGFuZ2UsIEdSVUINCj4gd291bGRuJ3QgdHJ5IHRv
IHJlYWQgbW9yZSB0aGFuIDY0IHNlY3RvcnMgYXQgb25jZQ0KPiAoZXZlbiBpZiB0aGUgbG93
ZXIgcmVhZGluZyBsYXllciBhbGxvd3MgaXQpLg0KPiANCj4gWzFdOiANCj4gaHR0cHM6Ly9l
bi53aWtpcGVkaWEub3JnL3dpa2kvSU5UXzEzSCNJTlRfMTNoX0FIPTQyaDpfRXh0ZW5kZWRf
UmVhZF9TZWN0b3JzX0Zyb21fRHJpdmUNCj4gWzJdOiANCj4gaHR0cHM6Ly93aWtpLm9zZGV2
Lm9yZy9EaXNrX2FjY2Vzc191c2luZ190aGVfQklPU18oSU5UXzEzaCkjTEJBX2luX0V4dGVu
ZGVkX01vZGUNCj4gWzNdOiANCj4gaHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9jZ2l0
L2dydWIuZ2l0L3RyZWUvZ3J1Yi1jb3JlL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jP2g9Z3J1
Yi0yLjEyLXJjMSNuNDMwDQo+IFs0XTogDQo+IGh0dHBzOi8vcmVwby5vci5jei9zeXNsaW51
eC5naXQvYmxvYi9yZWZzL3RhZ3Mvc3lzbGludXgtNi4wMzovY29yZS9mcy9kaXNraW9fYmlv
cy5jI2wzNDkNCj4gDQo+IFNpZ25lZC1vZmYtYnk6IFZhbGRpa1NTIDxpYW1AdmFsZGlrc3Mu
b3JnLnJ1Pg0KPiAtLS0NCj4gIMKgaW5jbHVkZS9ncnViL2Rpc2suaCB8IDYgKysrLS0tDQo+
ICDCoDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQo+
IA0KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Rpc2suaCBiL2luY2x1ZGUvZ3J1Yi9k
aXNrLmgNCj4gaW5kZXggZmJmMjNkZjdmLi44YmY2YzEzNDYgMTAwNjQ0DQo+IC0tLSBhL2lu
Y2x1ZGUvZ3J1Yi9kaXNrLmgNCj4gKysrIGIvaW5jbHVkZS9ncnViL2Rpc2suaA0KPiBAQCAt
MTg0LDE0ICsxODQsMTQgQEAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9kaXNrX21lbWJlcmxpc3Qg
DQo+ICpncnViX2Rpc2tfbWVtYmVybGlzdF90Ow0KPiAgwqAjZGVmaW5lIEdSVUJfTURSQUlE
X01BWF9ESVNLU8KgwqDCoCA0MDk2DQo+IA0KPiAgwqAvKiBUaGUgc2l6ZSBvZiBhIGRpc2sg
Y2FjaGUgaW4gNTEyQiB1bml0cy4gTXVzdCBiZSBhdCBsZWFzdCBhcyBiaWcgYXMgdGhlDQo+
IC3CoMKgIGxhcmdlc3Qgc3VwcG9ydGVkIHNlY3RvciBzaXplLCBjdXJyZW50bHkgMTZLLsKg
ICovDQo+IC0jZGVmaW5lIEdSVUJfRElTS19DQUNIRV9CSVRTwqDCoMKgIDYNCj4gK8KgwqAg
bGFyZ2VzdCBzdXBwb3J0ZWQgc2VjdG9yIHNpemUsIGN1cnJlbnRseSA2NEsuwqAgKi8NCj4g
KyNkZWZpbmUgR1JVQl9ESVNLX0NBQ0hFX0JJVFPCoMKgwqAgNw0KPiAgwqAjZGVmaW5lIEdS
VUJfRElTS19DQUNIRV9TSVpFwqDCoMKgICgxIDw8IEdSVUJfRElTS19DQUNIRV9CSVRTKQ0K
PiANCj4gIMKgI2RlZmluZSBHUlVCX0RJU0tfTUFYX01BWF9BR0dMT01FUkFURSAoKDEgPDwg
KDMwIC0gDQo+IEdSVUJfRElTS19DQUNIRV9CSVRTIC0gR1JVQl9ESVNLX1NFQ1RPUl9CSVRT
KSkgLSAxKQ0KPiANCj4gIMKgLyogTWF4aW11bSBudW1iZXIgb2Ygc2VjdG9ycyB0byByZWFk
IGluIExCQSBtb2RlIGF0IG9uY2UuICovDQo+IC0jZGVmaW5lIEdSVUJfRElTS19NQVhfTEJB
X1NFQ1RPUlMgNjMNCj4gKyNkZWZpbmUgR1JVQl9ESVNLX01BWF9MQkFfU0VDVE9SUyAxMjcN
Cj4gDQo+ICDCoC8qIFJldHVybiB2YWx1ZSBvZiBncnViX2Rpc2tfbmF0aXZlX3NlY3RvcnMo
KSBpbiBjYXNlIGRpc2sgc2l6ZSBpcyANCj4gdW5rbm93bi4gKi8NCj4gIMKgI2RlZmluZSBH
UlVCX0RJU0tfU0laRV9VTktOT1dOwqDCoMKgwqAgMHhmZmZmZmZmZmZmZmZmZmZmVUxMDQo=


--------------v8UGoKOX36iMnnbWMzu8BliZ--

--------------12PWqkQ0coVv2tzlETPc9PjU
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmW5T/oFAwAAAAAACgkQXNcgLu+I93Le
vRAAofZaiDiyMCbwjubg53Sf2sK84UxfypBzg+w23m4va401jqxy9CAGxnm4/Hf63S4+C3+QFbkk
0fSzVFU0kpOvZTB6E+zmtKJisjidmQlmKZA3gMm8CDZkh9f4qDMgWLfhnp7j+9N+5HaEtc+PjURI
nptvJA4eHjiS0CvtSgxSaqaK3Xo5SmnLyo2pHgfIDxWUXh5IAuTrsv0WCrW27hlGFGKpa8AIBYao
q0E5deXH+7c50bgTbqmZnbba3HruNdVlSORCX2GcKOIppLyIjbfAfyW/bPi1B73FsMDkwiVFho9C
4okUvpryLdY/o+yp3hfpM+sb6fk4DsDetMHJlN8saGORKXRIOAnyncivj5Hka9HykQDiTJvxaaZv
tw7GPCnnUo7nnGPOGC7JSRqF3qKoYjaYSrMlqWTWpD/M81pUtnT7qBSk6/dm0m2USX2GGMu4CukI
mNLbm9BLGAvZ2pAyMbQ/2gp6CtIrPS9C/no1WdzrCUMUX5LgRc9UVINAJfUF4zVDfN46q3PV47bo
e1OCo8DGKryiD6v3ttRQfrtH5aHHrr0uQWGblpfpsIjdIPr4DKZg2G5idGLnZpltK+6es5TK0oD7
bnjj2JNlebztg9iVaf+sPsyitW41bzO33KnJvF9jKbp3mIASWjObIPZD7p51SNPpN5HGh/FctBtr
qNc=
=fQS0
-----END PGP SIGNATURE-----

--------------12PWqkQ0coVv2tzlETPc9PjU--


--===============2727243740972525632==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2727243740972525632==--

