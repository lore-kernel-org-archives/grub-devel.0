Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87341CD484A
	for <grub-devel@archiver.kernel.org>; Fri, 22 Sep 2023 17:19:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qjjnf-0007fV-Hb; Fri, 22 Sep 2023 13:18:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qjjnb-0007ee-T8
 for grub-devel@gnu.org; Fri, 22 Sep 2023 13:18:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qjjna-0005Ma-7p
 for grub-devel@gnu.org; Fri, 22 Sep 2023 13:18:39 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56452 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195362AbjIVRSZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 22 Sep 2023 19:18:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 22 Sep 2023 19:18:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH] kern/ieee1275/init: ppc64: Restrict high memory in
 presence of fadump
Message-ID: <20230922171818.g45idr3zantcse2h@tomti.i.net-space.pl>
References: <20230802154819.1171435-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230802154819.1171435-1-stefanb@linux.ibm.com>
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

T24gV2VkLCBBdWcgMDIsIDIwMjMgYXQgMTE6NDg6MThBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBXaGVuIGEga2VybmVsIGR1bXAgaXMgcHJlc2VudCB0aGVuIHJlc3RyaWN0IHRoZSBo
aWdoIG1lbW9yeSByZWdpb25zIHRvCj4gYXZvaWQgYWxsb2NhdGluZyBtZW1vcnkgd2hlcmUgdGhl
IGtlcm5lbCBkdW1wIHJlc2lkZXMuIFVzZSB0aGUKPiBpYm0sa2VybmVsLWR1bXAgbm9kZSB1bmRl
ciAvcnRhcyB0byBkZXRlcm1pbmUgd2hldGhlciBhIGtlcm5lbCBkdW1wIGV4aXN0cwo+IGFuZCB1
cCB0byB3aGljaCBsaW1pdCBncnViIGNhbiB1c2UgYXZhaWxhYmxlIG1lbW9yeS4gU2V0IHRoZQo+
IHVwcGVyX21lbV9saW1pdCB0byB0aGUgc2l6ZSBvZiB0aGUga2VybmVsIGR1bXAgc2VjdGlvbiBv
ZiB0eXBlCj4gJ1JFQUxfTU9ERV9SRUdJT04nIGFuZCB0aGVyZWZvcmUgb25seSBhbGxvdyBncnVi
J3MgbWVtb3J5IHVzYWdlIGZvciBoaWdoCj4gYWRkcmVzc2VzIGZyb20gUk1PX0FERFJfTUFYIHRv
ICd1cHBlcl9tZW1fbGltaXQnLiBUaGlzIG1lYW5zIHRoYXQgZ3J1YiBjYW4KPiB1c2UgaGlnaCBt
ZW1vcnkgaW4gdGhlIHJhbmdlIG9mIFJNT19BRERSX01BWCAoNzY4TUIpIHRvIHVwcGVyX21lbV9s
aW1pdCBhbmQKPiB0aGUga2VybmVsLWR1bXAgbWVtb3J5IHJlZ2lvbnMgYWJvdmUgJ3VwcGVyX21l
bV9saW1pdCcgcmVtYWluIHVudG91Y2hlZC4KPiBUaGlzIGNoYW5nZSBoYXMgbm8gZWZmZWN0IG9u
IG1lbW9yeSBhbGxvY2F0aW9ucyBiZWxvdyAnbGludXhfcm1vX3NhdmUnCj4gKHR5cGljYWxseSBh
dCA2NDBNQikuCj4KPiBBbHNvLCBmYWxsIGJhY2sgdG8gYWxsb2NhdGluZyBiZWxvdyBybW9fbGlu
dXhfc2F2ZSBpbiBjYXNlIHRoZSBjaHVuayBvZgo+IG1lbW9yeSB0aGVyZSB3b3VsZCBiZSBsYXJn
ZXIgdGhhbiB0aGUgY2h1bmsgb2YgbWVtb3J5IGFib3ZlIFJNT19BRERSX01BWC4KPiBUaGlzIGNh
biBmb3IgZXhhbXBsZSBvY2N1ciBpZiBhIGZyZWUgbWVtb3J5IGFyZWEgaXMgZm91bmQgc3RhcnRp
bmcgYXQgMzAwTUIKPiBleHRlbmRpbmcgdXAgdG8gMUdCIGJ1dCBhIGtlcm5lbCBkdW1wIGlzIGxv
Y2F0ZWQgYXQgNzY4TUIgYW5kIHRoZXJlZm9yZQo+IGRvZXMgbm90IGFsbG93IHRoZSBhbGxvY2F0
aW9uIG9mIHRoZSBoaWdoIG1lbW9yeSBhcmVhIGJ1dCByZXF1aXJpbmcgdG8gdXNlCj4gdGhlIGNo
dW5rIHN0YXJ0aW5nIGF0IDMwME1CIHRvIGF2b2lkIGFuIHVubmVjZXNzYXJ5IG91dC1vZi1tZW1v
cnkKPiBjb25kaXRpb24uCj4KPiBTaWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5i
QGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEhhcmkgQmF0aGluaSA8aGJhdGhpbmlAbGlu
dXguaWJtLmNvbT4KClBsZWFzZSBkbyBub3QgYWRkIFJCcyBvZiBmb2xrcyB3aG8gaGFzIG5vdCBy
ZXBseSB0byBhbiBlbWFpbCBwdWJsaWNseQp3aXRoIHRoZWlyIG93biBSQi4gSSB3aWxsIHRha2Ug
dGhpcyBwYXRjaCB3aXRoIEhhcmkncyBSQiB3aGVuIGhlCmNvbmZpcm1zIGl0IGhlcmUuCgo+IENj
OiBQYXZpdGhyYSBQcmFrYXNoIDxwYXZyYW1wdUBpbi5pYm0uY29tPgo+IENjOiBNaWNoYWVsIEVs
bGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+Cj4gQ2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2No
ZXJyQHVzLmlibS5jb20+Cj4gQ2M6IE1haGVzaCBTYWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJt
LmNvbT4KPiBDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFpbkBsaW51eC5pYm0uY29tPgoKLi4u
IG90aGVyd2lzZSBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
