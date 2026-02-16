Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E13F7E81A44
	for <grub-devel@archiver.kernel.org>; Mon, 16 Feb 2026 16:56:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vs1t9-0001oU-6d; Mon, 16 Feb 2026 11:55:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vs1sN-0001G1-3D
 for grub-devel@gnu.org; Mon, 16 Feb 2026 11:55:17 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vs1sH-0001YU-4I
 for grub-devel@gnu.org; Mon, 16 Feb 2026 11:55:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35618 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1934082AbmBPQzC (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Feb 2026 17:55:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Feb 2026 17:54:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/3] grub-core/osdep/linux/ofpath.c: Update strstr() calls
Message-ID: <20260216165459.hfdtsrptfdx5kc2y@tomti.i.net-space.pl>
References: <cover.1771026876.git.nvinson234@gmail.com>
 <490edb8c04047df325b2667087f67bcb10592b1d.1771026876.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <490edb8c04047df325b2667087f67bcb10592b1d.1771026876.git.nvinson234@gmail.com>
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

T24gRnJpLCBGZWIgMTMsIDIwMjYgYXQgMDc6MTg6MzVQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IFdpdGggQzIzLCBzdHJzdHIoKSByZXR1cm5zIGEgJ2NvbnN0IGNoYXIgKicgaWYg
aXRzIGZpcnN0IGFncnVtZW50IGlzCj4gJ2NvbnN0IGNoYXIgKicsIGFuZCB0aGVzZSBjaGFuZ2Vz
IGFyZSBpbXBsZW1lbnRlZCBpbiBnbGliYy0yLjQzLgo+Cj4gQXMgYSByZXN1bHQsIHRoZSBmaXJz
dCBzdHJzdHIoKSBjYWxsIGluIGNoZWNrX3NhcygpIG5vdyByZXR1cm5zIGEgJ2NvbnN0Cj4gY2hh
ciAqJyBpbnN0ZWFkIG9mICdjaGFyIConIGJlY2F1c2Ugc3lzZnNfcGF0aCBpcyBhICdjb25zdCBj
aGFyIConLiBUaGlzCj4gdHJpZ2dlcnMgYSAiZGlzY2FyZHMgcXVhbGlmaWVycyIgd2FybmluZywg
dGhhdCBpcyBsYXRlciBwcm9tb3RlZCB0byBhbgo+IGVycm9yIGFuZCB1bHRpbWF0ZWx5IGNhdXNl
cyB0aGUgYnVpbGQgdG8gZmFpbC4KPgo+IFRvIGZpeCB0aGUgaXNzdWUsIHRoaXMgcGF0Y2ggY29u
dmVydHMgJ2VkJywgdGhlIHBvaW50ZXIgdGhhdCBzdG9yZXMKPiBzdHJzdHIoKSdzIHJldHVybiB2
YWx1ZSwgdG8gYSAnY29uc3QgY2hhciAqJy4gUmVtb3ZlcyB0aGUgeHN0cmR1cCgpCj4gY2FsbCBh
bmQgY2xlYW5zIHVwIHRoZSByZXN0IG9mIHRoZSBmdW5jdGlvbiBieSB1cGRhdGluZyB0aGUgKnBy
aW50ZigpCj4gY2FsbHMgYW5kIHVzaW5nIHBvaW50ZXIgYXJ0aGltZXRpYyB0byBjb21wdXRlIGxl
bmd0aHMgaW5zdGVhZCBvZgo+IHN0cmxlbigpLgo+Cj4gU2lnbmVkLW9mZi1ieTogTmljaG9sYXMg
Vmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL29zZGVwL2xp
bnV4L29mcGF0aC5jIHwgMjUgKysrKysrKysrKysrLS0tLS0tLS0tLS0tLQo+ICAxIGZpbGUgY2hh
bmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgMTMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29m
cGF0aC5jCj4gaW5kZXggMjRhNGQ1YzhkLi44ZGQzMTE2NTEgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1j
b3JlL29zZGVwL2xpbnV4L29mcGF0aC5jCj4gKysrIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29m
cGF0aC5jCj4gQEAgLTQ4OCw4ICs0ODgsMTEgQEAgY2hlY2tfaGJhX2lkZW50aWZpZXJzIChjb25z
dCBjaGFyICpzeXNmc19wYXRoLCBpbnQgKnZlbmRvciwgaW50ICpkZXZpY2VfaWQpCj4gIHN0YXRp
YyB2b2lkCj4gIGNoZWNrX3NhcyAoY29uc3QgY2hhciAqc3lzZnNfcGF0aCwgaW50ICp0Z3QsIHVu
c2lnbmVkIGxvbmcgaW50ICpzYXNfYWRkcmVzcykKPiAgewo+IC0gIGNoYXIgKmVkID0gc3Ryc3Ry
IChzeXNmc19wYXRoLCAiZW5kX2RldmljZSIpOwo+IC0gIGNoYXIgKnAsICpxLCAqcGF0aDsKPiAr
ICBjb25zdCBjaGFyICplZCA9IHN0cnN0ciAoc3lzZnNfcGF0aCwgImVuZF9kZXZpY2UiKTsKPiAr
ICBpbnQgcF9sZW47Cj4gKyAgaW50IGVkX2xlbjsKPiArICBjb25zdCBjaGFyICpxOwo+ICsgIGNo
YXIgKnBhdGg7Cj4gICAgY2hhciBwaHlbMjFdOwo+ICAgIGludCBmZDsKPiAgICBzaXplX3QgcGF0
aF9zaXplOwo+IEBAIC00OTgsMjAgKzUwMSwxNiBAQCBjaGVja19zYXMgKGNvbnN0IGNoYXIgKnN5
c2ZzX3BhdGgsIGludCAqdGd0LCB1bnNpZ25lZCBsb25nIGludCAqc2FzX2FkZHJlc3MpCj4gICAg
ICByZXR1cm47Cj4KPiAgICAvKiBTQVMgZGV2aWNlcyBhcmUgaWRlbnRpZmllZCB1c2luZyBkaXNr
QCRQSFlfSUQgKi8KPiAtICBwID0geHN0cmR1cCAoc3lzZnNfcGF0aCk7Cj4gLSAgZWQgPSBzdHJz
dHIocCwgImVuZF9kZXZpY2UiKTsKPiAtICBpZiAoIWVkKQo+IC0gICAgcmV0dXJuOwo+IC0KPiAg
ICBxID0gZWQ7CgpZb3UgYmxpbmRseSBhc3N1bWUgdGhlICJlZCIgaXMgbm90IE5VTEwgaGVyZS4g
SXQgaXMgbm90IHRydWUgYWZ0ZXIKImlmIiByZW1vdmFsIGFib3ZlLgoKPiAgICB3aGlsZSAoKnEg
JiYgKnEgIT0gJy8nKQo+ICAgICAgcSsrOwo+IC0gICpxID0gJ1wwJzsKPiArICBwX2xlbiA9IChp
bnQpKHEgLSBzeXNmc19wYXRoKTsKPiArICBlZF9sZW4gPSAoaW50KShxIC0gZWQpOwoKTWlzc2lu
ZyBzcGFjZXMgYWZ0ZXIgKGludCkuLi4KCj4gLSAgcGF0aF9zaXplID0gKHN0cmxlbiAocCkgKyBz
dHJsZW4gKGVkKQo+IC0JICAgICAgICsgc2l6ZW9mICgiJXMvc2FzX2RldmljZS8lcy9waHlfaWRl
bnRpZmllciIpKTsKPiArICBwYXRoX3NpemUgPSAocF9sZW4gKyBlZF9sZW4gKyBzaXplb2YgKCIv
c2FzX2RldmljZS8vcGh5X2lkZW50aWZpZXIiKSk7CgpUaGlzIHNpem9mKCkgY2hhbmdlIG1ha2Vz
IHNlbnMgZm9yIG1lIGJ1dCBpdCBoYXMgdG8gYmUgcmVmbGVjdGVkIGluIHRoZQpjb21taXQgbWVz
c2FnZS4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
