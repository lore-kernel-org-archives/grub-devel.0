Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9F847CA0EDC
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 16:42:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk4gq-0007cY-JK; Fri, 30 Aug 2024 12:41:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk4gm-0007cJ-RO
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:41:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk4gl-0006NX-3h
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:41:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42084 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2241421AbkH3Ql2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 30 Aug 2024 18:41:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 30 Aug 2024 18:41:27 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 24/25] tpm2_key_protector: Add grub-emu support
Message-ID: <20240830164127.ehxtqsip52dpvsup@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-25-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-25-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTk6MDdQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gQXMgYSBwcmVwYXJhdGlvbiB0byB0ZXN0IHRwbTJfa2V5X3Byb3Rl
Y3RvciB3aXRoIGdydWItZW11LCB0aGUgbmV3Cj4gb3B0aW9uLCAtLXRwbS1kZXZpY2UsIGlzIGlu
dHJvZHVjZWQgdG8gc3BlY2lmeSB0aGUgVFBNIGRldmljZSBmb3IKPiBncnViLWVtdSBzbyB0aGF0
IGdydWItZW11IGNhbiBzaGFyZSB0aGUgZW11bGF0ZWQgVFBNIGRldmljZSB3aXRoCj4gdGhlIGhv
c3QuCj4KPiBTaW5jZSBncnViLWVtdSBjYW4gZGlyZWN0bHkgYWNjZXNzIHRoZSBkZXZpY2Ugbm9k
ZSBvbiBob3N0LCBpdCdzIGVhc3kgdG8KPiBpbXBsZW1lbnQgdGhlIGVzc2VudGlhbCBUQ0cyIGNv
bW1hbmQgc3VibWlzc2lvbiBmdW5jdGlvbiB3aXRoIHRoZQo+IHJlYWQvd3JpdGUgZnVuY3Rpb25z
IGFuZCBlbmFibGUgdHBtMl9rZXlfcHJvdGVjdG9yIG1vZHVsZSBmb3IgZ3J1Yi1lbXUsCj4gc28g
dGhhdCB3ZSBjYW4gZnVydGhlciB0ZXN0IFRQTTIga2V5IHVuc2VhbGluZyB3aXRoIGdydWItZW11
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gUmV2aWV3ZWQt
Ynk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgZ3J1Yi1j
b3JlL01ha2VmaWxlLmNvcmUuZGVmICAgfCAgMyArKwo+ICBncnViLWNvcmUva2Vybi9lbXUvbWFp
bi5jICAgICB8IDExICsrKysrKy0KPiAgZ3J1Yi1jb3JlL2tlcm4vZW11L21pc2MuYyAgICAgfCA1
MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgZ3J1Yi1jb3JlL2xpYi90c3My
L3RjZzJfZW11LmMgfCA1NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICBp
bmNsdWRlL2dydWIvZW11L21pc2MuaCAgICAgICB8ICA1ICsrKysKPiAgNSBmaWxlcyBjaGFuZ2Vk
LCAxMjMgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQg
Z3J1Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11LmMKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiBpbmRleCBk
NTRjMTI1NzQuLmRmMDdjMGYwZSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29y
ZS5kZWYKPiArKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiBAQCAtMjU3NCw3ICsy
NTc0LDkgQEAgbW9kdWxlID0gewo+ICAgIGNvbW1vbiA9IGxpYi90c3MyL3RwbTJfY21kLmM7Cj4g
ICAgY29tbW9uID0gbGliL3RzczIvdHNzMi5jOwo+ICAgIGVmaSA9IGxpYi9lZmkvdGNnMi5jOwo+
ICsgIGVtdSA9IGxpYi90c3MyL3RjZzJfZW11LmM7Cj4gICAgZW5hYmxlID0gZWZpOwo+ICsgIGVu
YWJsZSA9IGVtdTsKPiAgICBjcHBmbGFncyA9ICctSSQoc3JjZGlyKS9saWIvdHNzMic7Cj4gIH07
Cj4KPiBAQCAtMjU4Niw2ICsyNTg4LDcgQEAgbW9kdWxlID0gewo+ICAgIGNvbW1vbiA9IGNvbW1h
bmRzL3RwbTJfa2V5X3Byb3RlY3Rvci90cG0ya2V5X2FzbjFfdGFiLmM7Cj4gICAgLyogVGhlIHBs
YWZvcm0gc3VwcG9ydCBvZiB0cG0yX2tleV9wcm90ZWN0b3IgZGVwZW5kcyBvbiB0aGUgdGNnMiBp
bXBsZW1lbnRhdGlvbiBpbiB0c3MyLiAqLwo+ICAgIGVuYWJsZSA9IGVmaTsKPiArICBlbmFibGUg
PSBlbXU7Cj4gICAgY3BwZmxhZ3MgPSAnLUkkKHNyY2RpcikvbGliL3RzczIgLUkkKHNyY2Rpcikv
bGliL2xpYnRhc24xLWdydWInOwo+ICB9Owo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJu
L2VtdS9tYWluLmMgYi9ncnViLWNvcmUva2Vybi9lbXUvbWFpbi5jCj4gaW5kZXggODU1YjExYzNk
Li5jMTA4Mzg2MTMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZW11L21haW4uYwo+ICsr
KyBiL2dydWItY29yZS9rZXJuL2VtdS9tYWluLmMKPiBAQCAtNTUsNyArNTUsNyBAQAo+ICBzdGF0
aWMgam1wX2J1ZiBtYWluX2VudjsKPgo+ICAvKiBTdG9yZSB0aGUgcHJlZml4IHNwZWNpZmllZCBi
eSBhbiBhcmd1bWVudC4gICovCj4gLXN0YXRpYyBjaGFyICpyb290X2RldiA9IE5VTEwsICpkaXIg
PSBOVUxMOwo+ICtzdGF0aWMgY2hhciAqcm9vdF9kZXYgPSBOVUxMLCAqZGlyID0gTlVMTCwgKnRw
bV9kZXYgPSBOVUxMOwo+Cj4gIGdydWJfYWRkcl90IGdydWJfbW9kYmFzZSA9IDA7Cj4KPiBAQCAt
MTA4LDYgKzEwOCw3IEBAIHN0YXRpYyBzdHJ1Y3QgYXJncF9vcHRpb24gb3B0aW9uc1tdID0gewo+
ICAgIHsidmVyYm9zZSIsICAgICAndicsIDAsICAgICAgMCwgTl8oInByaW50IHZlcmJvc2UgbWVz
c2FnZXMuIiksIDB9LAo+ICAgIHsiaG9sZCIsICAgICAnSCcsIE5fKCJTRUNTIiksICAgICAgT1BU
SU9OX0FSR19PUFRJT05BTCwgTl8oIndhaXQgdW50aWwgYSBkZWJ1Z2dlciB3aWxsIGF0dGFjaCIp
LCAwfSwKPiAgICB7ImtleGVjIiwgICAgICAgJ1gnLCAwLCAgICAgIDAsIE5fKCJ1c2Uga2V4ZWMg
dG8gYm9vdCBMaW51eCBrZXJuZWxzIHZpYSBzeXN0ZW1jdGwgKHBhc3MgdHdpY2UgdG8gZW5hYmxl
IGRhbmdlcm91cyBmYWxsYmFjayB0byBub24tc3lzdGVtY3RsKS4iKSwgMH0sCj4gKyAgeyJ0cG0t
ZGV2aWNlIiwgICd0JywgTl8oIkRFViIpLCAwLCBOXygiU2V0IFRQTSBkZXZpY2UuIiksIDB9LAoK
QWdhaW4sIHRoaXMgaGFzIHRvIGJlIGRvY3VtZW50ZWQuCgpPdGhlcndpc2UgcGF0Y2ggTEdUTS4u
LgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
