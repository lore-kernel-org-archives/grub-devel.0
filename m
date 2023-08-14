Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 67905C001B0
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 14:05:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVYBq-0007UK-Q3; Mon, 14 Aug 2023 10:05:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qVYBo-0007U5-IS
 for grub-devel@gnu.org; Mon, 14 Aug 2023 10:05:00 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qVYBm-0000Ec-Im
 for grub-devel@gnu.org; Mon, 14 Aug 2023 10:05:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50034 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198091AbjHNOEt (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 14 Aug 2023 16:04:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 14 Aug 2023 16:04:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] commands/videoinfo: Prevent crash when run while video
 driver already active
Message-ID: <20230814140445.m2yieq77jsjiaqfg@tomti.i.net-space.pl>
References: <20230811213004.1646496-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230811213004.1646496-1-development@efficientek.com>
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

T24gRnJpLCBBdWcgMTEsIDIwMjMgYXQgMDQ6MzA6MDRQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIHZpZGVvaW5mbyBjb21tYW5kIHdpbGwgaW5pdGlhbGl6ZSBhbGwgbm9uLWFj
dGl2ZSB2aWRlbyBhZGFwdGVycy4gVmlkZW8KPiBkcml2ZXJzIHRlbmQgdG8gemVybyBvdXQgdGhl
IGdsb2JhbCBmcmFtZWJ1ZmZlciBvYmplY3Qgb24gaW5pdGlhbGl6YXRpb24uCj4gVGhpcyBpcyBu
b3QgYSBwcm9ibGVtIHdoZW4gdGhlcmUgaXMgbm8gYWN0aXZlIHZpZGVvIGFkYXB0ZXIuIEhvd2V2
ZXIsIHdoZW4KPiB0aGVyZSBpcywgdGhlbiBvdXRwdXR0aW5nIHRvIHRoZSB2aWRlbyBhZGFwdGVy
IHdpbGwgY2F1c2UgYSBjcmFzaCBiZWNhdXNlCj4gbWV0aG9kcyBpbiB0aGUgZnJhbWVidWZmZXIg
b2JqZWN0IGFyZSByZWluaXRpYWxpemVkLiBGb3IgZXhhbXBsZSwgdGhpcwo+IGNvbWFuZCBzZXF1
ZW5jZSB3aWxsIGNhdXNlIGEgY3Jhc2guCj4KPiAgIHRlcm1pbmFsX291dHB1dCAtLWFwcGVuZCBn
Znh0ZXJtOyB2aWRlb2luZm8KPgo+IFdoZW4gcnVubmluZyBpbiBhIFFFTVUgaGVhZGxlc3Mgd2l0
aCBHUlVCIGJ1aWx0IGZvciB0aGUgeDg2XzY0LWVmaSB0YXJnZXQsCj4gdGhlIGZpcnN0IGNvbW1h
bmQgaW5pdGlhbGl6ZXMgdGhlIEJvY2hzIHZpZGVvIGFkYXB0ZXIsIHdoaWNoLCBhbW9uZwo+IG90
aGVyIHRoaW5ncywgc2V0cyB0aGUgc2V0X3BhZ2UoKSBtZW1iZXIgZnVuY3Rpb24uIFRoZW4gd2hl
biB2aWRlb2luZm8gaXMKPiBydW4sIGFsbCBub24tQm9jaHMgdmlkZW8gYWRhcHRlcnMgd2lsbCBi
ZSBpbml0aWFsaXplZCwgZWFjaCBvbmUgd2lwaW5nCj4gdGhlIGZyYW1lYnVmZmVyIGFuZCB0aHVz
IHNldHRpbmcgc2V0X3BhZ2UgdG8gTlVMTC4gU29vbiBhZnRlciB0aGUgdmlkZW9pbmZvCj4gY29t
bWFuZCBmaW5pc2hlcyB0aGVyZSB3aWxsIGJlIGEgY2FsbCB0byBncnViX3JlZnJlc2goKSwgd2hp
Y2ggd2lsbAo+IHVsdGltYXRlbHkgY2FsbCB0aGUgZnJhbWVidWZmZXIncyBzZXRfcGFnZSB3aGlj
aCB3aWxsIGJlIE5VTEwgYW5kIGNhdXNlCj4gYSBjcmFzaCB3aGVuIGNhbGxlZC4KPgo+IFNpZ25l
ZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+CgpS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
