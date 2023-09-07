Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B126CEC875A
	for <grub-devel@archiver.kernel.org>; Thu,  7 Sep 2023 20:03:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qeLDZ-0006YV-F5; Thu, 07 Sep 2023 16:03:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qeLDX-0006YA-Jb
 for grub-devel@gnu.org; Thu, 07 Sep 2023 16:03:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qeLDV-0006gl-AZ
 for grub-devel@gnu.org; Thu, 07 Sep 2023 16:03:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54228 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200767AbjIGUDA (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 Sep 2023 22:03:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 Sep 2023 22:02:59 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Pedro Miguel Justo <pmsjt@texair.net>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Oliver Steffen <osteffen@redhat.com>, Laszlo Ersek <lersek@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Ard Biesheuvel <ardb@kernel.org>, Frank Scheiner <frank.scheiner@web.de>,
 Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Message-ID: <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
References: <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
 <676F045B-C5F6-4AF4-9C5F-90337DC97052@texair.net>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <676F045B-C5F6-4AF4-9C5F-90337DC97052@texair.net>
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

T24gV2VkLCBBdWcgMzAsIDIwMjMgYXQgMTA6NTM6NDdQTSArMDAwMCwgUGVkcm8gTWlndWVsIEp1
c3RvIHdyb3RlOgo+ID4gT24gQXVnIDMwLCAyMDIzLCBhdCAwOToyMCwgSm9obiBQYXVsIEFkcmlh
biBHbGF1Yml0eiA8Z2xhdWJpdHpAcGh5c2lrLmZ1LWJlcmxpbi5kZT4gd3JvdGU6Cj4gPiBPbiBX
ZWQsIDIwMjMtMDgtMzAgYXQgMTY6MTYgKzAyMDAsIERhbmllbCBLaXBlciB3cm90ZToKPiA+PiBP
biBGcmksIEF1ZyAyNSwgMjAyMyBhdCAwNTo1MDo1OEFNIC0wNzAwLCBPbGl2ZXIgU3RlZmZlbiB3
cm90ZToKPiA+Pgo+ID4+IFllcywgdGhhdCB3b3VsZCBiZSBwZXJmZWN0LiBJZiBJdGFuaXVtIHdv
cmtzIHRoZW4gSSBzdWdnZXN0IHRvIGFsaWduCj4gPj4gR1VJRHMgdG8gNCBieXRlcy4gVGhpcyBh
bGlnbm1lbnQgaXMgdXNlZCBpbiB0aGUga2VybmVsIGZvciBtb3JlIHRoYW4KPiA+PiA0IHllYXJz
IGFuZCBpdCBsb29rcyBub2JvZHkgY29tcGxhaW5zLi4uCj4gPj4KPiA+PiBQZWRybywgQWRyaWFu
LCBjb3VsZCB5b3UgY2hhbmdlIEdVSURzIGFsaWdubWVudCBpbiBWbGFkaW1pcidzIHBhdGNoZXMg
dG8KPiA+PiA0IGFuZCB0ZXN0IHRoZW0gb24gSXRhbml1bT8KPiA+Cj4gPiBJZiBJIGZpbmQgdGhl
IHRpbWUgdG9tb3Jyb3csIEkgd2lsbCB0ZXN0IHRoYXQgY2hhbmdlLgo+ID4KPiA+IEFkcmlhbgo+
Cj4gSWYgQWRyaWFuIGNhbuKAmXQgbWFrZSBpdCB0aGlzIHdlZWsuIEkgbW9zdCBjZXJ0YWlubHkg
Y2FuIG5leHQgd2Vlay4KClBlZHJvLCBBZHJpYW4sIHBpbmc/CgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
