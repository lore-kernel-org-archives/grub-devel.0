Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49110C2BBCA
	for <grub-devel@archiver.kernel.org>; Tue, 25 Jun 2024 14:02:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sM6jv-0003iI-Mb; Tue, 25 Jun 2024 10:01:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sM6ju-0003hz-MI
 for grub-devel@gnu.org; Tue, 25 Jun 2024 10:01:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sM6jt-0000Rd-8h
 for grub-devel@gnu.org; Tue, 25 Jun 2024 10:01:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44026 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2229231AbkFYOBk (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 25 Jun 2024 16:01:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 25 Jun 2024 16:01:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: Re: [PATCH v4 07/10] nx: set the nx compatible flag in EFI grub images
Message-ID: <20240625140139.lwvgwsxab5zw2wtw@tomti.i.net-space.pl>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
 <20240612155713.2195958-8-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612155713.2195958-8-mate.kukri@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDQ6NTc6MTBQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBGb3IgTlgsIHdlIG5lZWQgdGhlIGdydWIgYmluYXJ5IHRvIGFubm91bmNlIHRoYXQgaXQg
aXMgY29tcGF0aWJsZSB3aXRoCgpzL2dydWIvR1JVQi8KCj4gdGhlIE5YIGZlYXR1cmUuICBUaGlz
IGltcGxpZXMgdGhhdCB3aGVuIGxvYWRpbmcgdGhlIGV4ZWN1dGFibGUgZ3J1YgoKRGl0dG8uIE1h
eSBJIGFzayB5b3UgdG8gdXNlIGNvcnJlY3QgcHJvamVjdCBuYW1lPwoKPiBpbWFnZSwgc2V2ZXJh
bCBhdHRyaWJ1dGVzIGFyZSB0cnVlOgo+Cj4gLSB0aGUgYmluYXJ5IGRvZXNuJ3QgbmVlZCBhbiBl
eGVjdXRhYmxlIHN0YWNrCj4gLSB0aGUgYmluYXJ5IGRvZXNuJ3QgbmVlZCBzZWN0aW9ucyB0byBi
ZSBib3RoIGV4ZWN1dGFibGUgYW5kIHdyaXRhYmxlCj4gLSB0aGUgYmluYXJ5IGtub3dzIGhvdyB0
byB1c2UgdGhlIEVGSSBNZW1vcnkgQXR0cmlidXRlcyBwcm90b2NvbCBvbiBjb2RlCj4gICBpdCBp
cyBsb2FkaW5nLgo+Cj4gVGhpcyBwYXRjaAo+IC0gYWRkcyBhIGRlZmluaXRpb24gZm9yIHRoZSBQ
RSBETEwgQ2hhcmFjdGVyaXN0aWNzIGZsYWcgR1JVQl9QRTMyX05YX0NPTVBBVAo+IC0gY2hhbmdl
cyBncnViLW1raW1hZ2UgdG8gc2V0IHRoYXQgZmxhZy4KPgo+IE9yaWdpbmFsLUF1dGhvcjogUGV0
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IE1hdGUgS3Vrcmkg
PG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KCklmIHlvdSBmaXggbml0cyBtZW50aW9uZWQgYWJv
dmUgdGhlbiB5b3UgY2FuIGFkZApSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
