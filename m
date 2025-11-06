Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D53BCCFA05
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 13:16:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGzqc-00036R-5l; Thu, 06 Nov 2025 08:16:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGzqa-00033I-LU
 for grub-devel@gnu.org; Thu, 06 Nov 2025 08:16:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGzqZ-0003ZW-4m
 for grub-devel@gnu.org; Thu, 06 Nov 2025 08:16:16 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40898 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S175888AblKFNQM (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Nov 2025 14:16:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Nov 2025 14:16:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, lsandova@redhat.com
Subject: Re: [PATCH v4 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <20251106131611.ydesjw77fzf55gkw@tomti.i.net-space.pl>
References: <20251106040435.146539-1-adhamilt@gmail.com>
 <20251106040435.146539-2-adhamilt@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251106040435.146539-2-adhamilt@gmail.com>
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

T24gV2VkLCBOb3YgMDUsIDIwMjUgYXQgMTA6MDQ6MjVQTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFNwbGl0IFpGUyBaU1REIHRlc3QgaW50byBpdHMgb3duIHRlc3Qgc2NyaXB0LiBB
ZGQgYSBjaGVjawo+IHRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8gc2VlIGlmIHRoZSB6ZnMgdXRp
bGl0eSBpbnN0YWxsZWQKPiBvbiB0aGUgaG9zdCBzdXBwb3J0cyAienN0ZCIgY29tcHJlc3Npb24g
YmVmb3JlIHJ1bm5pbmcgdGhlCj4gdGVzdCBhbmQgc2tpcCAvIGVycm9yLW91dCB0aGUgdGVzdCBp
ZiBub3QuIEl0IHNlZW1zIGF0IGxlYXN0IHNvbWUKPiB6ZnMtZnVzZSBiaW5hcmllcyBkbyBub3Qg
c3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0aGUgY3VycmVudAo+IHRlc3Qgd2lsbCBmYWls
IGluIHRoYXQgY2FzZS4gU3BsaXR0aW5nIGludG8gYSBuZXcgZmlsZSB3aWxsIGF2b2lkCj4gbWFz
a2luZyBvdGhlciB0ZXN0IGZhaWx1cmVzIGR1ZSB0byBtaXNzaW5nIHpzdGQgc3VwcG9ydC4KPgo+
IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+IC0t
LQo+ICAuZ2l0aWdub3JlICAgICAgICAgICAgIHwgIDEgKwo+ICBNYWtlZmlsZS51dGlsLmRlZiAg
ICAgIHwgIDYgKysrKysrCj4gIHRlc3RzL3pmc190ZXN0LmluICAgICAgfCAgMSAtCj4gIHRlc3Rz
L3pmc196c3RkX3Rlc3QuaW4gfCAzMCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAg
NCBmaWxlcyBjaGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gIGNyZWF0
ZSBtb2RlIDEwMDY0NCB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluCj4KPiBkaWZmIC0tZ2l0IGEvLmdp
dGlnbm9yZSBiLy5naXRpZ25vcmUKPiBpbmRleCA1MjRmMmU2ZDAuLjY3YWQyZDI2ZCAxMDA2NDQK
PiAtLS0gYS8uZ2l0aWdub3JlCj4gKysrIGIvLmdpdGlnbm9yZQo+IEBAIC0yODMsMyArMjgzLDQg
QEAgd2lkdGhzcGVjLmJpbgo+ICAveGZzX3Rlc3QKPiAgL3h6Y29tcHJlc3NfdGVzdAo+ICAvemZz
X3Rlc3QKPiArL3pmc196c3RkX3Rlc3QKPiBkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRpbC5kZWYg
Yi9NYWtlZmlsZS51dGlsLmRlZgo+IGluZGV4IDkxNzIwZTYyNy4uN2I5MWMwYjYxIDEwMDY0NAo+
IC0tLSBhL01ha2VmaWxlLnV0aWwuZGVmCj4gKysrIGIvTWFrZWZpbGUudXRpbC5kZWYKPiBAQCAt
OTE0LDYgKzkxNCwxMiBAQCBzY3JpcHQgPSB7Cj4gICAgY29tbW9uID0gdGVzdHMvemZzX3Rlc3Qu
aW47Cj4gIH07Cj4KPiArc2NyaXB0ID0gewo+ICsgIHRlc3RjYXNlID0gbmF0aXZlOwo+ICsgIG5h
bWUgPSB6ZnNfenN0ZF90ZXN0Owo+ICsgIGNvbW1vbiA9IHRlc3RzL3pmc196c3RkX3Rlc3QuaW47
Cj4gK307Cj4gKwo+ICBzY3JpcHQgPSB7Cj4gICAgdGVzdGNhc2UgPSBuYXRpdmU7Cj4gICAgbmFt
ZSA9IGNwaW9fdGVzdDsKPiBkaWZmIC0tZ2l0IGEvdGVzdHMvemZzX3Rlc3QuaW4gYi90ZXN0cy96
ZnNfdGVzdC5pbgo+IGluZGV4IDBkMGE1N2Y3ZC4uNThjYzI1YjIyIDEwMDY0NAo+IC0tLSBhL3Rl
c3RzL3pmc190ZXN0LmluCj4gKysrIGIvdGVzdHMvemZzX3Rlc3QuaW4KPiBAQCAtMTksNyArMTks
NiBAQCBmaQo+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2x6amIKPiAgIkBidWls
ZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19nemlwCj4gICJAYnVpbGRkaXJAL2dydWItZnMtdGVz
dGVyIiB6ZnNfemxlCj4gLSJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfenN0ZAo+ICAi
QGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3JhaWR6Mwo+ICAiQGJ1aWxkZGlyQC9ncnVi
LWZzLXRlc3RlciIgemZzX3JhaWR6Mgo+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZz
X3JhaWR6Cj4gZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4gYi90ZXN0cy96ZnNf
enN0ZF90ZXN0LmluCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAuLmZh
MTg3YjA2MQo+IC0tLSAvZGV2L251bGwKPiArKysgYi90ZXN0cy96ZnNfenN0ZF90ZXN0LmluCj4g
QEAgLTAsMCArMSwzMCBAQAo+ICsjIUBCVUlMRF9TSEVCQU5HQAo+ICsKPiArc2V0IC1lCj4gKwo+
ICtpZiBbICJ4JEVVSUQiID0gIngiIF0gOyB0aGVuCj4gKyAgRVVJRD1gaWQgLXVgCj4gK2ZpCj4g
Kwo+ICtpZiBbICIkRVVJRCIgIT0gMCBdIDsgdGhlbgo+ICsgICBleGl0IDk5Cj4gK2ZpCj4gKwo+
ICtpZiAhIHdoaWNoIHpwb29sID4vZGV2L251bGwgMj4mMTsgdGhlbgo+ICsgICBlY2hvICJ6cG9v
bCBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgo+ICsgICBleGl0IDk5Cj4gK2ZpCj4g
Kwo+ICtpZiAhIHdoaWNoIHpmcyA+L2Rldi9udWxsIDI+JjE7IHRoZW4KPiArICAgZWNobyAiemZz
IG5vdCBpbnN0YWxsZWQ7IGNhbm5vdCB0ZXN0IHpmcy4iCj4gKyAgIGV4aXQgOTkKPiArZmkKPiAr
Cj4gKyMgSWYgT3BlblpGUyBpcyBub3QgaW5zdGFsbGVkIChvbmx5IHpmcy1mdXNlIGZvciBleGFt
cGxlKSB0aGVuCj4gKyMgcmVwb3J0IGZhaWwgZm9yIFpTVEQgY29tcHJlc3Npb24gdGVzdGluZy4K
PiAraWYgISB6ZnMgZ2V0IDI+JjEgfCBncmVwIC1GICJjb21wcmVzc2lvbiIgfCBncmVwIC1GICJ6
c3RkIjsgdGhlbgo+ICsgICBlY2hvICJ6ZnMgenN0ZCBjb21wcmVzc2lvbiBub3Qgc3VwcG9ydGVk
OyBjYW5ub3QgdGVzdCB6ZnMgenN0ZC4iCj4gKyAgIGV4aXQgOTkKCkkgdGhpbmsgeW91IHNob3Vs
ZCByZXR1cm4gNzcgaW5zdGVhZCBvZiA5OSBpbiBhbGwgY2FzZXMuLi4KCk90aGVyd2lzZSBwYXRj
aGVzIExHVE0uIFNvLCB5b3UgY2FuIGFkZCBteSBSQiB0byBhbGwgb2YgdGhlbSBhZnRlcgpmaXhp
bmcgdGhlIGlzc3VlIG1lbnRpb25lZCBhYm92ZS4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
