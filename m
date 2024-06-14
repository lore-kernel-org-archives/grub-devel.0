Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0077C27C77
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 15:18:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI8gU-0002xN-Nn; Fri, 14 Jun 2024 11:17:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stendlershk@zedat.fu-berlin.de>)
 id 1sI8gL-0002wd-Qx
 for grub-devel@gnu.org; Fri, 14 Jun 2024 11:17:41 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stendlershk@zedat.fu-berlin.de>)
 id 1sI8gJ-0006e3-3a
 for grub-devel@gnu.org; Fri, 14 Jun 2024 11:17:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=Content-Transfer-Encoding:Content-Type:In-Reply-To
 :From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V6lLFgBDQjv0xI3CpaaR6JCDF4lh3NXftPck/3tb3j8=; t=1718378255; x=1718983055; 
 b=CuuBR3ANXIyg4HgoYbfYRDBo2AxlS4dUXRBHqsJ9fJIdvxiuckIVpqXo0ayLhjswNqP5zJ0zRm+
 /E/REATD2paC+quwU28ZoYlzbggref4rimnsF14EvxgIciPImXZaaa8H2SAnV771W5YDk4aGIhBWg
 JcnqxyMeo9TZfuqnp15WzDXmdiGLNVwGMGk0HAYxHfblapnBelGSYzukS6lh3gwFUtRDIJITWt3ZB
 rsuKg4tgP4WLEl/UL5MNiF9Db6kg46uJdLzvzUzT7fgoVseQhtom9M8SvkQANSDp9Np9ZqlO/PsPQ
 vF1CC2Z2dM+xaVOAQHj06W64oQ5RdUwnGXaw==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.97) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <stendlershk@zedat.fu-berlin.de>)
 id 1sI8fw-00000001Wrd-1iRs; Fri, 14 Jun 2024 17:17:12 +0200
Received: from i59f7a52e.versanet.de ([89.247.165.46] helo=[192.168.178.199])
 by inpost2.zedat.fu-berlin.de (Exim 4.97) with esmtpsa (TLS1.3)
 tls TLS_AES_128_GCM_SHA256 (envelope-from <m.stendler@fu-berlin.de>)
 id 1sI8fw-00000003kdF-2XTJ; Fri, 14 Jun 2024 17:17:12 +0200
Message-ID: <ddd5fe31-2007-4c48-985c-07185dc43c21@fu-berlin.de>
Date: Fri, 14 Jun 2024 17:17:12 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: How to test the git clone without "make install" ?
Content-Language: en-GB
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
References: <14273315194362440938@scdbackup.webframe.org>
From: Maximilian Stendler <m.stendler@fu-berlin.de>
In-Reply-To: <14273315194362440938@scdbackup.webframe.org>
X-Original-Sender: m.stendler@fu-berlin.de
X-Originating-IP: 89.247.165.46
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=stendlershk@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

SGkgVGhvbWFzLAoKdG8ga2VlcCB0aGUgaG9zdCBpbnN0YWxsYXRpb24gY2xlYW4sIEkgd291bGQg
cHJvYmFibHkgdXNlIGEgY29udGFpbmVyLgpTbyBpZiB5b3UgYXJlIGZhbWlsaWFyIHdpdGggUG9k
bWFuIG9yIERvY2tlciwgdGFrZSBhIGxvb2sgYXQgdGhpczoKaHR0cHM6Ly9naXRodWIuY29tL3N0
ZW5kbGVyL2dydWItZmRlL2Jsb2IvbWFpbi9Db250YWluZXJmaWxlCgpZb3UgY291bGQgdGhlbiB1
c2UgYSB2b2x1bWUgbW91bnQgZm9yIGFueSBpbnB1dCBmaWxlcyBmcm9tIHlvdXIgaG9zdCBhbmQK
dG8gcmV0cmlldmUgdGhlIG91dHB1dCBmaWxlcy4KCkhvcGUgdGhpcyBoZWxwcyBpbiB5b3VyIGNh
c2UsIG90aGVyd2lzZSBzb21lb25lIG1vcmUga25vd2xlZGdlYWJsZSB0aGFuCm1lIGNvdWxkIGNo
aW1lIGluLiA6KQoKQ2hlZXJzCk1heAoKCk9uIDIwMjQtMDYtMTQgMTY6MTYsIFRob21hcyBTY2ht
aXR0IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEhpLAo+IAo+IG9uIG9jY2FzaW9uIG9mCj4gICBo
dHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy9pbmRleC5waHA/NjU4ODAKPiAgICJoZWFwLWJ1
ZmZlci1vdmVyZmxvdyBpbiBncnViLW1rcmVzY3VlLmMiCj4gaSB0cnkgdG8gZ2V0IGdydWItbWty
ZXNjdWUgcnVubmluZyBmcm9tIGdpdC4KPiAKPiBNeSBwcm9ibGVtIGlzIHRoYXQgZ3J1Yl91dGls
X2dldF9wa2dsaWJkaXIoKSByZXR1cm5zCj4gICAvdXNyL2xvY2FsL2xpYi9ncnViCj4gYW5kIGdy
dWJfdXRpbF9nZXRfcGtnZGF0YWRpcigpIHJldHVybnMKPiAgIC91c3IvbG9jYWwvc2hhcmUvZ3J1
Ygo+IHdoaWNoIG9mIGNvdXJzZSBkbyBub3QgY29tZSB3aXRoIGEgRGViaWFuIGluc3RhbGxhdGlv
bi4KPiBTbyBncnViLW1rcmVzY3VlIHByb2R1Y2VzIG9ubHkgYSB2ZXJ5IHNtYWxsIElTTyB3aXRo
IG5vIGJvb3QgbHVyZXMgb3IKPiBib290IHByb2dyYW1zLiBRdWl0ZSB1bnJlYWxpc3RpYyBmb3Ig
dGVzdGluZy4KPiAKPiBJIHdhcyBhYmxlIHRvIG92ZXJjb21lIHRoaXMgb2JzdGFjbGUgYnkKPiAg
IGxuIC1zIC91c3IvbGliL2dydWIgL3Vzci9sb2NhbC9saWIvZ3J1Ygo+ICAgbG4gLXMgL3Vzci9z
aGFyZS9ncnViIC91c3IvbG9jYWwvc2hhcmUvZ3J1Ygo+IGJ1dCBpIHVuZGVyc3RhbmQgdGhhdCBu
b3cgbXkgZ3J1Yi1ta3Jlc2N1ZSBhY3R1YWxseSBjb3BpZXMgdGhlIElTTyBjb250ZW50Cj4gZnJv
bSB0aGUgRGViaWFuIGluc3RhbGxhdGlvbiBhbmQgbm90IGZyb20gdGhlIGdpdCBjbG9uZS4KPiAK
PiBUaGUgbWFudWFsCj4gICBodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJlL2dydWIvbWFudWFs
L2dydWItZGV2L2dydWItZGV2Lmh0bWwKPiBkb2VzIG5vdCBnaXZlIG1lIGEgY2x1ZSBob3cgaSB3
b3VsZCBnZXQgdGhlIC91c3IvbG9jYWwvKi9ncnViCj4gZGlyZWN0b3JpZXMgcG9wdWxhdGVkIHdp
dGggdGhlIGZpbGVzIG1hZGUgZnJvbSB0aGUgZ2l0IGNsb25lLgo+IEkgZ3Vlc3MgIm1ha2UgaW5z
dGFsbCIgd291bGQgZG8gaXQgZm9yIG1lLCBidXQgaSBmZWFyIHRoYXQgdGhpcyBkb2VzCj4gdG9v
IG1hbnkgb3RoZXIgdGhpbmdzIHRvIHRoZSBHUlVCIGluc3RhbGxhdGlvbiBvZiBteSB2YW5pbGxh
IERlYmlhbi4KPiBJbiBnZW5lcmFsIGkgd291bGQgcHJlZmVyIHRvIGtlZXAgdGhlIGdpdCBmaWxl
cyBhd2F5IGZyb20gYW55IHN5c3RlbQo+IGRpcmVjdG9yeS4KPiAKPiBTbyB3aGF0IGNhbiBpIGRv
IHRvIG1ha2UgdGhlIGZpbGVzIGJ1aWx0IGZyb20gZ2l0IGF2YWlsYWJsZSB0bwo+IC4vZ3J1Yi1t
a3Jlc2N1ZSBidWlsdCBmcm9tIGdpdCwgd2l0aG91dCBmcmFua2Vuc3RlaW5pbmcgbXkgRGViaWFu
IDEyID8KPiAKPiAKPiBIYXZlIGEgbmljZSBkYXkgOikKPiAKPiBUaG9tYXMKPiAKPiAKPiBfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
