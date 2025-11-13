Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4D93CD98E0
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 20:53:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJeJC-0007zs-FY; Thu, 13 Nov 2025 15:52:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJe2n-0005yv-Uh
 for grub-devel@gnu.org; Thu, 13 Nov 2025 15:35:50 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vJe2m-0000z3-1b
 for grub-devel@gnu.org; Thu, 13 Nov 2025 15:35:49 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54136 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279176AblKMUfo (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Nov 2025 21:35:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Nov 2025 21:35:42 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Andrew Hamilton <adhamilt@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, lsandova@redhat.com
Subject: Re: [PATCH v5 1/3] tests: Split ZFS ZSTD Test Into New File
Message-ID: <20251113203542.csydsu7xaph7thkj@tomti.i.net-space.pl>
References: <20251107034141.578535-1-adhamilt@gmail.com>
 <20251107034141.578535-2-adhamilt@gmail.com>
 <20251108205548.0886f2a9@crass-HP-ZBook-15-G2>
 <aRTlhw3Nh0JxriSH@tomti.i.net-space.pl>
 <20251112200758.58a0fc02@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251112200758.58a0fc02@crass-HP-ZBook-15-G2>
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

T24gV2VkLCBOb3YgMTIsIDIwMjUgYXQgMDg6MDc6NThQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gV2VkLCAxMiBOb3YgMjAyNSAyMDo1MjozOSArMDEwMCA+IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+IHdyb3RlOgo+ID4gT24gU2F0LCBOb3YgMDgsIDIw
MjUgYXQgMDg6NTU6NDhQTSAtMDYwMCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiA+IE9uIFRo
dSwgIDYgTm92IDIwMjUgMjE6NDE6MzcgLTA2MDAgQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBn
bWFpbC5jb20+IHdyb3RlOgo+ID4gPiA+IFNwbGl0IFpGUyBaU1REIHRlc3QgaW50byBpdHMgb3du
IHRlc3Qgc2NyaXB0LiBBZGQgYSBjaGVjawo+ID4gPiA+IHRvIHRoZSBuZXcgdGVzdCBzY3JpcHQg
dG8gc2VlIGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxsZWQKPiA+ID4gPiBvbiB0aGUgaG9zdCBz
dXBwb3J0cyAienN0ZCIgY29tcHJlc3Npb24gYmVmb3JlIHJ1bm5pbmcgdGhlCj4gPiA+ID4gdGVz
dCBhbmQgc2tpcCB0aGUgdGVzdCBpZiBub3QuIEl0IHNlZW1zIGF0IGxlYXN0IHNvbWUKPiA+ID4g
PiB6ZnMtZnVzZSBiaW5hcmllcyBkbyBub3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0
aGUgY3VycmVudAo+ID4gPiA+IHRlc3Qgd2lsbCBmYWlsIGluIHRoYXQgY2FzZS4gU3BsaXR0aW5n
IGludG8gYSBuZXcgZmlsZSB3aWxsIGF2b2lkCj4gPiA+ID4gbWFza2luZyBvdGhlciB0ZXN0IGZh
aWx1cmVzIGR1ZSB0byBtaXNzaW5nIHpzdGQgc3VwcG9ydC4KPiA+ID4gPgo+ID4gPiA+IFNpZ25l
ZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+ID4gPiA+IFJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+ID4gPiA+
IC0tLQo+ID4gPiA+ICAuZ2l0aWdub3JlICAgICAgICAgICAgIHwgIDEgKwo+ID4gPiA+ICBNYWtl
ZmlsZS51dGlsLmRlZiAgICAgIHwgIDYgKysrKysrCj4gPiA+ID4gIHRlc3RzL3pmc190ZXN0Lmlu
ICAgICAgfCAgMSAtCj4gPiA+ID4gIHRlc3RzL3pmc196c3RkX3Rlc3QuaW4gfCAzMCArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysKPiA+ID4gPiAgNCBmaWxlcyBjaGFuZ2VkLCAzNyBpbnNl
cnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gPiA+ID4gIGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0
cy96ZnNfenN0ZF90ZXN0LmluCj4gPiA+ID4KPiA+ID4gPiBkaWZmIC0tZ2l0IGEvLmdpdGlnbm9y
ZSBiLy5naXRpZ25vcmUKPiA+ID4gPiBpbmRleCA1MjRmMmU2ZDAuLjY3YWQyZDI2ZCAxMDA2NDQK
PiA+ID4gPiAtLS0gYS8uZ2l0aWdub3JlCj4gPiA+ID4gKysrIGIvLmdpdGlnbm9yZQo+ID4gPiA+
IEBAIC0yODMsMyArMjgzLDQgQEAgd2lkdGhzcGVjLmJpbgo+ID4gPiA+ICAveGZzX3Rlc3QKPiA+
ID4gPiAgL3h6Y29tcHJlc3NfdGVzdAo+ID4gPiA+ICAvemZzX3Rlc3QKPiA+ID4gPiArL3pmc196
c3RkX3Rlc3QKPiA+ID4gPiBkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRpbC5kZWYgYi9NYWtlZmls
ZS51dGlsLmRlZgo+ID4gPiA+IGluZGV4IDkxNzIwZTYyNy4uN2I5MWMwYjYxIDEwMDY0NAo+ID4g
PiA+IC0tLSBhL01ha2VmaWxlLnV0aWwuZGVmCj4gPiA+ID4gKysrIGIvTWFrZWZpbGUudXRpbC5k
ZWYKPiA+ID4gPiBAQCAtOTE0LDYgKzkxNCwxMiBAQCBzY3JpcHQgPSB7Cj4gPiA+ID4gICAgY29t
bW9uID0gdGVzdHMvemZzX3Rlc3QuaW47Cj4gPiA+ID4gIH07Cj4gPiA+ID4KPiA+ID4gPiArc2Ny
aXB0ID0gewo+ID4gPiA+ICsgIHRlc3RjYXNlID0gbmF0aXZlOwo+ID4gPiA+ICsgIG5hbWUgPSB6
ZnNfenN0ZF90ZXN0Owo+ID4gPiA+ICsgIGNvbW1vbiA9IHRlc3RzL3pmc196c3RkX3Rlc3QuaW47
Cj4gPiA+ID4gK307Cj4gPiA+ID4gKwo+ID4gPiA+ICBzY3JpcHQgPSB7Cj4gPiA+ID4gICAgdGVz
dGNhc2UgPSBuYXRpdmU7Cj4gPiA+ID4gICAgbmFtZSA9IGNwaW9fdGVzdDsKPiA+ID4gPiBkaWZm
IC0tZ2l0IGEvdGVzdHMvemZzX3Rlc3QuaW4gYi90ZXN0cy96ZnNfdGVzdC5pbgo+ID4gPiA+IGlu
ZGV4IGUxY2I3NjZhNS4uY2Q1NDdiNGQyIDEwMDY0NAo+ID4gPiA+IC0tLSBhL3Rlc3RzL3pmc190
ZXN0LmluCj4gPiA+ID4gKysrIGIvdGVzdHMvemZzX3Rlc3QuaW4KPiA+ID4gPiBAQCAtMTksNyAr
MTksNiBAQCBmaQo+ID4gPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2x6amIK
PiA+ID4gPiAgIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19nemlwCj4gPiA+ID4gICJA
YnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfemxlCj4gPiA+ID4gLSJAYnVpbGRkaXJAL2dy
dWItZnMtdGVzdGVyIiB6ZnNfenN0ZAo+ID4gPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3Rl
ciIgemZzX3JhaWR6Mwo+ID4gPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3Jh
aWR6Mgo+ID4gPiA+ICAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3JhaWR6Cj4gPiA+
ID4gZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4gYi90ZXN0cy96ZnNfenN0ZF90
ZXN0LmluCj4gPiA+ID4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiA+ID4gPiBpbmRleCAwMDAwMDAw
MDAuLjFiOGEyMDIxMgo+ID4gPiA+IC0tLSAvZGV2L251bGwKPiA+ID4gPiArKysgYi90ZXN0cy96
ZnNfenN0ZF90ZXN0LmluCj4gPiA+ID4gQEAgLTAsMCArMSwzMCBAQAo+ID4gPiA+ICsjIUBCVUlM
RF9TSEVCQU5HQAo+ID4gPiA+ICsKPiA+ID4gPiArc2V0IC1lCj4gPiA+ID4gKwo+ID4gPiA+ICtp
ZiBbICJ4JEVVSUQiID0gIngiIF0gOyB0aGVuCj4gPiA+ID4gKyAgRVVJRD1gaWQgLXVgCj4gPiA+
ID4gK2ZpCj4gPiA+ID4gKwo+ID4gPiA+ICtpZiBbICIkRVVJRCIgIT0gMCBdIDsgdGhlbgo+ID4g
PiA+ICsgICBleGl0IDk5Cj4gPiA+ID4gK2ZpCj4gPiA+ID4gKwo+ID4gPiA+ICtpZiAhIHdoaWNo
IHpwb29sID4vZGV2L251bGwgMj4mMTsgdGhlbgo+ID4gPiA+ICsgICBlY2hvICJ6cG9vbCBub3Qg
aW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgo+ID4gPiA+ICsgICBleGl0IDc3Cj4gPiA+ID4g
K2ZpCj4gPiA+ID4gKwo+ID4gPiA+ICtpZiAhIHdoaWNoIHpmcyA+L2Rldi9udWxsIDI+JjE7IHRo
ZW4KPiA+ID4gPiArICAgZWNobyAiemZzIG5vdCBpbnN0YWxsZWQ7IGNhbm5vdCB0ZXN0IHpmcy4i
Cj4gPiA+ID4gKyAgIGV4aXQgNzcKPiA+ID4gPiArZmkKPiA+ID4gPiArCj4gPiA+ID4gKyMgSWYg
T3BlblpGUyBpcyBub3QgaW5zdGFsbGVkIChvbmx5IHpmcy1mdXNlIGZvciBleGFtcGxlKSB0aGVu
Cj4gPiA+ID4gKyMgc2tpcCBaU1REIGNvbXByZXNzaW9uIHRlc3RpbmcuCj4gPiA+Cj4gPiA+IFRo
aXMgaXMga2luZCBvZiBtaXNsZWFkaW5nIGFzIGEgY29tbWVudC4gSXRzIHJlYWxseSwgIklmIHRo
ZSBaRlMKPiA+ID4gaW1wbGVtZW50YXRpb24gZG9lcyBub3Qgc3VwcG9ydCBaU1REIGNvbXByZXNz
aW9uLCBmb3IgZXhhbXBsZSB6ZnMtZnVzZSwKPiA+ID4gdGhlbiBmYWlsIGVhcmx5LiIgT3BlblpG
UyBqdXN0IGhhcHBlbnMgdG8gYmUgdGhlIG9ubHkgWkZTCj4gPiA+IGltcGxlbWVudGF0aW9uIHRo
YXQgY3VycmVudGx5IHN1cHBvcnRzIFpTVEQgY29tcHJlc3Npb24uIEFuZCB0aGlzIG1pZ2h0Cj4g
PiA+IG5vdCBldmVuIGJlIHRydWUsIGRvIFNvbGFyaXMgaW1wbGVtZW50YXRpb25zIHN1cHBvcnQg
WlNURD8gQSBxdWljawo+ID4gPiBzZWFyY2ggc3VnZ2VzdHMgeWVzLiBOb3cgcnVubmluZyB0ZXN0
cyBpcyBvbmx5IG9mZmljaWFsbHkgb24gRGViaWFuIChhcwo+ID4gPiBvZiBub3cpLCBidXQgSSBk
b24ndCB0aGluayB0aGlzIGNvbW1lbnQgbmVlZHMgdG8gdGFrZSB0aGF0IGFzIGFuCj4gPiA+IGFz
c3VtcHRpb24uCj4gPgo+ID4gQW5kcmV3LCBjb3VsZCB5b3UgZml4IHRoaXM/Cj4gPgo+ID4gPiA+
ICtpZiAhIHpmcyBnZXQgMj4mMSB8IGdyZXAgLUYgImNvbXByZXNzaW9uIiB8IGdyZXAgLUYgInpz
dGQiOyB0aGVuCj4gPiA+ID4gKyAgIGVjaG8gInpmcyB6c3RkIGNvbXByZXNzaW9uIG5vdCBzdXBw
b3J0ZWQ7IGNhbm5vdCB0ZXN0IHpmcyB6c3RkLiIKPiA+ID4gPiArICAgZXhpdCA3Nwo+ID4gPgo+
ID4gPiBUaGVzZSBzaG91bGQgYmUgcmV2ZXJ0ZWQgdG8gcmV0dXJuIDk5LiBJIGV4cGxhaW5lZCBp
biBhIHJlcGx5IHRvIHRoZSB2NAo+ID4gPiBwYXRjaC4gQXBvbG9naXplIGZvciBub3QgY2F0Y2hp
bmcgdGhpcyBzb29uZXIuCj4gPgo+ID4gR2xlbm4sIE9LLCBzbywgQUlVSSB5b3UgYXJlIE9LIHdp
dGggZWFybGllciB0d28gNzcncyBidXQgdGhpcyBvbmUgc2hvdWxkCj4gPiBiZSByZXZlcnRlZCB0
byA5OS4gUmlnaHQ/Cj4KPiBUaGV5IHJlYWxseSBzaG91bGQgYWxsIGJlIDk5LCB3aGljaCBtZWFu
cyB0aGUgdGVzdCBmYWlsZWQgZm9yIGEgcmVhc29uCj4gb3RoZXIgdGhhbiAiR1JVQiBoYXMgYSBi
dWcgdGhhdCBuZWVkcyB0byBiZSBmaXhlZCIuIFRoaXMgdHlwaWNhbGx5IGlzCj4gYmVjYXVzZSBv
ZiBhIG1pc2NvbmZpZ3VyZWQgZW52aXJvbm1lbnQsIHdoaWNoIGlzIHdoYXQgYWxsIHRoZSBhYm92
ZQo+IHRlc3RzIGNoZWNrIGZvci4gQSA3NyBtZWFucywgc2tpcCB0aGlzIHRlc3QgYmVjYXVzZSBp
dCB0ZXN0cyBmb3IKPiBzb21ldGhpbmcgbm90IHJlbGV2YW50IHRvIHRoaXMgdGFyZ2V0LgoKT0su
Li4gTWF5IEkgYXNrIHlvdSB0byBkb2N1bWVudCBhbGwgdGhlc2UgY29kZXMgc29tZXdoZXJlPwpk
b2NzL2dydWItZGV2LnRleGk/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
