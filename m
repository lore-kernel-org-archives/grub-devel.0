Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A3E9CA0EFD
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 16:32:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk4XX-00020Y-8Y; Fri, 30 Aug 2024 12:31:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk4XU-0001tO-N1
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:31:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk4XR-0005WT-RZ
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:31:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42054 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2237622AbkH3Qbv (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 30 Aug 2024 18:31:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 30 Aug 2024 18:31:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Subject: Re: [PATCH v18 23/25] diskfilter: look up cryptodisk devices first
Message-ID: <20240830163150.orferffddhqraudk@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-24-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-24-glin@suse.com>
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTk6MDZQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gV2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBN
IDIuMCwgdGhlIHR5cGljYWwgZ3J1Yi5jZmcgbWF5Cj4gbG9vayBsaWtlIHRoaXM6Cj4KPiAgIHRw
bTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tdHBtMmtleT0oaGQwLGdwdDEpL2Jvb3QvZ3J1YjIvc2Vh
bGVkLnRwbQo+ICAgY3J5cHRvbW91bnQgLXUgPFBBUlQtVVVJRD4gLVAgdHBtMgo+ICAgc2VhcmNo
IC0tZnMtdXVpZCAtLXNldD1yb290IDxGUy1VVUlEPgo+Cj4gU2luY2UgdGhlIGRpc2sgc2VhcmNo
IG9yZGVyIGlzIGJhc2VkIG9uIHRoZSBvcmRlciBvZiBtb2R1bGUgbG9hZGluZywgdGhlCj4gYXR0
YWNrZXIgY291bGQgaW5zZXJ0IGEgbWFsaWNpb3VzIGRpc2sgd2l0aCB0aGUgc2FtZSBGUy1VVUlE
IHJvb3QgdG8KPiB0cmljayBncnViMiB0byBib290IGludG8gdGhlIG1hbGljaW91cyByb290IGFu
ZCBmdXJ0aGVyIGR1bXAgbWVtb3J5IHRvCj4gc3RlYWwgdGhlIHVuc2VhbGVkIGtleS4KPgo+IERv
IGRlZmVuZCBhZ2FpbnN0IHN1Y2ggYW4gYXR0YWNrLCB3ZSBjYW4gc3BlY2lmeSB0aGUgaGludCBw
cm92aWRlZCBieQo+ICdncnViLXByb2JlJyB0byBzZWFyY2ggdGhlIGVuY3J5cHRlZCBwYXJ0aXRp
b24gZmlyc3Q6Cj4KPiBzZWFyY2ggLS1mcy11dWlkIC0tc2V0PXJvb3QgLS1oaW50PSdjcnlwdG91
dWlkLzxQQVJULVVVSUQ+JyA8RlMtVVVJRD4KPgo+IEhvd2V2ZXIsIGZvciBMVk0gb24gYW4gZW5j
cnlwdGVkIHBhcnRpdGlvbiwgdGhlIHNlYXJjaCBoaW50IHByb3ZpZGVkIGJ5Cj4gJ2dydWItcHJv
YmUnIGlzOgo+Cj4gICAtLWhpbnQ9J2x2bWlkLzxWRy1VVUlEPi88TFYtVVVJRD4nCj4KPiBJdCBk
b2Vzbid0IGd1YXJhbnRlZSB0byBsb29rIHVwIHRoZSBsb2dpY2FsIHZvbHVtZSBmcm9tIHRoZSBl
bmNyeXB0ZWQKPiBwYXJ0aXRpb24sIHNvIHRoZSBhdHRhY2tlciBtYXkgaGF2ZSB0aGUgY2hhbmNl
IHRvIGZvb2wgZ3J1YjIgdG8gYm9vdAo+IGludG8gdGhlIG1hbGljaW91cyBkaXNrLgo+Cj4gVG8g
bWluaW1pemUgdGhlIGF0dGFjayBzdXJmYWNlLCB0aGlzIGNvbW1pdCB0d2Vha3MgdGhlIGRpc2sg
ZGV2aWNlIHNlYXJjaAo+IGluIGRpc2tmaWx0ZXIgdG8gbG9vayB1cCBjcnlwdG9kaXNrIGRldmlj
ZXMgZmlyc3QgYW5kIHRoZW4gb3RoZXJzLCBzbwo+IHRoYXQgdGhlIGF1dG8tdW5sb2NrZWQgZGlz
ayB3aWxsIGJlIGZvdW5kIGZpcnN0LCBub3QgdGhlIGF0dGFja2VyJ3MgZGlzay4KPgo+IENjOiBG
YWJpYW4gVm9ndCA8ZnZvZ3RAc3VzZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGds
aW5Ac3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXgu
aWJtLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jIHwgMzUgKysrKysr
KysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDI2IGluc2Vy
dGlvbnMoKyksIDkgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2sv
ZGlza2ZpbHRlci5jIGIvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCj4gaW5kZXggMjFlMjM5
NTExLi5kZjE5OTIzMDUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5j
Cj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCj4gQEAgLTIyNiwxNSArMjI2LDMy
IEBAIHNjYW5fZGV2aWNlcyAoY29uc3QgY2hhciAqYXJuYW1lKQo+ICAgIGludCBuZWVkX3Jlc2Nh
bjsKPgo+ICAgIGZvciAocHVsbCA9IDA7IHB1bGwgPCBHUlVCX0RJU0tfUFVMTF9NQVg7IHB1bGwr
KykKPiAtICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5leHQpCj4g
LSAgICAgIGlmIChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJU0tGSUxURVJfSUQKPiAtCSAg
JiYgcC0+ZGlza19pdGVyYXRlKQo+IC0Jewo+IC0JICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNj
YW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKPiAtCSAgICByZXR1cm47Cj4gLQkgIGlmIChhcm5h
bWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQo+IC0JICAgIHJldHVy
bjsKPiAtCX0KPiArICAgIHsKPiArICAgICAgLyogbG9vayB1cCB0aGUgY3J5dG9kaXNrIGRldmlj
ZXMgZmlyc3QgKi8KPiArICAgICAgZm9yIChwID0gZ3J1Yl9kaXNrX2Rldl9saXN0OyBwOyBwID0g
cC0+bmV4dCkKPiArCWlmIChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tfSUQK
PiArCSAgICAmJiBwLT5kaXNrX2l0ZXJhdGUpCj4gKwkgIHsKPiArCSAgICBpZiAoKHAtPmRpc2tf
aXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKPiArCSAgICAgIHJldHVybjsK
PiArCSAgICBpZiAoYXJuYW1lICYmIGlzX2x2X3JlYWRhYmxlIChmaW5kX2x2IChhcm5hbWUpLCAx
KSkKPiArCSAgICAgIHJldHVybjsKPiArCSAgICBicmVhazsKPiArCSAgfQo+ICsKPiArICAgICAg
LyogY2hlY2sgdGhlIGRldmljZXMgb3RoZXIgdGhhbiBjcnl0b2Rpc2sgKi8KPiArICAgICAgZm9y
IChwID0gZ3J1Yl9kaXNrX2Rldl9saXN0OyBwOyBwID0gcC0+bmV4dCkKPiArCWlmIChwLT5pZCA9
PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tfSUQpCj4gKwkgIGNvbnRpbnVlOwo+ICsJZWxz
ZSBpZiAocC0+aWQgIT0gR1JVQl9ESVNLX0RFVklDRV9ESVNLRklMVEVSX0lECgpJIHRoaW5rIHlv
dSBjYW4gZHJvcCAiaWYgKHAtPmlkID09IEdSVUJfRElTS19ERVZJQ0VfQ1JZUFRPRElTS19JRCki
Li4uCgo+ICsJICAgICYmIHAtPmRpc2tfaXRlcmF0ZSkKPiArCSAgewo+ICsJICAgIGlmICgocC0+
ZGlza19pdGVyYXRlKSAoc2Nhbl9kaXNrX2hvb2ssIE5VTEwsIHB1bGwpKQo+ICsJICAgICAgcmV0
dXJuOwo+ICsJICAgIGlmIChhcm5hbWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFt
ZSksIDEpKQo+ICsJICAgICAgcmV0dXJuOwo+ICsJICB9Cj4gKyAgICB9CgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
