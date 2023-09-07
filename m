Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C4E3EC875A
	for <grub-devel@archiver.kernel.org>; Thu,  7 Sep 2023 20:09:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qeLJg-0000MW-1w; Thu, 07 Sep 2023 16:09:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qeLJe-0000FY-8m
 for grub-devel@gnu.org; Thu, 07 Sep 2023 16:09:26 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qeLJY-0007g7-GR
 for grub-devel@gnu.org; Thu, 07 Sep 2023 16:09:26 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qeLJC-0027cO-R2; Thu, 07 Sep 2023 22:08:58 +0200
Received: from p5b13a40a.dip0.t-ipconnect.de ([91.19.164.10]
 helo=suse-laptop.fritz.box) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qeLJC-0001GL-JY; Thu, 07 Sep 2023 22:08:58 +0200
Message-ID: <7c7a734774ff4d453845116921c160fe2960bfe1.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v9 02/11] Unify GUID types
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>, Pedro Miguel Justo
 <pmsjt@texair.net>
Cc: Oliver Steffen <osteffen@redhat.com>, Laszlo Ersek <lersek@redhat.com>, 
 Vladimir 'phcoder' Serbinenko
 <phcoder@gmail.com>, Ard Biesheuvel <ardb@kernel.org>, Frank Scheiner
 <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
Date: Thu, 07 Sep 2023 22:08:57 +0200
In-Reply-To: <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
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
 <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.164.10
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

T24gVGh1LCAyMDIzLTA5LTA3IGF0IDIyOjAyICswMjAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4g
T24gV2VkLCBBdWcgMzAsIDIwMjMgYXQgMTA6NTM6NDdQTSArMDAwMCwgUGVkcm8gTWlndWVsIEp1
c3RvIHdyb3RlOgo+ID4gPiBPbiBBdWcgMzAsIDIwMjMsIGF0IDA5OjIwLCBKb2huIFBhdWwgQWRy
aWFuIEdsYXViaXR6IDxnbGF1Yml0ekBwaHlzaWsuZnUtYmVybGluLmRlPiB3cm90ZToKPiA+ID4g
T24gV2VkLCAyMDIzLTA4LTMwIGF0IDE2OjE2ICswMjAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4g
PiA+ID4gT24gRnJpLCBBdWcgMjUsIDIwMjMgYXQgMDU6NTA6NThBTSAtMDcwMCwgT2xpdmVyIFN0
ZWZmZW4gd3JvdGU6Cj4gPiA+ID4gCj4gPiA+ID4gWWVzLCB0aGF0IHdvdWxkIGJlIHBlcmZlY3Qu
IElmIEl0YW5pdW0gd29ya3MgdGhlbiBJIHN1Z2dlc3QgdG8gYWxpZ24KPiA+ID4gPiBHVUlEcyB0
byA0IGJ5dGVzLiBUaGlzIGFsaWdubWVudCBpcyB1c2VkIGluIHRoZSBrZXJuZWwgZm9yIG1vcmUg
dGhhbgo+ID4gPiA+IDQgeWVhcnMgYW5kIGl0IGxvb2tzIG5vYm9keSBjb21wbGFpbnMuLi4KPiA+
ID4gPiAKPiA+ID4gPiBQZWRybywgQWRyaWFuLCBjb3VsZCB5b3UgY2hhbmdlIEdVSURzIGFsaWdu
bWVudCBpbiBWbGFkaW1pcidzIHBhdGNoZXMgdG8KPiA+ID4gPiA0IGFuZCB0ZXN0IHRoZW0gb24g
SXRhbml1bT8KPiA+ID4gCj4gPiA+IElmIEkgZmluZCB0aGUgdGltZSB0b21vcnJvdywgSSB3aWxs
IHRlc3QgdGhhdCBjaGFuZ2UuCj4gPiA+IAo+ID4gPiBBZHJpYW4KPiA+IAo+ID4gSWYgQWRyaWFu
IGNhbuKAmXQgbWFrZSBpdCB0aGlzIHdlZWsuIEkgbW9zdCBjZXJ0YWlubHkgY2FuIG5leHQgd2Vl
ay4KPiAKPiBQZWRybywgQWRyaWFuLCBwaW5nPwoKSSBzaG91bGQgaGF2ZSBzb21lIHRpbWUgdG9t
b3Jyb3cgdG8gcGVyZm9ybSB0aGUgdGVzdHMuCgpBZHJpYW4KCi0tIAogLicnYC4gIEpvaG4gUGF1
bCBBZHJpYW4gR2xhdWJpdHoKOiA6JyA6ICBEZWJpYW4gRGV2ZWxvcGVyCmAuIGAnICAgUGh5c2lj
aXN0CiAgYC0gICAgR1BHOiA2MkZGIDhBNzUgODRFMCAyOTU2IDk1NDYgIDAwMDYgNzQyNiAzQjM3
IEY1QjUgRjkxMwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
