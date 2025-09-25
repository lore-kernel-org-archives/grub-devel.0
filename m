Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3FA21CAC5B1
	for <grub-devel@archiver.kernel.org>; Thu, 25 Sep 2025 15:27:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1nrw-0005ge-V1; Thu, 25 Sep 2025 11:26:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1nrj-0005g8-4V
 for grub-devel@gnu.org; Thu, 25 Sep 2025 11:26:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v1nrd-0001wQ-9J
 for grub-devel@gnu.org; Thu, 25 Sep 2025 11:26:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39478 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1911120AblIYP0a (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Sep 2025 17:26:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Sep 2025 17:26:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH v12 17/22] appended signatures: Read default db keys from
 the ELF Note
Message-ID: <20250925152628.nncvfi6qxbtuhxzl@tomti.i.net-space.pl>
References: <20250922092814.39630-1-sudhakar@linux.ibm.com>
 <20250922092814.39630-18-sudhakar@linux.ibm.com>
 <20250925151933.gtkj5f4wuyf4i3gv@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250925151933.gtkj5f4wuyf4i3gv@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gVGh1LCBTZXAgMjUsIDIwMjUgYXQgMDU6MTk6MzNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgU2VwIDIyLCAyMDI1IGF0IDAyOjU3OjU4UE0gKzA1MzAsIFN1ZGhha2Fy
IEt1cHB1c2FteSB3cm90ZToKPiA+IElmIHNlY3VyZSBib290IGlzIGVuYWJsZWQgd2l0aCBkeW5h
bWljIGtleSBtYW5hZ2VtZW50IG1vZGUgYW5kIHRoZQo+ID4gdXNlX3N0YXRpY19rZXlzIGZsYWcg
aXMgc2V0LCB0aGVuIHJlYWQgdGhlIHN0YXRpYyBrZXlzIGFzIGEgZGIgZGVmYXVsdAo+ID4ga2V5
cyBmcm9tIHRoZSBHUlVCIEVMRiBOb3RlIGFuZCBhZGQgdGhlbSBpbnRvIHRoZSBkYiBsaXN0Lgo+
ID4KPiA+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXgu
aWJtLmNvbT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBl
bmRlZHNpZy5jIHwgMTYgKysrKysrKysrKysrKy0tLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxMyBp
bnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyBiL2dydWItY29yZS9jb21tYW5k
cy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCj4gPiBpbmRleCA0NDQxMmE2MTQuLmZhOTdhNjQ0
MCAxMDA2NDQKPiA+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5jCj4gPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRz
aWcuYwo+ID4gQEAgLTExMzUsOSArMTEzNSwxOSBAQCBjcmVhdGVfZGJzX2Zyb21fcGtzICh2b2lk
KQo+ID4gICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQo+ID4gICAgICBncnViX3ByaW50ZiAo
Indhcm5pbmc6IGRieCBsaXN0IG1pZ2h0IG5vdCBiZSBmdWxseSBwb3B1bGF0ZWRcbiIpOwo+ID4K
PiA+IC0gIGVyciA9IGxvYWRfcGtzMmRiICgpOwo+ID4gLSAgaWYgKGVyciAhPSBHUlVCX0VSUl9O
T05FKQo+ID4gLSAgICBncnViX3ByaW50ZiAoIndhcm5pbmc6IGRiIGxpc3QgbWlnaHQgbm90IGJl
IGZ1bGx5IHBvcHVsYXRlZFxuIik7Cj4gPiArICAvKgo+ID4gKyAgICogVGhlIHN0YXRpYyBrZXlz
IGZyb20gdGhlIEdSVUIgRUxGIE5vdGUgYXJlIHBvcHVsYXRlZCBpbiB0aGUgZGIgbGlzdAo+ID4g
KyAgICogaWYgdXNlX3N0YXRpY19rZXlzIGZhbGcgaXMgc2V0IHRvIHRydWUgd2hlbiBzZWN1cmUg
Ym9vdCBpcyBlbmFibGVkCj4gPiArICAgKiB3aXRoIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQuCj4g
PiArICAgKi8KPiA+ICsgIGlmIChwa3Nfa2V5c3RvcmUtPnVzZV9zdGF0aWNfa2V5cyA9PSB0cnVl
KQo+Cj4gSSBzdXBwb3NlIHRoYXQgZWFybGllciBwYXRjaCBhZGRzIHRoaXMgc3RydWN0IG1lbWJl
ci4gSG93ZXZlciwgaXQgc2hvdWxkCj4gaGFwcGVuIGluIHRoaXMgcGF0Y2guIEFkZGl0aW9uYWxs
eSwgYWxsIGNvZGUgZGVhbGluZyB3aXRoIHRoZSB1c2Vfc3RhdGljX2tleXMKPiBzaG91bGQgYmUg
aGVyZSB0b28uCgpIYSEgVGhpcyBwYXRjaCBzaG91bGQgYmUgbWVyZ2VkIHdpdGggcGF0Y2ggIzE2
Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
