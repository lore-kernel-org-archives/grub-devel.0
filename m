Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 806AFC7EE30
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 12:17:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUP4D-0007LW-P0; Wed, 25 Jun 2025 08:17:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uUP4A-0007L4-Qx
 for grub-devel@gnu.org; Wed, 25 Jun 2025 08:17:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uUP48-0006eh-9A
 for grub-devel@gnu.org; Wed, 25 Jun 2025 08:17:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46158 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1083290AblFYMRV (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Jun 2025 14:17:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Jun 2025 14:17:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leo Sandoval <lsandova@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] Create a Containerfiles with required grub packages
 for development
Message-ID: <20250625121719.v2ep43kv4p7qm4jp@tomti.i.net-space.pl>
References: <20250624193224.3382880-1-lsandova@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250624193224.3382880-1-lsandova@redhat.com>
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

T24gVHVlLCBKdW4gMjQsIDIwMjUgYXQgMDE6MzI6MjRQTSAtMDYwMCwgTGVvIFNhbmRvdmFsIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IENvbnRhaW5lcnMgYnJpbmcgdGhlIGFiaWxpdHkgdG8gaGF2
ZSByZWFkeS10by11c2UgZW52aXJvbm1lbnRzIGFuZCBpbgo+IHRoaXMgY2FzZSBjb21wbGV0ZSBG
ZWRvcmEgYW5kIERlYmlhbiBjb250YWluZXIgZmlsZXMgYXJlIGRlc2NyaWJlZAo+IGNvbnRhaW5p
bmcgYWxsIHJlcXVpcmVkIHBhY2thZ2VzIGZvciBidWlsZGluZyBhbmQgdGVzdGluZyBncnViMi4K
ClRoZSBwcm9qZWN0IG5hbWUgaXMgR1JVQiBub3QgZ3J1YiwgZ3J1YjIgb3Igd2hhdCBub3QuLi4K
Cj4gT25jZSB1c2VycyBtYW51YWxseSBidWlsZCBpdCwgdGhleSBjYW4gcnVuIHRoZSBkZXNpcmVk
IGNvbnRhaW5lciwganVtcAo+IGludG8gYSBzZXR1cCByZWFkeSBmb3IgZGV2ZWxvcG1lbnQuIE9u
IHRoZSBvdGhlciBoYW5kLCBpZiB1c2Vycwo+IHByZWZlciB0byB1c2UgYmFyZSBtZXRhbCBpbnN0
ZWFkIG9mIGEgY29udGFpbmVyaXplZCBlbnZpcm9ubWVudCwgaXQgaXMKPiBzdGlsbCB1c2VmdWwg
dG8gaGF2ZSBhIGZpbGUgZXhwbGljaXRseSBpbmRpY2F0aW5nIHRoZSByZXF1aXJlZCBwYWNrYWdl
cy4KClRoZSBwYWNrYWdlcyBsaXN0IHNob3VsZCBiZSBkb2N1bWVudGVkIGluIHRoZSBJTlNUQUxM
IGZpbGUuIFRoZQpjb250YWluZXJzIGZpbGVzIHNob3VsZCBiZSBpbiBzeW5jIHdpdGggdGhhdCBm
aWxlLiBNYXliZSBldmVuIHRoaXMKc2hvdWxkIGJlIG1lbnRpb25lZCBpbiB0aGUgSU5TVEFMTCBh
bmQgY29udGFpbmVyIGZpbGVzLiBXZSBzaG91bGQgbm90CnRyZWF0IGNvbnRhaW5lciBmaWxlcyBh
cyBhIGRvY3VtZW50YXRpb24uLi4KCj4gU2lnbmVkLW9mZi1ieTogTGVvIFNhbmRvdmFsIDxsc2Fu
ZG92YUByZWRoYXQuY29tPgo+IC0tLQo+ICBJTlNUQUxMICAgICAgICAgICAgICAgICAgICAgICAg
fCAzOSArKysrKysrKysrKysrKysrKysrKysrKwo+ICBjb250YWluZXIvQ29udGFpbmVyZmlsZS5k
ZWJpYW4gfCA1NiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgY29udGFpbmVy
L0NvbnRhaW5lcmZpbGUuZmVkb3JhIHwgNTcgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKwo+ICAzIGZpbGVzIGNoYW5nZWQsIDE1MiBpbnNlcnRpb25zKCspCj4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBjb250YWluZXIvQ29udGFpbmVyZmlsZS5kZWJpYW4KPiAgY3JlYXRlIG1vZGUgMTAw
NjQ0IGNvbnRhaW5lci9Db250YWluZXJmaWxlLmZlZG9yYQo+Cj4gZGlmZiAtLWdpdCBhL0lOU1RB
TEwgYi9JTlNUQUxMCj4gaW5kZXggNzI0NTg0YzU3NS4uOGFhZWU3ZjdmNiAxMDA2NDQKPiAtLS0g
YS9JTlNUQUxMCj4gKysrIGIvSU5TVEFMTAo+IEBAIC0zNTQsMyArMzU0LDQyIEBAIG9wZXJhdGVz
Lgo+ICBgLS12ZXJzaW9uJwo+ICAgICAgIFByaW50IHRoZSB2ZXJzaW9uIG9mIEF1dG9jb25mIHVz
ZWQgdG8gZ2VuZXJhdGUgdGhlIGBjb25maWd1cmUnCj4gICAgICAgc2NyaXB0LCBhbmQgZXhpdC4K
PiArCj4gK0NvbnRhaW5lcgo+ICs9PT09PT09PT09Cj4gKwo+ICtDb250YWluZXJzIGJyaW5nIHRo
ZSBhYmlsaXR5IHRvIGhhdmUgcmVhZHktdG8tdXNlIGVudmlyb25tZW50cyBpc29sYXRlZCBjb21w
bGV0ZWx5Cj4gK2Zyb20gdGhlIGJ1aWxkIGVudmlyb25tZW50LiBVbmRlciB0aGUgJ2NvbnRhaW5l
cicgZm9sZGVyLCB0aGVyZSBhcmUgY29udGFpbmVyIGZpbGVzCj4gKyhDb250YWluZXJmaWxlLiop
IHdoaWNoIGRlc2NyaWJlIGltYWdlcyByZWFkeSBmb3IgYnVpbGRpbmcgYW5kIHRlc3RpbmcgZ3J1
YjIuCj4gKwo+ICtPbmNlIHVzZXJzIG1hbnVhbGx5IGJ1aWxkIGl0IChzZWUgbmV4dCBzZWN0aW9u
KSwgdGhleSBjYW4gcnVuIHRoZSBkZXNpcmVkIGNvbnRhaW5lciwganVtcAo+ICtpbnRvIGEgc2V0
dXAgcmVhZHkgZm9yIGRldmVsb3BtZW50LiBPbiB0aGUgb3RoZXIgaGFuZCwgaWYgdXNlcnMgcHJl
ZmVyIHRvIHVzZSBiYXJlIG1ldGFsCj4gK2luc3RlYWQgb2YgYSBjb250YWluZXJpemVkIGVudmly
b25tZW50LCBpdCBpcyBzdGlsbCB1c2VmdWwgdG8gaGF2ZSBhIGZpbGUgZXhwbGljaXRseQo+ICtp
bmRpY2F0aW5nIHRoZSByZXF1aXJlZCBwYWNrYWdlcy4KCkkgd291bGQgZHJvcCB0aGlzIHBhcmFn
cmFwaC4KCj4gK0NvbnRhaW5lciB1c2FnZQo+ICs9PT09PT09PT09PT09PT09Cj4gKwo+ICtBc3N1
bWluZyB5b3VyIGJ1aWxkIE9TIHN1cHBvcnQgY29udGFpbmVycywgZS5nLiBhbGwgTGludXggZGlz
dHJvcywgaW5zdGFsbCAncG9kbWFuJyBvbgo+ICt5b3VyIGZhdm9yaXRlIGRpc3RybyB0aGVuIGJ1
aWxkIGEgc3BlY2lmaWMgaW1hZ2Ugd2l0aAo+ICsKPiArICAkIHBvZG1hbiBidWlsZCAtdCBmZWRv
cmEtZ3J1YiAtZiBDb250YWluZXJmaWxlLmZlZG9yYSAuCj4gKwo+ICtvciBpbiBjYXNlIHlvdSBw
cmVmZXIgRGViaWFuCj4gKwo+ICsgICQgcG9kbWFuIGJ1aWxkIC10IGRlYmlhbi1ncnViIC1mIENv
bnRhaW5lcmZpbGUuZGViaWFuIC4KPiArCj4gK29uY2UgYnVpbHQsIHlvdSBjYW4gcnVuL2xhdW5j
aCBhbnkgb2YgdGhlIGFib3Zlbgo+ICsKPiArICAkIHBvZG1hbiBydW4gLWl0IGZlZG9yYS1ncnVi
CgpQbGVhc2UgYWRkIGEgbGlzdCBvZiBGZWRvcmEgcGFja2FnZXMgdG8gdGhlIElOU1RBTEwgZmls
ZSBpbiB0aGUgc2ltaWxhcgp3YXkgaG93IGl0IGlzIGRvbmUgZm9yIERlYmlhbi4gSSB1bmRlcnN0
YW5kIHRoZXkgYXJlIHZlcnkgc2ltaWxhciBidXQKQUZBSUNUIHRoZXJlIGFyZSBjb3VwbGUgb2Yg
ZGlmZmVyZW5jZXMuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
