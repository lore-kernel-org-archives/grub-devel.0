Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92D3CC48297
	for <grub-devel@archiver.kernel.org>; Fri,  9 Feb 2024 17:59:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rYV9i-0006ZZ-62; Fri, 09 Feb 2024 12:59:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1rYV9g-0006ZK-Pu
 for grub-devel@gnu.org; Fri, 09 Feb 2024 12:59:16 -0500
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1rYV9e-00069S-L3
 for grub-devel@gnu.org; Fri, 09 Feb 2024 12:59:16 -0500
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CBDFD10BCF1C; Fri,  9 Feb 2024 20:58:58 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1707501540;
 h=from:subject:date:message-id:to:mime-version:content-type:
 content-language:in-reply-to:references:autocrypt;
 bh=Azcet0yganRytV+Q/ZRNzk91dVME6g4urnHjTSBppUc=;
 b=Z83PwCPyX+i8139I2hAI0zmMuMyePVPZU3zK2jQ8Za6pdAss7NlSg9BsqP92tFJAFFNXUh
 QYJYEvIaOILE3cFLrXCsfeAQGnwm+VEJApSuXwCOONjCOB7GOY/CC+FBowliqAY2qqkHXh
 OPP5Ew4uM5R5Qm6fytv9wDFOyinW7khZ7U+cDAzCSRsTaerrJJKn3xe+QZo3S1A2F+3ZHR
 W4bSwSS/qfmX5O3sC6gJLANAk6Nm4fDVxxjc81JtT9wq4ejP/ld42FMdb2PnFxJzwa2mK6
 I7BJx0h7EC7MYWXfVZAG3y+Op6pozjwwg8+KBEvh0sWR2TfGHGs5Colq1Ax36g==
Message-ID: <f91c8374-0ea9-4f50-9258-2d820c1c66c0@valdikss.org.ru>
Date: Fri, 9 Feb 2024 20:58:56 +0300
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
Content-Language: ru, en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20231010182906.18846-1-iam@valdikss.org.ru>
 <20231010182906.18846-3-iam@valdikss.org.ru>
 <CAEaD8JMf2AnUoNaU16r4MLoTYShkttnRFzJKyqj55EB48fHF-w@mail.gmail.com>
Autocrypt: addr=iam@valdikss.org.ru; keydata=
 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
 OEcVmRU/pw5/zoQyQg==
In-Reply-To: <CAEaD8JMf2AnUoNaU16r4MLoTYShkttnRFzJKyqj55EB48fHF-w@mail.gmail.com>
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
Cc: ValdikSS <iam@valdikss.org.ru>
Content-Type: multipart/mixed; boundary="===============4299247347058935996=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============4299247347058935996==
Content-Language: ru, en-US
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------4SqQkd0Gd0xoyraj40zir0F6"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------4SqQkd0Gd0xoyraj40zir0F6
Content-Type: multipart/mixed; boundary="------------ESGGuGtFyju9qTRkdSMzlZ0R";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Message-ID: <f91c8374-0ea9-4f50-9258-2d820c1c66c0@valdikss.org.ru>
Subject: Re: [PATCH v3 2/2] disk: increase sector size up to 127 for LBA reads
References: <20231010182906.18846-1-iam@valdikss.org.ru>
 <20231010182906.18846-3-iam@valdikss.org.ru>
 <CAEaD8JMf2AnUoNaU16r4MLoTYShkttnRFzJKyqj55EB48fHF-w@mail.gmail.com>
In-Reply-To: <CAEaD8JMf2AnUoNaU16r4MLoTYShkttnRFzJKyqj55EB48fHF-w@mail.gmail.com>

--------------ESGGuGtFyju9qTRkdSMzlZ0R
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDkuMDIuMjAyNCAwNTowMSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3Jv
dGU6DQo+IEkgaGF2ZSBmZXcgY29uY2VybnM6DQo+IDEuIFRoZSBuYW1lIG9mIHlvdXIgcGF0
Y2ggaXMgbWlzbGVhZGluZy4gWW91IGRvbid0IGluY3JlYXNlIHNlY3RvciBzaXplDQoNCisN
CkRvIHlvdSB3YW50IG1lIHRvIHJlc2VuZCB0aGUgcGF0Y2ggb3IgeW91J2xsIHJlbmFtZSBp
dCB5b3Vyc2VsZj8NCg0KPiAyLiBUaGlzIGluY3JlYXNlcyBtZW1vcnkgcHJlc3N1cmUgb24g
c3lzdGVtcyB0aGF0IGFyZSBhbHJlYWR5IGxvdyBvbiANCj4gdXNhYmxlIG1lbW9yeS4gU3Bh
cmM2NCBjb21lcyB0byBtaW5kLiBEdWUgdG8gdGhlIHdheSBob3cgb2ZmIGhhbmRsZXMgDQo+
IG1lbW9yeSBtYXAgdGhlcmUsIGV2ZW4gaWYgeW91IGhhdmUgYSB0ZXJhYnl0ZSBvZiBSQU0s
IG9ubHkgZmV3IE1pQiBhcmUgDQo+IHVzYWJsZSBhdCBib290LiBXZSBtYXkgbmVlZCB0byBk
byBpdCBkeW5hbWljYWxseSwgb3RoZXJ3aXNlIHdlIGVpdGhlciANCj4gbGVhdmUgYSBsb3Qg
b2YgZ2FpbiBvbiBzeXN0ZW1zIHRoYXQgY2FuIHJlYWQgbWVnYWJ5dGVzIGF0IG9uY2Ugb3Ig
d2UgDQo+IGZhaWwgb24gbG93IG1lbW9yeSBzeXN0ZW1zDQoNCkkgZG9uJ3Qga25vdyBhbnl0
aGluZyBhYm91dCBib290IHByb2Nlc3Mgb2YgU1BBUkM2NCAoSSBkb24ndCBrbm93IGFib3V0
IA0KeDg2IG11Y2ggdG8gYmVnaW4gd2l0aCkuDQoNCj4gMy4gRmlybXdhcmUgYnVncy4gTm90
IGV2ZW4ganVzdCBCSU9TLiBUaGlzIGNoYW5nZXMgYWxsIHRoZSBzeXN0ZW1zLiBXZSANCj4g
bmVlZCB0byByZXZpZXcgYWxsIHRoZSBkcml2ZXJzDQoNCklmIHRoZSBwYXRjaCBtYXkgYnJl
YWsgc29tZSBzeXN0ZW1zLCBiZXR0ZXIgbm90IHRvIG1lcmdlIGl0LiBJdCBkb2Vzbid0IA0K
YnJpbmcgdGhhdCBtYWpvciBzcGVlZCBnYWluLCBhbmQgbWVhc3VyYWJseSBzcGVlZHMgdGhl
IGJvb3RpbmcgcHJvY2VzcyANCm9ubHkgb24gbGVnYWN5IG1hY2hpbmVzIHdpdGggbm90IHZl
cnkgb3B0aW1pemVkIEJJT1MgY2FsbHMuDQoNCkl0J3Mgbm90IHdvcnRoIGl0Lg0KDQo+IDQu
IFlvdSBtZW50aW9uZWQgdGhhdCBvdGhlciBpbXBsZW1lbnRhdGlvbnMgdGhhdCBpbmNyZWFz
ZSB0aGUgc2l6ZSBvZiANCj4gc2luZ2xlIHJlYWQgaGF2ZSBhIGZhbGxiYWNrLiBEbyB3ZSBo
YXZlIG9uZT8NCg0KWWVzLCBDSFIgcmVhZGluZyBpcyB1c2VkIGlmIE1CUiBoYXMgZmFpbGVk
Lg0KDQpQLlMuIHBsZWFzZSBpbmNsdWRlIG15IGVtYWlsIHdoZW4geW91IHNlbmQgbWUgdGhl
IG1lc3NhZ2VzLCBJIHNhdyB0aGlzIA0KbWFpbGxpc3Qtb25seSBwb3N0IG9ubHkgYnkgcHVy
ZSBjb2luY2lkZW5jZS4NCg0KPiANCj4gTGUgbWFyLiAxMCBvY3QuIDIwMjMsIDIxOjMwLCBW
YWxkaWtTUyB2aWEgR3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3JnIA0KPiA8bWFpbHRv
OmdydWItZGV2ZWxAZ251Lm9yZz4+IGEgw6ljcml0wqA6DQo+IA0KPiAgICAgSW5jcmVhc2Ug
dGhlIHZhbHVlIGZyb20gNjMgdG8gc3BlZWQgdXAgcmVhZGluZyBwcm9jZXNzLg0KPiANCj4g
ICAgIFRoaXMgY29tbWl0IGluY3JlYXNlcyB0d28gbGltaXRzOiB0aGUgbG93LWxldmVsIGlu
dCAxM2ggcmVhZGluZyBjb2RlDQo+ICAgICBhbmQgYSBoaWdoLWxldmVsIHJlYWRpbmcgY29k
ZSB3aXRoIGRpc2sgY2FjaGUuDQo+ICAgICBUaGUgZGlzayBjYWNoZSBpbXBvc2VzIGFuIG92
ZXJhbGwgbGltaXRhdGlvbiBvZiBhIGhpZ2hlci1sYXllciByZWFkaW5nDQo+ICAgICBjb2Rl
LiBUaGUgb3JpZ2luYWwgY29tbWVudCByZWdhcmRpbmcgMTZLIGlzIGluY29ycmVjdCwgaXQg
d2FzDQo+ICAgICA1MTI8PDYgPSAzMjc2OCwgYW5kIG5vdyBpdCBpcyA1MTI8PDcgPSA2NTUz
Ni4NCj4gDQo+ICAgICBBY2NvcmRpbmcgdG8gW1dpa2lwZWRpYV1bMV0gYW5kIFtPU0Rldl1b
Ml0sIHRoZSB1cHBlciBzYWZlIHZhbHVlIGZvciBMQkENCj4gICAgIHJlYWQgdXNpbmcgSUJN
L01TIElOVDEzIEV4dGVuc2lvbnMgaXMgMTI3IHNlY3RvcnMgZHVlIHRvIHRoZQ0KPiAgICAg
bGltaXRhdGlvbnMgb2Ygc29tZSBCSU9TZXMuDQo+ICAgICBHUlVCIFthbHJlYWR5IGVuZm9y
Y2VkXVszXSB0aGUgbGltaXQsIGJ1dCBpdCB3YXMgbm8tb3AgZHVlIHRvIG90aGVyDQo+ICAg
ICBjb25zdHJhaW50cy4gVGhpcyB2YWx1ZSBpcyBhbHNvIHVzZWQgaW4gW3N5c2xpbnV4XVs0
XS4NCj4gDQo+ICAgICBBcyB3ZSdyZSBub3cgcmVhZGluZyB1cCB0byAxMjcgc2VjdG9ycyBv
ZiA1MTIgYnl0ZXMsIHdlIG5lZWQgdG8gYmUgYWJsZQ0KPiAgICAgdG8gc3RvcmUgaW4gdGhl
IGNhY2hlIHVwIHRvIDY1MDI0IGJ5dGVzLiBXaXRob3V0IHRoaXMgY2hhbmdlLCBHUlVCDQo+
ICAgICB3b3VsZG4ndCB0cnkgdG8gcmVhZCBtb3JlIHRoYW4gNjQgc2VjdG9ycyBhdCBvbmNl
DQo+ICAgICAoZXZlbiBpZiB0aGUgbG93ZXIgcmVhZGluZyBsYXllciBhbGxvd3MgaXQpLg0K
PiANCj4gICAgIFsxXToNCj4gICAgIGh0dHBzOi8vZW4ud2lraXBlZGlhLm9yZy93aWtpL0lO
VF8xM0gjSU5UXzEzaF9BSD00Mmg6X0V4dGVuZGVkX1JlYWRfU2VjdG9yc19Gcm9tX0RyaXZl
IDxodHRwczovL2VuLndpa2lwZWRpYS5vcmcvd2lraS9JTlRfMTNII0lOVF8xM2hfQUg9NDJo
Ol9FeHRlbmRlZF9SZWFkX1NlY3RvcnNfRnJvbV9Ecml2ZT4NCj4gICAgIFsyXToNCj4gICAg
IGh0dHBzOi8vd2lraS5vc2Rldi5vcmcvRGlza19hY2Nlc3NfdXNpbmdfdGhlX0JJT1NfKElO
VF8xM2gpI0xCQV9pbl9FeHRlbmRlZF9Nb2RlIDxodHRwczovL3dpa2kub3NkZXYub3JnL0Rp
c2tfYWNjZXNzX3VzaW5nX3RoZV9CSU9TXyhJTlRfMTNoKSNMQkFfaW5fRXh0ZW5kZWRfTW9k
ZT4NCj4gICAgIFszXToNCj4gICAgIGh0dHBzOi8vZ2l0LnNhdmFubmFoLmdudS5vcmcvY2dp
dC9ncnViLmdpdC90cmVlL2dydWItY29yZS9kaXNrL2kzODYvcGMvYmlvc2Rpc2suYz9oPWdy
dWItMi4xMi1yYzEjbjQzMCA8aHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9jZ2l0L2dy
dWIuZ2l0L3RyZWUvZ3J1Yi1jb3JlL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jP2g9Z3J1Yi0y
LjEyLXJjMSNuNDMwPg0KPiAgICAgWzRdOg0KPiAgICAgaHR0cHM6Ly9yZXBvLm9yLmN6L3N5
c2xpbnV4LmdpdC9ibG9iL3JlZnMvdGFncy9zeXNsaW51eC02LjAzOi9jb3JlL2ZzL2Rpc2tp
b19iaW9zLmMjbDM0OSA8aHR0cHM6Ly9yZXBvLm9yLmN6L3N5c2xpbnV4LmdpdC9ibG9iL3Jl
ZnMvdGFncy9zeXNsaW51eC02LjAzOi9jb3JlL2ZzL2Rpc2tpb19iaW9zLmMjbDM0OT4NCj4g
DQo+ICAgICBTaWduZWQtb2ZmLWJ5OiBWYWxkaWtTUyA8aWFtQHZhbGRpa3NzLm9yZy5ydQ0K
PiAgICAgPG1haWx0bzppYW1AdmFsZGlrc3Mub3JnLnJ1Pj4NCj4gICAgIC0tLQ0KPiAgICAg
IMKgaW5jbHVkZS9ncnViL2Rpc2suaCB8IDYgKysrLS0tDQo+ICAgICAgwqAxIGZpbGUgY2hh
bmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KPiANCj4gICAgIGRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvZGlzay5oIGIvaW5jbHVkZS9ncnViL2Rpc2suaA0KPiAg
ICAgaW5kZXggYmUwMzJhNzJjLi42MDhkZWIwMzQgMTAwNjQ0DQo+ICAgICAtLS0gYS9pbmNs
dWRlL2dydWIvZGlzay5oDQo+ICAgICArKysgYi9pbmNsdWRlL2dydWIvZGlzay5oDQo+ICAg
ICBAQCAtMTg0LDE0ICsxODQsMTQgQEAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9kaXNrX21lbWJl
cmxpc3QNCj4gICAgICpncnViX2Rpc2tfbWVtYmVybGlzdF90Ow0KPiAgICAgIMKgI2RlZmlu
ZSBHUlVCX01EUkFJRF9NQVhfRElTS1PCoCA0MDk2DQo+IA0KPiAgICAgIMKgLyogVGhlIHNp
emUgb2YgYSBkaXNrIGNhY2hlIGluIDUxMkIgdW5pdHMuIE11c3QgYmUgYXQgbGVhc3QgYXMg
YmlnDQo+ICAgICBhcyB0aGUNCj4gICAgIC3CoCDCoGxhcmdlc3Qgc3VwcG9ydGVkIHNlY3Rv
ciBzaXplLCBjdXJyZW50bHkgMTZLLsKgICovDQo+ICAgICAtI2RlZmluZSBHUlVCX0RJU0tf
Q0FDSEVfQklUU8KgIMKgNg0KPiAgICAgK8KgIMKgbGFyZ2VzdCBzdXBwb3J0ZWQgc2VjdG9y
IHNpemUsIGN1cnJlbnRseSA2NEsuwqAgKi8NCj4gICAgICsjZGVmaW5lIEdSVUJfRElTS19D
QUNIRV9CSVRTwqAgwqA3DQo+ICAgICAgwqAjZGVmaW5lIEdSVUJfRElTS19DQUNIRV9TSVpF
wqAgwqAoMSA8PCBHUlVCX0RJU0tfQ0FDSEVfQklUUykNCj4gDQo+ICAgICAgwqAjZGVmaW5l
IEdSVUJfRElTS19NQVhfTUFYX0FHR0xPTUVSQVRFICgoMSA8PCAoMzAgLQ0KPiAgICAgR1JV
Ql9ESVNLX0NBQ0hFX0JJVFMgLSBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpKSAtIDEpDQo+IA0K
PiAgICAgIMKgLyogTWF4aW11bSBudW1iZXIgb2Ygc2VjdG9ycyB0byByZWFkIGluIExCQSBt
b2RlIGF0IG9uY2UgKi8NCj4gICAgIC0jZGVmaW5lIEdSVUJfRElTS19NQVhfTEJBX1NFQ1RP
UlMgNjMNCj4gICAgICsjZGVmaW5lIEdSVUJfRElTS19NQVhfTEJBX1NFQ1RPUlMgMTI3DQo+
IA0KPiAgICAgIMKgLyogUmV0dXJuIHZhbHVlIG9mIGdydWJfZGlza19uYXRpdmVfc2VjdG9y
cygpIGluIGNhc2UgZGlzayBzaXplIGlzDQo+ICAgICB1bmtub3duLiAqLw0KPiAgICAgIMKg
I2RlZmluZSBHUlVCX0RJU0tfU0laRV9VTktOT1dOwqAgMHhmZmZmZmZmZmZmZmZmZmZmVUxM
DQo+ICAgICAtLSANCj4gICAgIDIuNDEuMA0KPiANCj4gDQo+ICAgICBfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0KPiAgICAgR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QNCj4gICAgIEdydWItZGV2ZWxAZ251Lm9yZyA8bWFpbHRvOkdydWItZGV2
ZWxAZ251Lm9yZz4NCj4gICAgIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwNCj4gICAgIDxodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsPg0KPiANCj4gDQo+IF9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fDQo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0DQo+
IEdydWItZGV2ZWxAZ251Lm9yZw0KPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsDQo=

--------------ESGGuGtFyju9qTRkdSMzlZ0R--

--------------4SqQkd0Gd0xoyraj40zir0F6
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmXGZ+AFAwAAAAAACgkQXNcgLu+I93IM
yRAA0OxM2NDHGSbsj0R/Pwm4TVUSVS0OqrrWmr/3joY8fZWfCgUcveE1eq3a97ecCP7Pm3SlTFJC
02mSis8Z+dRle7xpojMtiRKsW+y/YLJu5NbqsDZsXPzYsXarKGGtQe8HJxMR/6DHdukDhiyU+t5Z
AhOVR/L1C2Uh/US0YnU0OA6yUjp35QyhxW1XBDc2KQ//IxRzcp5ormofsf+2lOeYZ9yBL0owdbMy
x2NO952N+QSbtG3wxH4VKw3KyH4780Nw1w1nRpWws71nPIN1z5iZy7QmXhycLe3lSVjkMpBb+SyJ
/57xEDJKDDQ/hboZWS9QjAgakaLI6iR82k0YlkfRJF3kLE8Fcwll08vNlNinUXcJoIl4ICmTbqFI
xPTPsfYw52I325aRUgmYPOJdTAg715iV2AekNkP6W5pT00RU1EE4MRCasgse/LmtFHNyF5FHC63e
uZQ+kQjjHYYecbExK6hC0BJemVugYkWggRGmtDaYuUH5XYlUDlfR2TnApmL5MB0nzYkMII2nEDSl
l4+NH5xiiSDxExUhCcdrLozFzrh8AnOI2NVr9IDBdNXY68Nt+SV3iACs3PrTf1ErVdq2oyQgSxL5
dDnmBkqDu2gpiIYvf0PV3kz422CmIwNcH1aGFyG+Cg9cK6dlcd38hkZvcyrHq+n4xxJDZbm7w6eQ
M8Y=
=iCRb
-----END PGP SIGNATURE-----

--------------4SqQkd0Gd0xoyraj40zir0F6--


--===============4299247347058935996==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4299247347058935996==--

