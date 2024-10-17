Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD7E5D3C526
	for <grub-devel@archiver.kernel.org>; Thu, 17 Oct 2024 18:05:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1UsN-0005S6-4A; Thu, 17 Oct 2024 14:05:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t1UsL-0005Ri-MB
 for grub-devel@gnu.org; Thu, 17 Oct 2024 14:05:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t1UsK-0005Ia-3M
 for grub-devel@gnu.org; Thu, 17 Oct 2024 14:05:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51456 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2173048AbkJQSFY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Oct 2024 20:05:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Oct 2024 20:05:23 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
Message-ID: <20241017180523.wba3e2s62ebcggvk@tomti.i.net-space.pl>
References: <20240906091125.11570-1-glin@suse.com>
 <20241003155841.yrduydixi3j7gfpf@tomti.i.net-space.pl>
 <afwzooqkai2dhfnrg2bongx45az5lulxedkbnfixz4h47am267@i4b7gg5qav32>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <afwzooqkai2dhfnrg2bongx45az5lulxedkbnfixz4h47am267@i4b7gg5qav32>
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

T24gRnJpLCBPY3QgMDQsIDIwMjQgYXQgMDI6MjE6MzVQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gT24gVGh1LCBPY3QgMDMsIDIwMjQgYXQgMDU6NTg6NDFQTSArMDIw
MCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gT24gRnJpLCBTZXAgMDYsIDIwMjQgYXQgMDU6MTA6
NTJQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiA+IEdJVCByZXBv
IGZvciB2MTk6IGh0dHBzOi8vZ2l0aHViLmNvbS9sY3AvZ3J1YjIvdHJlZS90cG0yLXVubG9jay12
MTkKPiA+ID4KPiA+ID4gVGhpcyBwYXRjaCBzZXJpZXMgaXMgYmFzZWQgb24gIkF1dG9tYXRpYyBU
UE0gRGlzayBVbmxvY2siKCoxKSBwb3N0ZWQgYnkKPiA+ID4gSGVybmFuIEdhdHRhIHRvIGludHJv
ZHVjZSB0aGUga2V5IHByb3RlY3RvciBmcmFtZXdvcmsgYW5kIFRQTTIgc3RhY2sKPiA+ID4gdG8g
R1JVQjIsIGFuZCB0aGlzIGNvdWxkIGJlIGEgdXNlZnVsIGZlYXR1cmUgZm9yIHRoZSBzeXN0ZW1z
IHRvCj4gPiA+IGltcGxlbWVudCBmdWxsIGRpc2sgZW5jcnlwdGlvbi4KPiA+ID4KPiA+ID4gVG8g
c3VwcG9ydCBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCgqMiksIHBhdGNoIDF+Nyw5LTE2IGFyZSBn
cmFiYmVkIGZyb20KPiA+ID4gRGFuaWVsIEF4dGVucydzICJhcHBlbmRlZCBzaWduYXR1cmUgc2Vj
dXJlIGJvb3Qgc3VwcG9ydCIgKCozKSB0byBpbXBvcnQKPiA+ID4gbGlidGFzbjEgaW50byBncnVi
Mi4gQmVzaWRlcywgdGhlIGxpYnRhc24xIHZlcnNpb24gaXMgdXBncmFkZWQgdG8KPiA+ID4gNC4x
OS4wIGluc3RlYWQgb2YgNC4xNi4wIGluIHRoZSBvcmlnaW5hbCBwYXRjaC4KPiA+Cj4gPiBJIHRy
aWVkIHRvIGJ1aWxkIHRoaXMgcGF0Y2ggc2V0IGFuZCBnb3QgdGhpcyBlcnJvcnM6Cj4gPgo+ID4g
ICAuL2NvbmZpZ3VyZSAtLXRhcmdldD1pMzg2IC0td2l0aC1wbGF0Zm9ybT1wYyAuLi4KPiA+ICAg
bWFrZQo+ID4gICAuLi4KPiA+ICAgdGVzdHMvYXNuMS90ZXN0cy9UZXN0X292ZXJmbG93LmM6IElu
IGZ1bmN0aW9uIOKAmHRlc3Rfb3ZlcmZsb3figJk6Cj4gPiAgIHRlc3RzL2FzbjEvdGVzdHMvVGVz
dF9vdmVyZmxvdy5jOjQ4OjUwOiBlcnJvcjogbGVmdCBzaGlmdCBvZiBuZWdhdGl2ZSB2YWx1ZSBb
LVdlcnJvcj1zaGlmdC1uZWdhdGl2ZS12YWx1ZV0KPiA+ICAgICAgICAgIHVuc2lnbmVkIGxvbmcg
bnVtID0gKChsb25nKSBHUlVCX1VJTlRfTUFYKSA8PCAyOwo+ID4gICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIF5+Cj4gPiAgIGNjMTogYWxsIHdhcm5p
bmdzIGJlaW5nIHRyZWF0ZWQgYXMgZXJyb3JzCj4gPgo+ID4gTWF5IEkgYXNrIHlvdSB0byB0ZXN0
IDMyLWJpdCBidWlsZHMsIGUuZy4gYXMgYWJvdmUsIGJlZm9yZSBwb3N0aW5nIG5leHQKPiA+IHZl
cnNpb25zIG9mIHBhdGNoZXM/Cj4gPgo+IFNvcnJ5IGZvciB0aGF0LiBXaWxsIGRvIHRoZSAzMi1i
aXQgdGVzdCBidWlsZCBmb3IgdGhlIG5leHQgdmVyc2lvbi4KPgo+ID4gSSB3aWxsIHNlbmQgbW9y
ZSBjb21tZW50cyBpbiB0aGUgZm9sbG93aW5nIGRheXMuIEkgd2lsbCBkcm9wIHlvdSBhIGxpbmUK
PiA+IHdoZW4geW91IGNhbiByZXBvc3QgdGhlIHBhdGNoIHNldC4KPiA+Cj4gT2theS4KCkdvIGFo
ZWFkLi4uIEkgd2lsbCByZXZpZXcgdXBkYXRlZCBkb2N1bWVudGF0aW9uIGluIHYyMC4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
