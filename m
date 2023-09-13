Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D92A7CA5534
	for <grub-devel@archiver.kernel.org>; Wed, 13 Sep 2023 10:19:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgMxW-0004wz-47; Wed, 13 Sep 2023 06:18:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qgMxT-0004wm-RH
 for grub-devel@gnu.org; Wed, 13 Sep 2023 06:18:55 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qgMxJ-0001JK-Q9
 for grub-devel@gnu.org; Wed, 13 Sep 2023 06:18:55 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.96) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qgMwv-001WFY-14; Wed, 13 Sep 2023 12:18:21 +0200
Received: from p5b13a40a.dip0.t-ipconnect.de ([91.19.164.10]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.96)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qgMwv-0007aa-0J; Wed, 13 Sep 2023 12:18:21 +0200
Message-ID: <0f7d88bce3d1d5a4b879f273cdfa8934c686e73a.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v9 02/11] Unify GUID types
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>, Pedro Miguel Justo
 <pmsjt@texair.net>
Cc: Laszlo Ersek <lersek@redhat.com>, Vladimir 'phcoder' Serbinenko
 <phcoder@gmail.com>, Ard Biesheuvel <ardb@kernel.org>, Frank Scheiner
 <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
Date: Wed, 13 Sep 2023 12:18:20 +0200
In-Reply-To: <CA+bRGFqdbMgXV4YqHadt71GQ8pk6k-ZkNcxhYC2F58S2tu0zXQ@mail.gmail.com>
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
 <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
 <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
 <C7D8328D-4917-4587-9BDB-CBDC30902DED@texair.net>
 <CA+bRGFqdbMgXV4YqHadt71GQ8pk6k-ZkNcxhYC2F58S2tu0zXQ@mail.gmail.com>
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.164.10
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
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

SGkgT2xpdmVyIQoKT24gV2VkLCAyMDIzLTA5LTEzIGF0IDEyOjE0ICswMjAwLCBPbGl2ZXIgU3Rl
ZmZlbiB3cm90ZToKPiBPbiBXZWQsIFNlcCAxMywgMjAyMyBhdCA2OjEw4oCvQU0gUGVkcm8gTWln
dWVsIEp1c3RvIDxwbXNqdEB0ZXhhaXIubmV0PiB3cm90ZToKPiA+IAo+ID4gCj4gPiBJIGNhbiBj
b25maXJtIHRoYXQsIHRha2luZyBbMV1bMl0gYW5kIG1ha2luZyBbM10gb24gdG9wIG9mIGl0LCBt
eSBNb250dmFsZS1iYXNlZCByeDI2NjAgbWFjaGluZSBzdGlsbCBib290cyBmaW5lLgo+IAo+IFdv
bmRlcmZ1bCEgVGhhbmtzIGZvciB0ZXN0aW5nIQoKQXJlIHlvdSBnb2luZyB0byBzdWJtaXQgYSBw
YXRjaCB0byBmaXggdGhlIGlzc3VlIHdpdGggdGhlIG5ldyBpbmZvcm1hdGlvbj8KCldvdWxkIGJl
IGdyZWF0IGlmIHRoZSBidWcgY291bGQgYmUgZml4ZWQgYmVmb3JlIHRoZSAyLjEyIHJlbGVhc2Uu
CgpUaGFua3MsCkFkcmlhbgoKLS0gCiAuJydgLiAgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0ego6
IDonIDogIERlYmlhbiBEZXZlbG9wZXIKYC4gYCcgICBQaHlzaWNpc3QKICBgLSAgICBHUEc6IDYy
RkYgOEE3NSA4NEUwIDI5NTYgOTU0NiAgMDAwNiA3NDI2IDNCMzcgRjVCNSBGOTEzCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
