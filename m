Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E8259CCA470
	for <grub-devel@archiver.kernel.org>; Wed,  1 Oct 2025 14:19:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3xf5-0001RP-Bn; Wed, 01 Oct 2025 10:18:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3xen-0001Qj-62
 for grub-devel@gnu.org; Wed, 01 Oct 2025 10:18:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3xeb-0003V1-RB
 for grub-devel@gnu.org; Wed, 01 Oct 2025 10:18:10 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51910 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278049AblJAORt (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Oct 2025 16:17:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Oct 2025 16:17:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Srish Srinivasan <ssrish@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH v3] command/extcmd: perform explicit NULL check in both
 the unregister helpers
Message-ID: <20251001141747.6isjgipfoyhmajrz@tomti.i.net-space.pl>
References: <20250922060246.119796-1-ssrish@linux.ibm.com>
 <20250929115501.vzyk5662auhuwedf@tomti.i.net-space.pl>
 <69ff9468-42bc-4a9c-8046-2c47ef46a572@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <69ff9468-42bc-4a9c-8046-2c47ef46a572@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gTW9uLCBTZXAgMjksIDIwMjUgYXQgMDU6NDc6NTlQTSArMDUzMCwgU3Jpc2ggU3Jpbml2YXNh
biB3cm90ZToKPiBPbiA5LzI5LzI1IDU6MjUgUE0sIERhbmllbCBLaXBlciB3cm90ZToKPiA+IE9u
IE1vbiwgU2VwIDIyLCAyMDI1IGF0IDExOjMyOjQ2QU0gKzA1MzAsIFNyaXNoIFNyaW5pdmFzYW4g
d3JvdGU6Cj4gPiA+IER1cmluZyBjb21tYW5kIHJlZ2lzdHJhdGlvbiwgZ3J1Yl9yZWdpc3Rlcl9j
b21tYW5kX3ByaW8KPiA+ID4gcmV0dXJucyBhIDAgd2hlbiB0aGVyZSBpcyBhIGZhaWx1cmUgaW4g
bWVtb3J5IGFsbG9jYXRpb24uCj4gPiA+IEluIHN1Y2ggYSBzaXR1YXRpb24sIGNhbGxzIHRvIGdy
dWJfdW5yZWdpc3Rlcl97Y29tbWFuZCgpLAo+ID4gPiBleHRjbWQoKX0gZHVyaW5nIGNvbW1hbmQg
dW5yZWdpc3RyYXRpb24gd2lsbCByZXN1bHQgaW4KPiA+ID4gZGVyZWZlcmVuY2luZyBhIE5VTEwg
cG9pbnRlci4KPiA+ID4KPiA+ID4gUGVyZm9ybSBleHBsaWNpdCBOVUxMIGNoZWNrIGluIGJvdGgg
dGhlIHVucmVnaXN0ZXIgaGVscGVycyB0bwo+ID4gPiBwcmV2ZW50IHVuZGVmaW5lZCBiZWhhdmlv
dXIgZHVlIHRvIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlLgo+ID4gPgo+ID4gPiBTaWduZWQt
b2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJtLmNvbT4KPiA+ID4gUmV2
aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiA+
ID4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiA+
IFBhdGNoIExHVE0gdG8gbWUgYnV0IGl0IGRvZXMgbm90IHNlZW0gdG8gYmUgcG9zdGVkIGVhcmxp
ZXIgdG8gdGhlCj4gPiBncnViLWRldmVsLiBTbywgSSBjYW5ub3QgYWNjZXB0IFN1ZGhha2FyJ3Mg
YW5kIFN0ZWZhbidzIFJCcyB1bnRpbCB0aGV5Cj4gPiBhcmUgY29uZmlybWVkIGhlcmUuCj4gPgo+
ID4gVGhvdWdoIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPi4uLgo+ID4KPiA+IERhbmllbAo+IEhpIERhbmllbCwKPiB0aGFuayB5b3UgZm9yIHRoZSBy
ZXZpZXdlZC1ieS4KPgo+IEFuZCwgaGVyZSBhcmUgdGhlIGxpbmtzIHRvIHYyIGZvciB0aGUgc2Ft
ZSBwYXRjaCB3aGVyZSBJIGdvdCByZXZpZXdzIGZyb20KPiBTdWRoYWthciBhbmQgU3RlZmFuLgo+
Cj4gwqBTdWRoYWthcidzIHJldmlld2VkLWJ5Ogo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNo
aXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTA5L21zZzAwMDg3Lmh0bWwKPiDCoFN0ZWZhbidzIHJl
dmlld2VkLWJ5Ogo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZl
bC8yMDI1LTA5L21zZzAwMTEzLmh0bWwKPgo+IEFuZCwgaGVyZSBpcyB0aGUgbGluayB0byB2MSBm
b3IgdGhlIHNhbWUgcGF0Y2gganVzdCBmb3IgeW91ciByZWZlcmVuY2UuCj4KPiDCoGh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTA5L21zZzAwMDcyLmh0
bWwKPgo+IEhvcGUgdGhpcyBoZWxwcy4KClNvcnJ5LCBJIG1pc3NlZCBib3RoIGVtYWlscyBkdWUg
dG8gc3ViamVjdCBjaGFuZ2UuIEkgd2lsbCBnZXQgU3VkaGFrYXIncwphbmQgU3RlZmFuJ3MgUkJz
IHRoZW4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
