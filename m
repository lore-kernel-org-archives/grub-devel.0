Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13E6CC2BD09
	for <grub-devel@archiver.kernel.org>; Mon, 24 Jun 2024 15:58:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sLm4t-0005nF-9Y; Mon, 24 Jun 2024 11:57:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sLm4r-0005mn-Ly
 for grub-devel@gnu.org; Mon, 24 Jun 2024 11:57:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sLm4q-0005HC-92
 for grub-devel@gnu.org; Mon, 24 Jun 2024 11:57:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42496 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2232981AbkFXP5z (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Jun 2024 17:57:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Jun 2024 17:57:54 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: Re: [PATCH v4 03/10] modules: Don't allocate space for non-allocable
 sections.
Message-ID: <20240624155754.yhju532m6tdumv7s@tomti.i.net-space.pl>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
 <20240612155713.2195958-4-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612155713.2195958-4-mate.kukri@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDQ6NTc6MDZQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBGcm9tOiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Cj4KPiBDdXJyZW50bHkg
d2hlbiBsb2FkaW5nIGdydWIgbW9kdWxlcywgd2UgYWxsb2NhdGUgc3BhY2UgZm9yIGFsbCBzZWN0
aW9ucywKPiBpbmNsdWRpbmcgdGhvc2Ugd2l0aG91dCBTSEZfQUxMT0Mgc2V0LiAgV2UgdGhlbiBj
b3B5IHRoZSBzZWN0aW9ucyB0aGF0Cj4gL2RvLyBoYXZlIFNIRl9BTExPQyBzZXQgaW50byB0aGUg
YWxsb2NhdGVkIG1lbW9yeSwgbGVhdmluZyBzb21lIG9mIG91cgo+IGFsbG9jYXRpb24gdW50b3Vj
aGVkIGZvcmV2ZXIuICBBZGRpdGlvbmFsbHksIG9uIHBsYXRmb3JtcyB3aXRoIEdPVAo+IGZpeHVw
cyBhbmQgdHJhbXBvbGluZXMsIHdlIGN1cnJlbnRseSBjb21wdXRlIGFsaWdubWVudCByb3VuZC11
cHMgZm9yIHRoZQo+IHNlY3Rpb25zIGFuZCBzZWN0aW9ucyB3aXRoIHNoX3NpemUgPSAwLgo+Cj4g
VGhpcyBwYXRjaCByZW1vdmVzIHRoZSBleHRyYSBzcGFjZSBmcm9tIHRoZSBhbGxvY2F0aW9uIGNv
bXB1dGF0aW9uLCBhbmQKPiBtYWtlcyB0aGUgYWxsb2NhdGlvbiBjb21wdXRhdGlvbiBsb29wIHNr
aXAgZW1wdHkgc2VjdGlvbnMgYXMgdGhlIGxvYWRpbmcKPiBsb29wIGRvZXMuCj4KPiBTaWduZWQt
b2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Cj4gU2lnbmVkLW9mZi1ieTog
SmFuIFNldGplLUVpbGVycyA8amFuLnNldGplZWlsZXJzQG9yYWNsZS5jb20+Cj4gU2lnbmVkLW9m
Zi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgo+IFJldmlld2VkLUJ5
OiBWbGFkaW1pciBTZXJiaW5lbmtvCgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
