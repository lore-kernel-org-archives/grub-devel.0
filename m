Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5D46C25B7A
	for <grub-devel@archiver.kernel.org>; Wed, 22 May 2024 13:38:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s9mAl-00074v-Kp; Wed, 22 May 2024 09:38:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s9mAj-00073v-ML
 for grub-devel@gnu.org; Wed, 22 May 2024 09:38:25 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s9mAi-0002VA-28
 for grub-devel@gnu.org; Wed, 22 May 2024 09:38:25 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55112 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2110348AbkEVNiR (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 22 May 2024 15:38:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 22 May 2024 15:38:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/2 v2] LVM Cachevol and Integrity volumes break entire
 LVM VG
Message-ID: <20240522133816.4u6bw57tkupdr7hk@tomti.i.net-space.pl>
References: <CAOCpoWcobwPuYQJyRAAunncTOXb0b-VW2zaxtBnCn4aWKXLSRg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWcobwPuYQJyRAAunncTOXb0b-VW2zaxtBnCn4aWKXLSRg@mail.gmail.com>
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

T24gRnJpLCBBcHIgMjYsIDIwMjQgYXQgMDk6MDA6MDhQTSAtMDQwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IEZyb20gOGNmYjZkYmIwMTFkMzc3M2I5MGEzY2JiODU2MTYxNmEyZmI1OTU1
ZiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKPiBGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNp
bW9ucGF0cEBnbWFpbC5jb20+Cj4gRGF0ZTogU3VuLCAxOCBGZWIgMjAyNCAxODozNjowNSAtMDUw
MAo+IFN1YmplY3Q6IFtQQVRDSCAyLzJdIGx2bTogQWRkIHN1cHBvcnQgZm9yIGNhY2hldm9sIGFu
ZCBpbnRlZ3JpdHkgbHYKCk1heSBJIGFzayB5b3UgdG8gdXNlIGdpdCAic2VuZC1lbWFpbCIgdG8g
c2VuZCBwYXRjaGVzPwoKPiBsdiBtYXRjaGluZyBtdXN0IGJlIGRvbmUgYWZ0ZXIgcHJvY2Vzc2lu
ZywgYXMgaW50ZWdyaXR5CgpBZnRlciBwcm9jZXNzaW5nIG9mIHdoYXQ/IENvdWxkIHlvdSBleHBh
bmQgdGhpcyBjb21taXQgbWVzc2FnZT8KCj4gdm9sdW1lcyBtYXkgaGF2ZSBzZXZlcmFsIGxldmVs
cyB0aGF0IHRoZSBzZWdtZW50cyBtdXN0IGJlCj4gc2hpZnRlZCB0aHJvdWdoCj4KPiBwdiBtYXRj
aGluZyBtdXN0IGJlIGNvbXBsZXRlbHkgZmluaXNoZWQgYmVmb3JlIHZhbGlkYXRpbmcgYQo+IHZv
bHVtZSwgb3RoZXJ3aXNlIHJlZmVyZW5jZWQgcmFpZCBzdHJpcGVzIG1heSBub3QgaGF2ZSBwdgo+
IGRhdGEgYXBwbGllZCB5ZXQKPgo+IFNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgUGxlbmVmaXNjaCA8
c2ltb25wYXRwQGdtYWlsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5j
IHwgIDYgKystCj4gIGdydWItY29yZS9kaXNrL2x2bS5jICAgICAgICB8IDgzICsrKysrKysrKysr
KysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0KPiAgMiBmaWxlcyBjaGFuZ2VkLCA1NiBpbnNlcnRp
b25zKCspLCAzMyBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9k
aXNrZmlsdGVyLmMgYi9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKPiBpbmRleCAyMWUyMzk1
MTEuLmRjM2JkOTQzYiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMK
PiArKysgYi9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKPiBAQCAtOTY2LDggKzk2Niw2IEBA
IGdydWJfZGlza2ZpbHRlcl92Z19yZWdpc3RlciAoc3RydWN0IGdydWJfZGlza2ZpbHRlcl92ZyAq
dmcpCj4KPiAgICBmb3IgKGx2ID0gdmctPmx2czsgbHY7IGx2ID0gbHYtPm5leHQpCj4gICAgICB7
Cj4gLSAgICAgIGdydWJfZXJyX3QgZXJyOwo+IC0KPiAgICAgICAgLyogUkFJRCAxIGFuZCBzaW5n
bGUtZGlzayBSQUlEIDAgZG9uJ3QgdXNlIGEgY2h1bmtzaXplIGJ1dCBjb2RlCj4gICAgICAgICAg
IGFzc3VtZXMgb25lIHNvIHNldCBvbmUuICovCj4gICAgICAgIGZvciAoaSA9IDA7IGkgPCBsdi0+
c2VnbWVudF9jb3VudDsgaSsrKQo+IEBAIC05NzksNiArOTc3LDEwIEBAIGdydWJfZGlza2ZpbHRl
cl92Z19yZWdpc3RlciAoc3RydWN0IGdydWJfZGlza2ZpbHRlcl92ZyAqdmcpCj4gICAgICAgICYm
IGx2LT5zZWdtZW50c1tpXS5zdHJpcGVfc2l6ZSA9PSAwKQo+ICAgICAgbHYtPnNlZ21lbnRzW2ld
LnN0cmlwZV9zaXplID0gNjQ7Cj4gICB9Cj4gKyAgICB9Cj4gKyAgZm9yIChsdiA9IHZnLT5sdnM7
IGx2OyBsdiA9IGx2LT5uZXh0KQo+ICsgICAgewo+ICsgICAgICBncnViX2Vycl90IGVycjsKCkkg
YW0gT0sgd2l0aCB0aGlzIGNoYW5nZSBidXQgaXQgZG9lcyBub3Qgc2VlbSB0byBiZWxvbmcgdG8g
dGhpcyBwYXRjaC4KCj4gICAgICAgIGVyciA9IHZhbGlkYXRlX2x2KGx2KTsKPiAgICAgICAgaWYg
KGVycikKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnViLWNvcmUvZGlz
ay9sdm0uYwo+IGluZGV4IDEwYmM5NjVhNC4uNzYxNWE1MDdhIDEwMDY0NAo+IC0tLSBhL2dydWIt
Y29yZS9kaXNrL2x2bS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKPiBAQCAtODA1LDEz
ICs4MDUsMjcgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAo+ICAgIHNlZy0+
bm9kZXNbc2VnLT5ub2RlX2NvdW50IC0gMV0ubmFtZSA9IHRtcDsKPiAgIH0KPiAgICAgIH0KPiAr
ICAvKiBDYWNoZSBhbmQgaW50ZWdyaXR5IExWcyBoYXZlIGV4dHJhIHBhcnRzIHRoYXQKPiArICAg
ICB3ZSBjYW4gaWdub3JlIGZvciBvdXIgcmVhZC1vbmx5IGFjY2VzcyAqLwoKUGxlYXNlIGZpeCB0
aGlzIGNvbW1lbnQgWzFdLgoKPiAgICBlbHNlIGlmIChncnViX21lbWNtcCAocCwgImNhY2hlXCIi
LAo+IC0gICBzaXplb2YgKCJjYWNoZVwiIikgLSAxKSA9PSAwKQo+ICsgICBzaXplb2YgKCJjYWNo
ZVwiIikgLSAxKSA9PSAwCj4gKyAgIHx8IGdydWJfbWVtY21wIChwLCAiY2FjaGUrQ0FDSEVfVVNF
U19DQUNIRVZPTFwiIiwKPiArICAgc2l6ZW9mICgiY2FjaGUrQ0FDSEVfVVNFU19DQUNIRVZPTFwi
IikgLSAxKSA9PSAwCj4gKyAgIHx8IGdydWJfbWVtY21wIChwLCAiaW50ZWdyaXR5XCIiLAo+ICsg
ICBzaXplb2YgKCJpbnRlZ3JpdHlcIiIpIC0gMSkgPT0gMCkKPiAgICAgIHsKPiAgICAgICAgc3Ry
dWN0IGlnbm9yZWRfZmVhdHVyZV9sdiAqaWdub3JlZF9mZWF0dXJlID0gTlVMTDsKPgo+ICAgICAg
ICBjaGFyICpwMiwgKnAzOwo+ICAgICAgICBncnViX3NpemVfdCBzejsKPiArI2lmZGVmIEdSVUJf
VVRJTAo+ICsgICAgICBwMiA9IGdydWJfc3RyY2hyIChwLCAnIicpOwo+ICsgICAgICBpZiAocDIp
Cj4gKyAqcDIgPSAwOwoKSSB0aGluayB0aGlzIHdvdWxkIGJlIG1vcmUgY2xlYXI6CiAgKnAyID0g
J1wwJzsKCkRhbmllbAoKWzFdIGh0dHBzOi8vd3d3LmdudS5vcmcvc29mdHdhcmUvZ3J1Yi9tYW51
YWwvZ3J1Yi1kZXYvZ3J1Yi1kZXYuaHRtbCNDb21tZW50cwoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
