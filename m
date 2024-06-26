Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02CD0C27C4F
	for <grub-devel@archiver.kernel.org>; Wed, 26 Jun 2024 11:21:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sMQhn-0005e1-J5; Wed, 26 Jun 2024 07:20:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sMQhV-0005bo-Kd
 for grub-devel@gnu.org; Wed, 26 Jun 2024 07:20:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sMQhT-0007lC-OE
 for grub-devel@gnu.org; Wed, 26 Jun 2024 07:20:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45400 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2233219AbkFZLUZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 26 Jun 2024 13:20:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 26 Jun 2024 13:20:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] disk/lvm: Make cache_lv more generic as
 ignored_feature_lv
Message-ID: <20240626112024.yqi7bqa6arfjzyag@tomti.i.net-space.pl>
References: <CAOCpoWcMf9xeg8x1gB=56ZK4L-WRKcNq-WfnqUa7WKm0jiJULQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWcMf9xeg8x1gB=56ZK4L-WRKcNq-WfnqUa7WKm0jiJULQ@mail.gmail.com>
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

T24gU3VuLCBKdW4gMDksIDIwMjQgYXQgMDM6MzQ6NThQTSAtMDQwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IFRoaXMgcGF0Y2ggaXNuJ3QgbmVjZXNzYXJ5IGJ5IGl0c2VsZiwgYnV0IHdo
ZW4gY29tYmluZWQgd2l0aCB0aGUgbmV4dAo+IHBhdGNoIGl0IGVuaGFuY2VzIHJlYWRhYmlsaXR5
IGFzIGlnbm9yZWRfZmVhdHVyZXNfbHYgaXMgdGhlbiB1c2VkIGZvcgo+IG11bHRpcGxlIHR5cGVz
IG9mIGV4dHJhIExWJ3MsIG5vdCBqdXN0IGNhY2hlIExWJ3MKPgo+IFNpZ25lZC1vZmYtYnk6IFBh
dHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWlsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3Jl
L2Rpc2svbHZtLmMgfCAxNzkgKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgNzcgaW5zZXJ0aW9ucygrKSwgMTAyIGRlbGV0aW9ucygt
KQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2sv
bHZtLmMKPiBpbmRleCA3OTQyNDg1NDAuLjEwYmM5NjVhNCAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUvZGlzay9sdm0uYwo+ICsrKyBiL2dydWItY29yZS9kaXNrL2x2bS5jCj4gQEAgLTM0LDEyICsz
NCwxMSBAQAo+Cj4gIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKPgo+IC1zdHJ1Y3QgY2Fj
aGVfbHYKPiArc3RydWN0IGlnbm9yZWRfZmVhdHVyZV9sdgo+ICB7Cj4gICAgc3RydWN0IGdydWJf
ZGlza2ZpbHRlcl9sdiAqbHY7Cj4gLSAgY2hhciAqY2FjaGVfcG9vbDsKCkkgdGhpbmsgdGhpcyBj
aGFuZ2Ugc2hvdWxkIGdvIHRvIHNlcGFyYXRlIHBhdGNoIGFzIHdlbGwuCkFuZCBvZiBjb3Vyc2Ug
dGhlIG5ldyBwYXRjaCBzaG91bGQgaGF2ZSBnb29kIGNvbW1pdCBtZXNzYWdlLi4uCgo+ICAgIGNo
YXIgKm9yaWdpbjsKPiAtICBzdHJ1Y3QgY2FjaGVfbHYgKm5leHQ7Cj4gKyAgc3RydWN0IGlnbm9y
ZWRfZmVhdHVyZV9sdiAqbmV4dDsKPiAgfTsKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
