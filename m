Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AB7A3EEAA56
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 16:31:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgpFE-0007vD-8E; Thu, 14 Sep 2023 12:31:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgpFC-0007up-8I
 for grub-devel@gnu.org; Thu, 14 Sep 2023 12:31:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgpF9-0008H8-GN
 for grub-devel@gnu.org; Thu, 14 Sep 2023 12:31:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35734 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2202289AbjINQaz (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Sep 2023 18:30:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Sep 2023 18:30:54 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, ardb@kernel.org,
 julian.klode@canonical.com
Subject: Re: [PATCH] loader/i386/linux: Prefer entry in long mode when
 booting via EFI
Message-ID: <20230914163054.rb6jfclx3ppedmqn@tomti.i.net-space.pl>
References: <20230803132409.2259897-1-ardb@kernel.org>
 <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
 <CAEaD8JPnHC+HkvqJww+97wEjFmb7_E2_sozDhH9LSPyv_GqfAA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JPnHC+HkvqJww+97wEjFmb7_E2_sozDhH9LSPyv_GqfAA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBdWcgMjEsIDIwMjMgYXQgMDk6NTE6MTNQTSArMDIwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gSSB0aGluayB3ZSBuZWVkIHRvIHN0YXJ0IGhhdmluZyBv
cHRpb25zIHRvIHNwZWNpZnkgd2hpY2ggZW50cnkgdG8gdXNlLiBFLmcKPiBsaW51eCAtLW5vLWVm
aS1zdHViIC92bWxpbnV6Cj4gVGhpcyBpcyBwcm9iYWJseSBuZWVkZWQgdG8gc3VwcG9ydCBvdGhl
ciB1c2VycyBvZiBMaW51eCBwcm90b2NvbAoKSWYgc29tZWJvZHkgbmVlZHMgdGhhdCB0aGluZyB0
aGV5IGNhbiBhZGQgaXQgbGF0ZXIuCgpGb3Igbm93IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPi4uLgoKVGhvdWdoLi4uCgo+IExlIGx1bi4gMjEgYW/D
u3QgMjAyMywgMjA6MTIsIEFyZCBCaWVzaGV1dmVsIDxhcmRiQGtlcm5lbC5vcmc+IGEgw6ljcml0
wqA6Cj4gICAgICBPbiBUaHUsIDMgQXVnIDIwMjMgYXQgMTU6MjQsIEFyZCBCaWVzaGV1dmVsIDxh
cmRiQGtlcm5lbC5vcmc+IHdyb3RlOgo+ICAgICAgPgo+ICAgICAgPiBUaGUgeDg2XzY0IExpbnV4
IGtlcm5lbCBjYW4gYmUgYm9vdGVkIGluIDMyLWJpdCBtb2RlLCBpbiB3aGljaCBjYXNlCj4gICAg
ICB0aGUKPiAgICAgID4gc3RhcnR1cCBjb2RlIGNyZWF0ZXMgYSBzZXQgb2YgcHJlbGltaW5hcnkg
cGFnZSB0YWJsZXMgdGhhdCBtYXAgdGhlCj4gICAgICBmaXJzdAo+ICAgICAgPiAxR2lCIG9mIHBo
eXNpY2FsIG1lbW9yeSAxOjEsIGFuZCBlbmFibGVzIHBhZ2luZy4gVGhpcyBpcyBhCj4gICAgICBw
cmVyZXF1aXNpdGUKPiAgICAgID4gZm9yIDY0LWJpdCBleGVjdXRpb24sIGFuZCBjYW4gdGhlcmVm
b3JlIG9ubHkgYmUgaW1wbGVtZW50ZWQgaW4gMzItCj4gICAgICBiaXQKPiAgICAgID4gY29kZS4K
PiAgICAgID4KPiAgICAgID4gVGhlIHg4Nl82NCBMaW51eCBrZXJuZWwgY2FuIGFsc28gYmUgYm9v
dGVkIGluIDY0LWJpdCBtb2RlIGRpcmVjdGx5Ogo+ICAgICAgdGhpcwo+ICAgICAgPiBpbXBsaWVz
IHRoYXQgcGFnaW5nIGlzIGFscmVhZHkgZW5hYmxlZCwgYW5kIGl0IGlzIHRoZQo+ICAgICAgcmVz
cG9uc2liaWxpdHkgb2YKPiAgICAgID4gdGhlIGJvb3Rsb2FkZXIgdG8gZW5zdXJlIHRoYXQgdGhl
IHRoZSBhY3RpdmUgcGFnZSB0YWJsZXMgY292ZXIgdGhlCj4gICAgICA+IGVudGlyZSBsb2FkZWQg
aW1hZ2UsIGluY2x1ZGluZyBpdHMgQlNTIHNwYWNlLCB0aGUgc2l6ZSBvZiB3aGljaCBpcwo+ICAg
ICAgPiBkZXNjcmliZWQgaW4gdGhlIGltYWdlJ3Mgc2V0dXAgaGVhZGVyLgo+ICAgICAgPgo+ICAg
ICAgPiBHaXZlbiB0aGF0IHRoZSBFRkkgc3BlYyBtYW5kYXRlcyBleGVjdXRpb24gaW4gbG9uZyBt
b2RlIGZvciB4ODZfNjQsCj4gICAgICBhbmQKPiAgICAgID4gc3RpcHVsYXRlcyB0aGF0IGFsbCBz
eXN0ZW0gbWVtb3J5IGlzIG1hcHBlZCAxOjEsIHRoZSBMaW51eC94ODYKPiAgICAgID4gcmVxdWly
ZW1lbnRzIGZvciA2NC1iaXQgZW50cnkgY2FuIGJlIG1ldCB0cml2aWFsbHkgd2hlbiBib290aW5n
IG9uCj4gICAgICA+IHg4Nl82NCB2aWEgRUZJLiBTbyBlbnRlciB2aWEgdGhlIDY0LWJpdCBlbnRy
eXBvaW50IGluIHRoaXMgY2FzZS4KPiAgICAgID4KPiAgICAgID4gVGhpcyBpbnZvbHZlcyBpbnNw
ZWN0aW5nIHRoZSB4bG9hZGZsYWdzIGZpZWxkIGluIHRoZSBzZXR1cCBoZWFkZXIKPiAgICAgIHRv
Cj4gICAgICA+IGNoZWNrIHdoZXRoZXIgdGhlIDY0LWJpdCBlbnRyeXBvaW50IGlzIHN1cHBvcnRl
ZC4gVGhpcyBmaWVsZCB3YXMKPiAgICAgID4gaW50cm9kdWNlZCBpbiBMaW51eCB2ZXJzaW9uIHYz
LjggKGVhcmx5IDIwMTMpCj4gICAgICA+Cj4gICAgICA+IFRoaXMgY2hhbmdlIGVuc3VyZXMgdGhh
dCBhbGwgRUZJIGZpcm13YXJlIHRhYmxlcyBhbmQgb3RoZXIgYXNzZXRzCj4gICAgICBwYXNzZWQK
PiAgICAgID4gYnkgdGhlIGZpcm13YXJlIG9yIGJvb3Rsb2FkZXIgaW4gbWVtb3J5IHJlbWFpbiBt
YXBwZWQgYW5kCj4gICAgICBhY2Nlc3NpYmxlCj4gICAgICA+IHRocm91Z2hvdXQgdGhlIGVhcmx5
IHN0YXJ0dXAgY29kZS4gKE5vdGUgdGhhdCBMaW51eCdzIDMyLWJpdAo+ICAgICAgc3RhcnR1cAo+
ICAgICAgPiBjb2RlIGNyZWF0ZXMgbXVsdGlwbGUgc2hhZG93IG1hcHBpbmdzIG9mIHRoZSBmaXJz
dCAxR2lCIG9mIHBoeXNpY2FsCj4gICAgICA+IG1lbW9yeSB1cCB0byB0aGUgNCBHaUIgbWFyayBz
byBhbnl0aGluZyB0aGF0IHJlc2lkZXMgdGhlcmUgYmVjb21lcwo+ICAgICAgPiBpbmFjY2Vzc2li
bGUgdW50aWwgdGhlIDY0LWJpdCBzdGFydHVwIGNvZGUgcmVwbGFjZXMgdGhlIHByZWxpbWluYXJ5
Cj4gICAgICA+IG1hcHBpbmdzIHdpdGggbW9yZSBhY2N1cmF0ZSBvbmVzKQo+ICAgICAgPgo+ICAg
ICAgPiBBdm9pZGluZyB0aGUgZHJvcCBvdXQgb2YgbG9uZyBtb2RlIHdpbGwgYWxzbyBiZSBuZWVk
ZWQgdG8gc3VwcG9ydAo+ICAgICAgPiB1cGNvbWluZyBDUFUgZGVzaWducyB0aGF0IG5vIGxvbmdl
ciBpbXBsZW1lbnQgMzItYml0IG1vZGUgYXQgYWxsCj4gICAgICAoYXMKPiAgICAgID4gcmVjZW50
bHkgYW5ub3VuY2VkIGJ5IEludGVsIFswXSkKPiAgICAgID4KPiAgICAgID4gWzBdIGh0dHBzOi8v
d3d3LmludGVsLmNvbS9jb250ZW50L3d3dy91cy9lbi9kZXZlbG9wZXIvYXJ0aWNsZXMvCj4gICAg
ICB0ZWNobmljYWwvZW52aXNpb25pbmctZnV0dXJlLXNpbXBsaWZpZWQtYXJjaGl0ZWN0dXJlLmh0
bWwKPiAgICAgID4KPiAgICAgID4gQ2M6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Cj4gICAgICA+IENjOiBKdWxpYW4gQW5kcmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fu
b25pY2FsLmNvbT4KPiAgICAgID4gU2lnbmVkLW9mZi1ieTogQXJkIEJpZXNoZXV2ZWwgPGFyZGJA
a2VybmVsLm9yZz4KPgo+ICAgICAgUGluZz8KPgo+ICAgICAgPiAtLS0KPiAgICAgID7CoCBncnVi
LWNvcmUvbG9hZGVyL2kzODYvbGludXguYyB8IDEyICsrKysrKysrKysrKwo+ICAgICAgPsKgIGlu
Y2x1ZGUvZ3J1Yi9pMzg2L2xpbnV4LmjCoCDCoCDCoHwgMTUgKysrKysrKysrKysrKy0tCj4gICAg
ICA+wqAgMiBmaWxlcyBjaGFuZ2VkLCAyNSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+
ICAgICAgPgo+ICAgICAgPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4
LmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvCj4gICAgICBsaW51eC5jCj4gICAgICA+IGluZGV4
IDk5NzY0N2EzMzMyNmVlYjguLmE4M2NjNTJhNjU2ZDU4N2IgMTAwNjQ0Cj4gICAgICA+IC0tLSBh
L2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jCj4gICAgICA+ICsrKyBiL2dydWItY29yZS9s
b2FkZXIvaTM4Ni9saW51eC5jCj4gICAgICA+IEBAIC02MjQsNiArNjI0LDE4IEBAIGdydWJfbGlu
dXhfYm9vdCAodm9pZCkKPiAgICAgID7CoCDCoCB9Cj4gICAgICA+wqAgI2VuZGlmCj4gICAgICA+
Cj4gICAgICA+ICsjaWYgZGVmaW5lZCAoR1JVQl9NQUNISU5FX0VGSSkgJiYgZGVmaW5lZCAoX194
ODZfNjRfXykKCi4uLiBJIHdvdWxkIHB1dCAiZGVmaW5lZCAoX194ODZfNjRfXykiIGZpcnN0IGlu
IHRoZSBjb25kaXRpb24uIEkgY2FuCm1ha2UgaXQgZm9yIHlvdSBiZWZvcmUgcHVzaC4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
