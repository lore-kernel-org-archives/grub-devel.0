Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF7A3C87FCF
	for <grub-devel@archiver.kernel.org>; Wed, 13 Aug 2025 14:34:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umCY3-0003Sd-Lz; Wed, 13 Aug 2025 10:33:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1umCY1-0003QQ-Ml
 for grub-devel@gnu.org; Wed, 13 Aug 2025 10:33:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1umCXy-0006lv-O2
 for grub-devel@gnu.org; Wed, 13 Aug 2025 10:33:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46262 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2272814AblHMOdn (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 Aug 2025 16:33:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 Aug 2025 16:33:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v6 10/20] appended signatures: Support verifying appended
 signatures
Message-ID: <20250813143342.d5chkvslcjkfbque@tomti.i.net-space.pl>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-11-sudhakar@linux.ibm.com>
 <20250811155436.m7tbkoyrmq4xis7b@tomti.i.net-space.pl>
 <70DBFD97-AE75-465E-BEB3-66A03875DCE1@linux.ibm.com>
 <20250812113021.2n5mhftglikwqf5j@tomti.i.net-space.pl>
 <515E354F-4363-439D-ACEA-31DC398AF516@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <515E354F-4363-439D-ACEA-31DC398AF516@linux.ibm.com>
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

T24gVHVlLCBBdWcgMTIsIDIwMjUgYXQgMDU6MTY6MjJQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+ID4gT24gMTIgQXVnIDIwMjUsIGF0IDU6MDDigK9QTSwgRGFuaWVsIEtpcGVy
IDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiA+IE9uIFR1ZSwgQXVnIDEyLCAyMDI1IGF0
IDEwOjMwOjU1QU0gKzA1MzAsIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiA+PiBUaGFuayB5
b3UgRGFuaWVsLgo+ID4+Cj4gPj4+IE9uIDExIEF1ZyAyMDI1LCBhdCA5OjI04oCvUE0sIERhbmll
bCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4gPj4+IE9uIFR1ZSwgSnVsIDI5
LCAyMDI1IGF0IDA4OjIxOjQ2UE0gKzA1MzAsIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiA+
Cj4gPiBbLi4uXQo+ID4KPiA+Pj4+ICsgIGlmIChpc19jZXJ0X3JlbW92ZWRfZnJvbV9kYiAoY2Vy
dCkgPT0gZmFsc2UpCj4gPj4+PiArICAgIGVyciA9IGdydWJfZXJyb3IgKEdSVUJfRVJSX0VPRiwK
PiA+Pj4+ICsgICAgICAgICAgICAgICAgICAgICAgIm5vdCBmb3VuZCBjZXJ0aWZpY2F0ZSB3aXRo
IENOOiVzIGluIHRoZSBkYiBsaXN0IiwgY2VydC0+c3ViamVjdCk7Cj4gPj4+Cj4gPj4+IEZpcnN0
IG9mIGFsbCwgSSBhbSBub3QgY29udmluY2VkIHRoZSBjZXJ0IHNob3VsZCBiZSByZW1vdmVkIGF1
dG9tYXRpY2FsbHkKPiA+Pj4gZnJvbSB0aGUgZGIuIEkgdGhpbmsgaXQgd291bGQgYmUgYmV0dGVy
IGlmIGl0IGlzIGRvY3VtZW50ZWQgaXQgc2hvdWxkIGJlCj4gPj4+IGRvbmUgbWFudWFsbHkuIEhv
d2V2ZXIsIGlmIHlvdSBjb252aW5jZSBtZSBpdCBzaG91bGQgYmUgZG9uZSBhdXRvbWF0aWNhbGx5
Cj4gPj4+IGhlcmUgdGhlbiBsYWNrIG9mIGNlcnQgaW4gdGhlIGRiIHNob3VsZCBub3QgdHJpZ2dl
ciBhbiBlcnJvci4uLgo+ID4+Cj4gPj4gSXQgaXMgbm90IGF1dG9tYXRpY2FsbHkgcmVtb3Zpbmcg
dGhlIGNlcnQgZnJvbSB0aGUgZGIgYnV0IGRvZXMgaXQgbWFudWFsbHkKPiA+PiB3aGVuIHVzZXIg
dHJ5IHRvIHJlbW92ZSBkaXN0cnVzdGVkIGNlcnQgdmlhIGFwcGVuZF9ybV9kYnhfY2VydCBjb21t
YW5kLgo+ID4KPiA+IFNvLCBJIG1lYW4gaXQgc2hvdWxkIG5vdCBoYXBwZW4gdGhlbi4uLgo+Cj4g
VGhlIHJlbW92YWwgb2YgY2VydGlmaWNhdGUgaGVyZSBpcyBub3QgcGVyc2lzdCBhY2Nyb3NzIHRo
ZSBib290cywgaXQgaXMgb25seSBmb3IgdGhlIGN1cnJlbnQgYm9vdC4KCkFoaGguLi4gT0suLi4g
WW91IGNhbiBpZ25vcmUgbXkgY29tbWVudCB0aGVuLiBUaG91Z2ggSSB0aGluayBpdCBtZWFucwpj
b21tZW50cyBhbmQvb3IgY29kZSBzaG91bGQgYmUgbW9yZSBjbGVhciBhYm91dCBpdC4uLgoKPiBB
bHNvLCB0aGlzIGNvbW1hbmQgYWNjZXB0cyBvbmx5IHNpZ25lZCBjZXJ0aWZpY2F0ZXMgd2hlbiBz
ZWN1cmUgYm9vdCBpcyBzZXQgdG8gZW5hYmxlZC4KPgo+IEkgZG8gbm90IHVuZGVyc3RhbmQg4oCc
YXV0b21hdGljIiBhbmQg4oCcbWFudWFs4oCdIGZyb20geW91ciBwcmV2aW91cyBjb21tZW50cy4K
PiBDb3VsZCB5b3UgcGxlYXNlIGVsYWJhcmF0ZSBpdC4KCldoZW4gSSBzYXkgImF1dG9tYXRpYyIg
SSBtZWFuIGhlcmUgdGhlIGNvbW1hbmQgYXQgb25jZSBpbnNlcnRzIGEgZ2l2ZW4KY2VydCBpbnRv
IGRieCBhbmQgcmVtb3ZlcyBpdCBmcm9tIHRoZSBkYi4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
