Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2045AC5321E
	for <grub-devel@archiver.kernel.org>; Mon, 26 Aug 2024 14:56:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sib8B-0005l2-If; Mon, 26 Aug 2024 10:55:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sib89-0005km-Ud
 for grub-devel@gnu.org; Mon, 26 Aug 2024 10:55:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sib87-0007AN-C7
 for grub-devel@gnu.org; Mon, 26 Aug 2024 10:55:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51596 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1112789AbkHZOzg (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 26 Aug 2024 16:55:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 26 Aug 2024 16:55:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 17/25] cryptodisk: Support key protectors
Message-ID: <20240826145535.tivdoz4anhybgm5b@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-18-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-18-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTk6MDBQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gRnJvbTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jv
c29mdC5jb20+Cj4KPiBBZGQgYSBuZXcgcGFyYW1ldGVyIHRvIGNyeXB0b21vdW50IHRvIHN1cHBv
cnQgdGhlIGtleSBwcm90ZWN0b3JzIGZyYW1ld29yazogLVAuCj4gVGhlIHBhcmFtZXRlciBpcyB1
c2VkIHRvIGF1dG9tYXRpY2FsbHkgcmV0cmlldmUgYSBrZXkgZnJvbSBzcGVjaWZpZWQga2V5Cj4g
cHJvdGVjdG9ycy4gVGhlIHBhcmFtZXRlciBtYXkgYmUgcmVwZWF0ZWQgdG8gc3BlY2lmeSBhbnkg
bnVtYmVyIG9mIGtleQo+IHByb3RlY3RvcnMuIFRoZXNlIGFyZSB0cmllZCBpbiBvcmRlciB1bnRp
bCBvbmUgcHJvdmlkZXMgYSB1c2FibGUga2V5IGZvciBhbnkKPiBnaXZlbiBkaXNrLgo+Cj4gU2ln
bmVkLW9mZi1ieTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29mdC5jb20+Cj4g
U2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+IFNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IFJldmlld2VkLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+IFJldmlld2VkLWJ5OiBTdGVmYW4g
QmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIE1ha2VmaWxlLnV0aWwuZGVm
ICAgICAgICAgICB8ICAgMSArCj4gIGdydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDI0MyAr
KysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0KPiAgaW5jbHVkZS9ncnViL2NyeXB0
b2Rpc2suaCAgIHwgIDE2ICsrKwo+ICAzIGZpbGVzIGNoYW5nZWQsIDE5NiBpbnNlcnRpb25zKCsp
LCA2NCBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvY3J5cHRvZGlz
ay5oIGIvaW5jbHVkZS9ncnViL2NyeXB0b2Rpc2suaAo+IGluZGV4IGQ5NGRmNjhiNi4uMGI0MWUy
NDllIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9jcnlwdG9kaXNrLmgKPiArKysgYi9pbmNs
dWRlL2dydWIvY3J5cHRvZGlzay5oCj4gQEAgLTcwLDYgKzcwLDE4IEBAIHR5cGVkZWYgZ2NyeV9l
cnJfY29kZV90Cj4gICgqZ3J1Yl9jcnlwdG9kaXNrX3Jla2V5X2Z1bmNfdCkgKHN0cnVjdCBncnVi
X2NyeXB0b2Rpc2sgKmRldiwKPiAgCQkJCSBncnViX3VpbnQ2NF90IHpvbmVubyk7Cj4KPiArc3Ry
dWN0IGdydWJfY3J5cHRvbW91bnRfY2FjaGVkX2tleQo+ICt7Cj4gKyAgZ3J1Yl91aW50OF90ICpr
ZXk7Cj4gKyAgZ3J1Yl9zaXplX3Qga2V5X2xlbjsKPiArCj4gKyAgLyoKPiArICAgKiBUaGUga2V5
IHByb3RlY3RvciBhc3NvY2lhdGVkIHdpdGggdGhpcyBjYWNoZSBlbnRyeSBmYWlsZWQsIHNvIGF2
b2lkIGl0Cj4gKyAgICogZXZlbiBpZiB0aGUgY2FjaGVkIGVudHJ5IChhbiBpbnN0YW5jZSBvZiB0
aGlzIHN0cnVjdHVyZSkgaXMgZW1wdHkuCj4gKyAgICovCj4gKyAgaW50IGludmFsaWQ7CgpQbGVh
c2UgdXNlIGJvb2wgaW5zdGVhZC4KCklmIHlvdSBmaXggdGhpcyBmZWVsIGZyZWUgdG8gYWRkIG15
IFJCIHRvIHRoaXMgcGF0Y2guCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
