Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E07AE7717F
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 16:41:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNE9i-0007Gs-J0; Mon, 16 Dec 2024 11:41:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tNE9Z-00076A-3U
 for grub-devel@gnu.org; Mon, 16 Dec 2024 11:41:06 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tNE9W-00023Q-9s
 for grub-devel@gnu.org; Mon, 16 Dec 2024 11:41:03 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60926 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159810AbkLPQlB (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Dec 2024 17:41:01 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Dec 2024 17:41:00 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: Scottie Shore <scottie.shore@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 5/6 v12] lvm: add informational messages in error cases
 of ignored features
Message-ID: <20241216164100.ztkelbtfpwfltp2e@tomti.i.net-space.pl>
References: <CAOCpoWcjNc9JyW5uOwiR3o2Bzv7Dm_aXswon1Yw-YKqU89P8Gw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWcjNc9JyW5uOwiR3o2Bzv7Dm_aXswon1Yw-YKqU89P8Gw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBEZWMgMDcsIDIwMjQgYXQgMDk6Mzk6NDFQTSAtMDUwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IFRoaXMgcGF0Y2ggY29udGFpbnMgYSBjaGFuZ2UgcmVxdWVzdGVkIGJ5IERh
bmllbCBLaXBlciB0byB1c2UKPiBhIG51bGwgY2hhcmFjdGVyIGluc3RlYWQgb2YgYW4gaW50ZWdl
ciB6ZXJvIHRvIHRlcm1pbmF0ZSBzdHJpbmdzCgpUaGUgY29tbWl0IG1lc3NhZ2UgZG9lcyBub3Qg
c2VlbSB0byBlbnRpcmVseSByZWZsZWN0IHdoYXQgaXMgaGFwcGVuaW5nCmluIHRoZSBwYXRjaCBp
dHNlbGYuIFBsZWFzZSBmaXggaXQuCgo+IFNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgUGxlbmVmaXNj
aCA8c2ltb25wYXRwQGdtYWlsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgfCAx
NiArKysrKysrKysrKysrKystCj4gIDEgZmlsZSBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnVi
LWNvcmUvZGlzay9sdm0uYwo+IGluZGV4IDljOTM4Njc1MS4uYWJiNWIxMmFlIDEwMDY0NAo+IC0t
LSBhL2dydWItY29yZS9kaXNrL2x2bS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKPiBA
QCAtODE4LDYgKzgxOCwxNCBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCj4K
PiAgICAgICAgICAgICAgICBjaGFyICpwMiwgKnAzOwo+ICAgICAgICAgICAgICAgIGdydWJfc2l6
ZV90IHN6Owo+ICsjaWZkZWYgR1JVQl9VVElMCj4gKyAgICAgICAgICAgICAgcDIgPSBncnViX3N0
cmNociAocCwgJyInKTsKPiArICAgICAgICAgICAgICBpZiAocDIpCj4gKyAgICAgICAgICAgICpw
MiA9ICdcMCc7Cj4gKyAgICAgICAgICAgICAgZ3J1Yl91dGlsX2luZm8gKCJJZ25vcmluZyBleHRy
YSBtZXRhZGF0YSB0eXBlICclcycgZm9yCj4gJXMiLCBwLCBsdi0+bmFtZSk7Cj4gKyAgICAgICAg
ICAgICAgaWYgKHAyKQo+ICsgICAgICAgICAgICAqcDIgPSciJzsKPiArI2VuZGlmCj4KPiAgICAg
ICAgICAgICAgICBpZ25vcmVkX2ZlYXR1cmUgPSBncnViX3phbGxvYyAoc2l6ZW9mICgqaWdub3Jl
ZF9mZWF0dXJlKSk7Cj4gICAgICAgICAgICAgICAgaWYgKCFpZ25vcmVkX2ZlYXR1cmUpCj4gQEAg
LTg5OCw3ICs5MDYsNyBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCj4gICAg
ICAgICAgICAgICAgY2hhciAqcDI7Cj4gICAgICAgICAgICAgICAgcDIgPSBncnViX3N0cmNociAo
cCwgJyInKTsKPiAgICAgICAgICAgICAgICBpZiAocDIpCj4gLSAgICAgICAgICAgICpwMiA9IDA7
Cj4gKyAgICAgICAgICAgICpwMiA9ICdcMCc7Cj4gICAgICAgICAgICAgICAgZ3J1Yl91dGlsX2lu
Zm8gKCJ1bmtub3duIExWTSB0eXBlICVzIiwgcCk7Cj4gICAgICAgICAgICAgICAgaWYgKHAyKQo+
ICAgICAgICAgICAgICAqcDIgPSciJzsKPiBAQCAtOTkwLDYgKzk5OCwxMiBAQCBncnViX2x2bV9k
ZXRlY3QgKGdydWJfZGlza190IGRpc2ssCj4gICAgICAgICAgICAgIGlnbm9yZWRfZmVhdHVyZS0+
bHYgPSBOVUxMOwo+ICAgICAgICAgICAgfQo+ICAgICAgICAgICAgfQo+ICsgICAgICAgICAgZWxz
ZQo+ICsgICAgICAgICAgewo+ICsjaWZkZWYgR1JVQl9VVElMCj4gKyAgICAgICAgICAgICAgZ3J1
Yl91dGlsX2luZm8gKCJDb3VsZG4ndCBmaW5kIExWTSBwYXJ0IG9mIGlnbm9yZWQKPiBmZWF0dXJl
IG9uICVzIiwgaWdub3JlZF9mZWF0dXJlLT5vcmlnaW4pOwo+ICsjZW5kaWYKPiArICAgICAgICAg
IH0KPiAgICAgICAgfQo+ICAgICAgICB9CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
