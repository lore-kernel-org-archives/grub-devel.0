Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88244C5321E
	for <grub-devel@archiver.kernel.org>; Mon, 26 Aug 2024 14:38:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1siaqi-0003Xd-Lq; Mon, 26 Aug 2024 10:37:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1siaqg-0003W2-Oc
 for grub-devel@gnu.org; Mon, 26 Aug 2024 10:37:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1siaqf-0004sE-0z
 for grub-devel@gnu.org; Mon, 26 Aug 2024 10:37:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51550 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2240608AbkHZOhe (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 26 Aug 2024 16:37:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 26 Aug 2024 16:37:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 00/25] Automatic Disk Unlock with TPM2
Message-ID: <20240826143733.ttgond4rbcvjks53@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTg6NDNQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gR0lUIHJlcG8gZm9yIHYxODogaHR0cHM6Ly9naXRodWIuY29tL2xj
cC9ncnViMi90cmVlL3RwbTItdW5sb2NrLXYxOAo+Cj4gVGhpcyBwYXRjaCBzZXJpZXMgaXMgYmFz
ZWQgb24gIkF1dG9tYXRpYyBUUE0gRGlzayBVbmxvY2siKCoxKSBwb3N0ZWQgYnkKPiBIZXJuYW4g
R2F0dGEgdG8gaW50cm9kdWNlIHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1ld29yayBhbmQgVFBNMiBz
dGFjawo+IHRvIEdSVUIyLCBhbmQgdGhpcyBjb3VsZCBiZSBhIHVzZWZ1bCBmZWF0dXJlIGZvciB0
aGUgc3lzdGVtcyB0bwo+IGltcGxlbWVudCBmdWxsIGRpc2sgZW5jcnlwdGlvbi4KPgo+IFRvIHN1
cHBvcnQgVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQoKjIpLCBwYXRjaCAxfjYsOC0xMCBhcmUgZ3Jh
YmJlZCBmcm9tCj4gRGFuaWVsIEF4dGVucydzICJhcHBlbmRlZCBzaWduYXR1cmUgc2VjdXJlIGJv
b3Qgc3VwcG9ydCIgKCozKSB0byBpbXBvcnQKPiBsaWJ0YXNuMSBpbnRvIGdydWIyLiBCZXNpZGVz
LCB0aGUgbGlidGFzbjEgdmVyc2lvbiBpcyB1cGdyYWRlZCB0bwo+IDQuMTkuMCBpbnN0ZWFkIG9m
IDQuMTYuMCBpbiB0aGUgb3JpZ2luYWwgcGF0Y2guCj4KPiBQYXRjaCA3IGZpeGVzIGEgcG90ZW50
aWFsIGJ1ZmZlciBvdmVycnVuIGluIGxpYnRhc24xLgo+IChodHRwczovL2dpdGxhYi5jb20vZ251
dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5KQo+Cj4gUGF0Y2ggMTEgYWRkcyB0aGUgZG9jdW1lbnQg
Zm9yIGxpYnRhc24xIGFuZCB0aGUgc3RlcHMgdG8gdXBncmFkZSB0aGUKPiBsaWJyYXJ5Lgo+Cj4g
UGF0Y2ggMTJ+MTggYXJlIGJhc2VkIG9uIEhlcm5hbiBHYXR0YSdzIHBhdGNoZXMgd2l0aCB0aGUg
Zm9sbG93LXVwIGZpeGVzCj4gYW5kIGltcHJvdmVtZW50czoKPiAtIENvbnZlcnRpbmcgOCBzcGFj
ZXMgaW50byAxIHRhYgo+IC0gTWVyZ2luZyB0aGUgbWlub3IgYnVpbGQgZml4IGZyb20gTWljaGFl
bCBDaGFuZwo+ICAgLSBSZXBsYWNpbmcgImx1IiB3aXRoICJQUkl1R1JVQl9TSVpFIiBmb3IgZ3J1
Yl9kcHJpbnRmCj4gICAtIEFkZGluZyAiZW5hYmxlID0gZWZpIiB0byB0aGUgdHBtMiBtb2R1bGUg
aW4gZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gLSBSZWJhc2luZyAiY3J5cHRvZGlzazog
U3VwcG9ydCBrZXkgcHJvdGVjdG9ycyIgdG8gdGhlIGdpdCBtYXN0ZXIKPiAtIFJlbW92aW5nIHRo
ZSBtZWFzdXJlbWVudCBvbiB0aGUgc2VhbGVkIGtleQo+ICAgLSBCYXNlZCBvbiB0aGUgcGF0Y2gg
ZnJvbSBPbGFmIEtpcmNoIDxPS2lyQHN1c2UuY29tPgo+IC0gQWRqdXN0aW5nIHRoZSBpbnB1dCBw
YXJhbWV0ZXJzIG9mIFRQTTJfRXZpY3RDb250cm9sIHRvIG1hdGNoIHRoZSBvcmRlcgo+ICAgaW4g
IlRDRyBUUE0yIFBhcnQzIENvbW1hbmRzIgo+IC0gRGVjbGFyaW5nIHRoZSBpbnB1dCBhcmd1bWVu
dHMgb2YgVFBNMiBmdW5jdGlvbnMgYXMgY29uc3QKPiAtIFJlc2VuZGluZyBUUE0yIGNvbW1hbmRz
IG9uIFRQTV9SQ19SRVRSWQo+IC0gQWRkaW5nIGNoZWNrcyBmb3IgdGhlIHBhcmFtZXRlcnMgb2Yg
VFBNMiBjb21tYW5kcwo+IC0gUGFja2luZyB0aGUgbWlzc2luZyBhdXRob3JpemF0aW9uIGNvbW1h
bmQgZm9yIFRQTTJfUENSX1JlYWQKPiAtIFR3ZWFraW5nIHRoZSBUUE0yIGNvbW1hbmQgZnVuY3Rp
b25zIHRvIGFsbG93IHNvbWUgcGFyYW1ldGVycyB0byBiZQo+ICAgTlVMTCBzbyB0aGF0IHdlIGRv
bid0IGhhdmUgdG8gZGVjbGFyZSBlbXB0eSB2YXJpYWJsZXMKPiAtIFVzaW5nIGdydWJfY3B1X3Rv
X2JlKigpIGluIHRoZSBUUE0yIHN0YWNrIGluc3RlYWQgb2YgZ3J1Yl9zd2FwX2J5dGVzKigpCj4g
ICB3aGljaCBtYXkgY2F1c2UgcHJvYmxlbXMgaW4gYmlnLWluZGlhbiBtYWNoaW5lcwo+IC0gQ2hh
bmdpbmcgdGhlIHNob3J0IG5hbWUgb2YgIi0tcHJvdGVjdG9yIiBvZiAiY3J5cHRvbW91bnQiIGZy
b20gIi1rIiB0bwo+ICAgIi1QIiB0byBhdm9pZCB0aGUgY29uZmxpY3Qgd2l0aCAiLS1rZXktZmls
ZSIKPiAtIFN1cHBvcnRpbmcgVFBNIDIuMCBLZXkgRmlsZSBGb3JtYXQgYmVzaWRlcyB0aGUgcmF3
IHNlYWxlZCBrZXkKPiAtIEFkZGluZyB0aGUgZXh0ZXJuYWwgbGlidGFzbjEgZGVwZW5kZW5jeSB0
byBncnViLXByb3RlY3QgdG8gd3JpdGUgdGhlCj4gICBUUE0gMi4wIEtleSBmaWxlcwo+IC0gRXh0
ZW5kaW5nIHRoZSBUUE0yIFRTUyBzdGFjayB0byBzdXBwb3J0IGF1dGhvcml6ZWQgcG9saWN5Cj4K
PiBQYXRjaCAxOSBpbXBsZW1lbnRzIHRoZSBhdXRob3JpemVkIHBvbGljeSBzdXBwb3J0Lgo+Cj4g
UGF0Y2ggMjAgaW1wbGVtZW50cyB0aGUgbWlzc2luZyBOViBpbmRleCBtb2RlLiAoVGhhbmtzIHRv
IFBhdHJpY2sgQ29scCkKPgo+IFBhdGNoIDIxIGltcHJvdmVzIHRoZSAnY3J5cHRvbW91bnQnIGNv
bW1hbmQgdG8gZmFsbCBiYWNrIHRvIHRoZQo+IHBhc3NwaHJhc2UgbW9kZSB3aGVuIHRoZSBrZXkg
cHJvdGVjdG9yIGZhaWxzIHRvIHVubG9jayB0aGUgZW5jcnlwdGVkCj4gcGFydGl0aW9uLiAoQW5v
dGhlciBwYXRjaCBmcm9tIFBhdHJpY2sgQ29scCkKPgo+IFBhdGNoIDIyIGFuZCAyMyBmaXggdGhl
IHBvdGVudGlhbCBzZWN1cml0eSBpc3N1ZXMgc3BvdHRlZCBieSBGYWJpYW4gVm9ndC4KPgo+IFBh
dGNoIDI0IGFuZCAyNSBpbXBsZW1lbnQgdGhlIFRQTTIga2V5IHVuc2VhbGluZyB0ZXN0Y2FzZXMu
CgpJdCBzZWVtcyB0byBtZSB0aGlzIHBhdGNoIHNldCBtaXNzZXMgdXNhZ2UgZG9jdW1lbnRhdGlv
biB3aXRoIGV4YW1wbGVzLgpDb3VsZCB5b3UgYWRkIGl0IHRvIHRoZSBkb2NzL2dydWIudGV4aT8K
CkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
