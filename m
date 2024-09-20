Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB068CF9C59
	for <grub-devel@archiver.kernel.org>; Fri, 20 Sep 2024 16:12:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srgFM-0007MC-KS; Fri, 20 Sep 2024 12:12:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srgFE-0006mV-6y
 for grub-devel@gnu.org; Fri, 20 Sep 2024 12:12:33 -0400
Received: from 14.mo581.mail-out.ovh.net ([178.33.251.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srgFB-0004EA-7U
 for grub-devel@gnu.org; Fri, 20 Sep 2024 12:12:31 -0400
Received: from director10.ghost.mail-out.ovh.net (unknown [10.109.176.170])
 by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4X9HTj18pdz1MN6
 for <grub-devel@gnu.org>; Fri, 20 Sep 2024 16:12:25 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-2xqvw (unknown [10.110.164.1])
 by director10.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 9D1731FD62;
 Fri, 20 Sep 2024 16:12:24 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.110])
 by ghost-submission-55b549bf7b-2xqvw with ESMTPSA
 id pre/HOie7WYFBgAA/YeLlQ
 (envelope-from <sergii.dmytruk@3mdeb.com>); Fri, 20 Sep 2024 16:12:24 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-110S0043e20e6d9-9394-4f9e-9c32-72b35ce5c6ff,
 99C041162C0C259C77A0020EFE842F0BAA4C6341) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
Date: Fri, 20 Sep 2024 19:12:14 +0300
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 trenchboot-devel@googlegroups.com
Subject: Re: [PATCH v2 6/8] i386/memory: Define GRUB_PAGE_MASK constant and
 GRUB_PAGE_{UP, DOWN} macros
Message-ID: <Zu2e3k1RbelHIHul@MjU3Nj>
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
 <d85173f56b115b19beaef0fe073d3b0da1c87a61.1726782837.git.sergii.dmytruk@3mdeb.com>
 <CACHz=ZgT7W4VdpgQ0teq5KtLcHymAbP7RMZZnY3DuOV7wR_wrw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CACHz=ZgT7W4VdpgQ0teq5KtLcHymAbP7RMZZnY3DuOV7wR_wrw@mail.gmail.com>
X-Ovh-Tracer-Id: 11450683528188638364
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudelfedgleelucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmnecujfgurhepfffhvfevuffkfhggtggugfgjsehtkeertddttdejnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhepveevveeggfdvkeevhfffveegjefggffhheeivdfftdfgveduteekhffgkeefffdvnecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddvhedtpdefjedrheelrddugedvrdduuddtnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheekuddpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=832ga27x5MTjdm43xGPyeLjrtY7s/5izC7HlU0NHheA=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1726848745; v=1;
 b=T7TpmgzDis69w3JpLbB3xdb4euGQaKx+DtkjPBZ2f/e4wefma+qLhrfWYgnfODV0HBkee93x
 z8FChAlYKPP7cvAKmJGN8icyjaOaH8dAFg8+afb4DbZQ5nFoJaZawOAjpJIkuZgkbJpHs06Slqq
 pZ/nGR2r81V2Pc0/zWtWVFz+1pWDg28gozLzIF37eCE6Q7pos7nG+inh0e6EbUyLUnEJ0i/9YHB
 Fi/2TkM1Bi3elqoKUD6wDM0UBjCsAWesdmHISLFKo/KTfmtI6Lyo3CUaZTskDi/2BJ/vwu/90rP
 dMbukSWo1cO+Mrzw2FIj1dw3PtZ1R6v1jHi8tOzf8TpFA==
Received-SPF: pass client-ip=178.33.251.19;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=14.mo581.mail-out.ovh.net
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL=1.31, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBTZXAgMjAsIDIwMjQgYXQgMDI6NDA6MjJQTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IE9uIFRodSwgU2VwIDE5LCAyMDI0IGF0IDExOjAz4oCv
UE0gU2VyZ2lpIERteXRydWsKPiA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29tPiB3cm90ZToKPiA+
Cj4gPiBGcm9tOiBLcnlzdGlhbiBIZWJlbCA8a3J5c3RpYW4uaGViZWxAM21kZWIuY29tPgo+ID4K
PiA+IFN1YnNlcXVlbnQgcGF0Y2hlcyB3aWxsIHVzZSB0aG9zZSBtYWNyb3MgYW5kIGNvbnN0YW50
Lgo+ID4KPgo+IE1pbm9yLCBidXQgIkRlZmluZSBHUlVCX1BBR0VfTUFTSyBjb25zdGFudCBhbmQg
R1JVQl9QQUdFX3tVUCwgRE9XTn0KPiBtYWNyb3MiIHN1YmplY3Qgc291bmRzIGEgYml0IGNvbmZ1
c2luZyB0byBtZS4gSSBtZWFuLCBhdCB0aGUgZW5kIHRoZXkKPiBhcmUgYWxsIGRlZmluZWQgYXMg
bWFjcm9zIHNvIHdoeSBtaXhpbmcgY29uc3RhbnQgYW5kIG1hY3Jvcz8KClRoZSBsYXR0ZXIgdHdv
IGFyZSBmdW5jdGlvbi1saWtlIG1hY3JvcyB3aGlsZSB0aGUgZmlyc3Qgb25lIGlzbid0IGFuZAph
bHdheXMgZXhwYW5kcyB0byB0aGUgc2FtZSB2YWx1ZS4gIFRoYXQncyBob3cgSSBpbnRlcnByZXRl
ZCB0aGUgdGl0bGUuCgo+ID4gU2lnbmVkLW9mZi1ieTogS3J5c3RpYW4gSGViZWwgPGtyeXN0aWFu
LmhlYmVsQDNtZGViLmNvbT4KPiA+IFNpZ25lZC1vZmYtYnk6IFNlcmdpaSBEbXl0cnVrIDxzZXJn
aWkuZG15dHJ1a0AzbWRlYi5jb20+Cj4gPiAtLS0KPiA+ICBpbmNsdWRlL2dydWIvaTM4Ni9tZW1v
cnkuaCB8IDUgKysrKysKPiA+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCj4gPgo+
ID4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oIGIvaW5jbHVkZS9ncnVi
L2kzODYvbWVtb3J5LmgKPiA+IGluZGV4IGM2NDUyOTYzMC4uNTZmNjQ4NTViIDEwMDY0NAo+ID4g
LS0tIGEvaW5jbHVkZS9ncnViL2kzODYvbWVtb3J5LmgKPiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9p
Mzg2L21lbW9yeS5oCj4gPiBAQCAtMjIsNiArMjIsNyBAQAo+ID4KPiA+ICAjZGVmaW5lIEdSVUJf
UEFHRV9TSElGVCAgICAgICAgICAgICAgICAxMgo+ID4gICNkZWZpbmUgR1JVQl9QQUdFX1NJWkUg
ICAgICAgICAoMVVMIDw8IEdSVUJfUEFHRV9TSElGVCkKPiA+ICsjZGVmaW5lIEdSVUJfUEFHRV9N
QVNLICAgICAgICAgKH4oR1JVQl9QQUdFX1NJWkUgLSAxKSkKPiA+Cj4KPiBXaHkgbm90IHVzZSBz
aWduZWQgbnVtYmVycyBzbyBpdCBjb3VsZCBleHRlbmQgYXMgbmVlZGVkPwoKSSBkb24ndCB0aGlu
ayBzaWduZWQgbnVtYmVycyB3ZXJlIGF2b2lkZWQgb24gcHVycG9zZSwgbWFza3MganVzdCB0ZW5k
IHRvCmJlIHVuc2lnbmVkIChlLmcuLCB0byBhdm9pZCBVQiBvbiBzaGlmdHMpLiAgQ2FuIGRvCgog
ICAgI2RlZmluZSBHUlVCX1BBR0VfTUFTSyAgICAgICAgICh+KCgxTCA8PCBHUlVCX1BBR0VfU0hJ
RlQpIC0gMSkpCgppbnN0ZWFkLgoKPiA+ICAvKiBUaGUgZmxhZyBmb3IgcHJvdGVjdGVkIG1vZGUu
ICAqLwo+ID4gICNkZWZpbmUgR1JVQl9NRU1PUllfQ1BVX0NSMF9QRV9PTiAgICAgICAgICAgICAg
MHgxCj4gPiBAQCAtNDMsOCArNDQsMTIgQEAKPiA+Cj4gPiAgI2RlZmluZSBHUlVCX01NQVBfTUFM
TE9DX0xPVyAxCj4gPgo+ID4gKyNpbmNsdWRlIDxncnViL21pc2MuaD4KPiA+ICAjaW5jbHVkZSA8
Z3J1Yi90eXBlcy5oPgo+ID4KPiA+ICsjZGVmaW5lIEdSVUJfUEFHRV9VUChwKSAgICAgICAgICAg
ICAgICBBTElHTl9VUCAocCwgR1JVQl9QQUdFX1NJWkUpCj4gPiArI2RlZmluZSBHUlVCX1BBR0Vf
RE9XTihwKSAgICAgIEFMSUdOX0RPV04gKHAsIEdSVUJfUEFHRV9TSVpFKQo+ID4gKwo+ID4gIHN0
cnVjdCBncnViX2U4MjBfbW1hcF9lbnRyeQo+ID4gIHsKPiA+ICAgIGdydWJfdWludDY0X3QgYWRk
cjsKPgo+IEZyZWRpYW5vCgpTZXJnaWkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
