Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F40FC41535
	for <grub-devel@archiver.kernel.org>; Fri, 22 Dec 2023 14:23:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGgQq-0006B2-Jy; Fri, 22 Dec 2023 09:23:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rGgQo-0006AG-Pz
 for grub-devel@gnu.org; Fri, 22 Dec 2023 09:23:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rGgQn-0000nb-9f
 for grub-devel@gnu.org; Fri, 22 Dec 2023 09:23:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37804 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2208988AbjLVOXO (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 22 Dec 2023 15:23:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 22 Dec 2023 15:23:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>, Olaf Hering <olaf@aepfle.de>,
 The development of GNU GRUB <grub-devel@gnu.org>, mate.kukri@canonical.com
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
Message-ID: <20231222142313.hpjid4cgdupmxazi@tomti.i.net-space.pl>
References: <ZYPmj-z84DpRk7OQ@dj3ntoo> <20231221101224.61f9121f.olaf@aepfle.de>
 <CA+bRGFrTfMU9mi6oo4rob5AEsPszY8zta01R=ZqeQRN=t=waNw@mail.gmail.com>
 <20231221115049.62388c0b.olaf@aepfle.de>
 <CA+bRGFqF2M_W0D17DgaDDeVr_c1Utp49=LfiigspopcSXa79sw@mail.gmail.com>
 <ZYUwoR5PHYCiKBuy@dj3ntoo>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZYUwoR5PHYCiKBuy@dj3ntoo>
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

T24gRnJpLCBEZWMgMjIsIDIwMjMgYXQgMTI6NDU6NTNBTSAtMDYwMCwgT3NrYXJpIFBpcmhvbmVu
IHdyb3RlOgo+IE9uIFRodSwgRGVjIDIxLCAyMDIzIGF0IDAzOjA3OjE2IC0wODAwLCBPbGl2ZXIg
U3RlZmZlbiB3cm90ZToKPiA+IFF1b3RpbmcgT2xhZiBIZXJpbmcgKDIwMjMtMTItMjEgMTE6NTA6
NDkpCj4gPiA+IFRodSwgMjEgRGVjIDIwMjMgMDI6NDI6NDYgLTA4MDAgT2xpdmVyIFN0ZWZmZW4g
PG9zdGVmZmVuQHJlZGhhdC5jb20+Ogo+ID4gPgo+ID4gPiA+IEFsdGhvdWdoIGl0cyBuYW1lIHN1
Z2dlc3RzIHRoYXQgaXQgaXMgYSBnZW5lcmF0ZWQgZmlsZSAoLmxzdCBlbmRpbmchKSwKPiA+ID4g
PiBleHRyYV9kZXBzLmxzdCBpcyBhY3R1YWxseSB0cmFja2VkIGluIGdpdCBhbmQgaXMgbm90IGdl
bmVyYXRlZCBieSB0aGUKPiA+ID4gPiBidWlsZCBzeXN0ZW0uCj4gPiA+Cj4gPiA+IEkgdGhpbmsg
YSBzaW1wbGUgImVjaG8gJ2NvbnRlbnQnID4gZXh0cmFfZGVwcy5sc3QiIGluIGEgTWFrZWZpbGUg
d291bGQgZG8uCj4gPiA+Cj4gPiBJIGFtIGZpbmUgd2l0aCBnZXR0aW5nIHJpZCBvZiB0aGlzIGZp
bGUuIE15IGludGVudGlvbiB3YXMgdG8gdHJhY2sgdGhlCj4gPiBtb2R1bGUgZGVwZW5kZW5jaWVz
IGluIGFuIG9idml1b3MgcGxhY2UgYW5kIG5vdCBsb3NlIGl0IGluIG9uZSBvZiB0aGUKPiA+IGVu
ZGxlc3MgTWFrZWZpbGVzLgo+Cj4gSSB3b25kZXIgaWYgYWRkaW5nIG1hY2hpbmVyeSB3aGljaCBh
bGxvd3MgeW91IHRvIGV4cGxpY2l0bHkgZGVjbGFyZQo+IG1vZHVsZSBkZXBlbmRlbmNpZXMgaW4g
TWFrZWZpbGUuY29yZS5kZWYgd291bGQgYmUgdGhlIGJlc3QgbW92ZSBnb2luZwo+IGZvcndhcmQu
CgpJIGFtIG5vdCBjb252aW5jZWQgdGhpcyBwb3RlbnRpYWwgbWFjaGluZXJ5IHdpbGwgYmUgdXNl
ZCBvZnRlbiBidXQgaWYKc29tZWJvZHkgaXMgd2lsbGluZyB0byBtYWtlIGl0IEkgYW0gT0sgd2l0
aCByZXZpZXdpbmcgcGF0Y2hlcy4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
