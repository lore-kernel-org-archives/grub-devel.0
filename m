Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70AC3C3ABB2
	for <grub-devel@archiver.kernel.org>; Wed, 28 May 2025 17:56:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKL0u-000213-97; Wed, 28 May 2025 13:56:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKL0s-00020i-Cj
 for grub-devel@gnu.org; Wed, 28 May 2025 13:56:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uKL0q-0001mC-O5
 for grub-devel@gnu.org; Wed, 28 May 2025 13:56:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56154 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1093657AblE1R4V (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 May 2025 19:56:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 May 2025 19:56:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, brking@linux.ibm.com, meghanaprakash@in.ibm.com
Subject: Re: [PATCH v2] ieee1275: support added for multiple nvme bootpaths
Message-ID: <20250528175620.mqiom7twky6gha2f@tomti.i.net-space.pl>
References: <20250519110434.28686-1-avnish@linux.ibm.com>
 <20250526193053.7vk2abhrzvwhd5bv@tomti.i.net-space.pl>
 <edf8e532f0fde0b07e915f3b1cdc04cd@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <edf8e532f0fde0b07e915f3b1cdc04cd@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gV2VkLCBNYXkgMjgsIDIwMjUgYXQgMDQ6NTA6MDBQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gSGkgRGFuaWVsLAo+Cj4gVGhhbmsgeW91IHNvIG11Y2ggZm9yIGEgcmV2aWV3IQo+
Cj4gT24gMjAyNS0wNS0yNyAwMTowMCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gT24gTW9uLCBN
YXkgMTksIDIwMjUgYXQgMDQ6MzQ6MzRQTSArMDUzMCwgQXZuaXNoIENob3VoYW4gd3JvdGU6Cgpb
Li4uXQoKPiA+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+
ID4gPiBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+ID4gPiBpbmRleCA3MTU4Yzhj
Li40OGYxMWM5IDEwMDY0NAo+ID4gPiAtLS0gYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRo
LmMKPiA+ID4gKysrIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jCj4gPiA+IEBAIC0y
MDksNyArMjA5LDcgQEAgZmluZF9vYnBwYXRoIChjb25zdCBjaGFyICpzeXNmc19wYXRoX29yaWcp
Cj4gPiA+ICAgICAgfQo+ID4gPiAgfQo+ID4gPgo+ID4gPiAtc3RhdGljIGNoYXIgKgo+ID4gPiAr
Y2hhciAqCj4gPiA+ICB4cmVhbHBhdGggKGNvbnN0IGNoYXIgKmluKQo+ID4gPiAgewo+ID4gPiAg
ICBjaGFyICpvdXQ7Cj4gPiA+IEBAIC0yMjQsNyArMjI0LDcgQEAgeHJlYWxwYXRoIChjb25zdCBj
aGFyICppbikKPiA+ID4gICAgcmV0dXJuIG91dDsKPiA+ID4gIH0KPiA+ID4KPiA+ID4gLXN0YXRp
YyBjaGFyICoKPiA+ID4gK2NoYXIgKgo+ID4KPiA+IFlvdSBkbyBub3QgbmVlZCB0aGlzIGNoYW5n
ZS4KPgo+IFdlIG5lZWQgdGhpcyBmdW5jdGlvbiBhcyB0aGlzIGlzIHVzZWQgYnkgdGhlIGZ1bmN0
aW9uCj4gIm9mX3BhdGhfZ2V0X252bWVfbnNpZCIgd2UgYXJlIHVzaW5nLgoKVGhlIGJsb2NrX2Rl
dmljZV9nZXRfc3lzZnNfcGF0aF9hbmRfbGluaygpIGRvZXMgbm90IHNlZW0gY2FsbGVkIGZyb20K
dGhpcyBwYXRjaC4gU28sIHByb2JhYmx5IHRoaXMgY2hhbmdlIGJlbG9uZ3MgdG8gYW5vdGhlciBv
bmUuCgo+ID4gPiAgYmxvY2tfZGV2aWNlX2dldF9zeXNmc19wYXRoX2FuZF9saW5rKGNvbnN0IGNo
YXIgKmRldmljZW5vZGUpCj4gPiA+ICB7Cj4gPiA+ICAgIGNoYXIgKnJwYXRoOwo+ID4gPiBAQCAt
Njg0LDcgKzY4NCw3IEBAIG9mX3BhdGhfZ2V0X252bWVfbnNpZCAoY29uc3QgY2hhciogZGV2bmFt
ZSkKPiA+ID4gICAgcmV0dXJuIG5zaWQ7Cj4gPiA+ICB9Cj4gPiA+Cj4gPiA+IC1zdGF0aWMgY2hh
ciAqCj4gPiA+ICtjaGFyICoKPiA+ID4gIG52bWVfZ2V0X3N5c3BhdGggKGNvbnN0IGNoYXIgKm52
bWVkZXYpCj4gPiA+ICB7Cj4gPiA+ICAgIGNoYXIgKnN5c2ZzX3BhdGg7Cj4gPiA+IGRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvdXRpbC9pbnN0YWxsLmggYi9pbmNsdWRlL2dydWIvdXRpbC9pbnN0
YWxsLmgKPiA+ID4gaW5kZXggNTFmM2IxMy4uYTY3ZTIyNSAxMDA2NDQKPiA+ID4gLS0tIGEvaW5j
bHVkZS9ncnViL3V0aWwvaW5zdGFsbC5oCj4gPiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi91dGlsL2lu
c3RhbGwuaAo+ID4gPiBAQCAtMjM1LDYgKzIzNSw5IEBAIGdydWJfaW5zdGFsbF9yZWdpc3Rlcl9l
ZmkgKGdydWJfZGV2aWNlX3QKPiA+ID4gZWZpZGlyX2dydWJfZGV2LAo+ID4gPiAgCQkJICAgY29u
c3QgY2hhciAqZWZpZmlsZV9wYXRoLAo+ID4gPiAgCQkJICAgY29uc3QgY2hhciAqZWZpX2Rpc3Ry
aWJ1dG9yKTsKPiA+ID4KPiA+ID4gK2NoYXIgKgo+ID4gPiArYWRkX211bHRpcGxlX252bWVfYm9v
dGRldmljZXMgKGNvbnN0IGNoYXIgKmluc3RhbGxfZGV2aWNlKTsKPiA+ID4gKwo+ID4gPiAgdm9p
ZAo+ID4gPiAgZ3J1Yl9pbnN0YWxsX3JlZ2lzdGVyX2llZWUxMjc1IChpbnQgaXNfcHJlcCwgY29u
c3QgY2hhcgo+ID4gPiAqaW5zdGFsbF9kZXZpY2UsCj4gPiA+ICAJCQkJaW50IHBhcnRubywgY29u
c3QgY2hhciAqcmVscGF0aCk7Cj4gPiA+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdXRpbC9v
ZnBhdGguaCBiL2luY2x1ZGUvZ3J1Yi91dGlsL29mcGF0aC5oCj4gPiA+IGluZGV4IDU5NjIzMjIu
Ljc4ZTc4ZTcgMTAwNjQ0Cj4gPiA+IC0tLSBhL2luY2x1ZGUvZ3J1Yi91dGlsL29mcGF0aC5oCj4g
PiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi91dGlsL29mcGF0aC5oCj4gPiA+IEBAIC0zMCw1ICszMCw5
IEBAIGludCBhZGRfZmlsZW5hbWVfdG9fcGlsZSAoY2hhciAqZmlsZW5hbWUsIHN0cnVjdAo+ID4g
PiBvZnBhdGhfZmlsZXNfbGlzdF9yb290KiByb290KTsKPiA+ID4gIHZvaWQgZmluZF9maWxlIChj
aGFyKiBmaWxlbmFtZSwgY2hhciogZGlyZWN0b3J5LCBzdHJ1Y3QKPiA+ID4gb2ZwYXRoX2ZpbGVz
X2xpc3Rfcm9vdCogcm9vdCwgaW50IG1heF9kZXB0aCwgaW50IGRlcHRoKTsKPiA+ID4gIGNoYXIq
IG9mX2ZpbmRfZmNfaG9zdCAoY2hhciogaG9zdF93d3BuKTsKPiA+ID4gIHZvaWQgZnJlZV9vZnBh
dGhfZmlsZXNfbGlzdCAoc3RydWN0IG9mcGF0aF9maWxlc19saXN0X3Jvb3QqIHJvb3QpOwo+ID4g
PiArY2hhciogbnZtZV9nZXRfc3lzcGF0aCAoY29uc3QgY2hhciAqbnZtZWRldik7Cj4gPiA+ICtj
aGFyKiBibG9ja19kZXZpY2VfZ2V0X3N5c2ZzX3BhdGhfYW5kX2xpbmsgKGNvbnN0IGNoYXIgKmRl
dmljZW5vZGUpOwo+ID4KPiA+IFBsZWFzZSBkcm9wIHRoaXMgZGVjbGFyYXRpb24uCj4KPiBTYW1l
IGFzIGV4cGxhaW5lZCBhYm92ZSEKCkFzIGFib3ZlLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
