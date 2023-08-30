Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F6E5C83F01
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 16:20:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbNvq-0005ph-GF; Wed, 30 Aug 2023 12:20:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qbNvo-0005pR-Pm
 for grub-devel@gnu.org; Wed, 30 Aug 2023 12:20:36 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qbNvl-0005Nm-TX
 for grub-devel@gnu.org; Wed, 30 Aug 2023 12:20:36 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qbNvQ-001Gra-5z; Wed, 30 Aug 2023 18:20:12 +0200
Received: from p57bd925a.dip0.t-ipconnect.de ([87.189.146.90]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qbNvP-002h5V-Uj; Wed, 30 Aug 2023 18:20:12 +0200
Message-ID: <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v9 02/11] Unify GUID types
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>, Oliver Steffen
 <osteffen@redhat.com>
Cc: Laszlo Ersek <lersek@redhat.com>, Vladimir 'phcoder' Serbinenko
 <phcoder@gmail.com>, Ard Biesheuvel <ardb@kernel.org>, Frank Scheiner
 <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel
 Justo <pmsjt@texair.net>
Date: Wed, 30 Aug 2023 18:20:11 +0200
In-Reply-To: <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
References: <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
User-Agent: Evolution 3.48.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.146.90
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

T24gV2VkLCAyMDIzLTA4LTMwIGF0IDE2OjE2ICswMjAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4g
T24gRnJpLCBBdWcgMjUsIDIwMjMgYXQgMDU6NTA6NThBTSAtMDcwMCwgT2xpdmVyIFN0ZWZmZW4g
d3JvdGU6Cj4gPiBRdW90aW5nIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvICgyMDIzLTA4
LTE1IDE4OjE0OjExKQo+IAo+IFsuLi5dCj4gCj4gPiBJIGFtIG5vdCBzdXJlIHdoYXQgdGhlIGJl
c3Qgd2F5IGZvcndhcmQgaXMgbm93LCBidXQgd2UgYXQgbGVhc3QgaGF2ZSB0aGUKPiA+IHBhdGNo
ZXMgZnJvbSBWbGFkaW1pciAodGhhbmtzISkuCj4gPiAKPiA+IFBlZHJvLCBBZHJpYW4sIGNvdWxk
IHlvdSAtIGlmIHlvdSBnZXQgYSBjaGFuY2UgLSB0cnkgdGhlbSB3aXRoIGEgNCBieXRlCj4gPiBh
bGlnbm1lbnQgdG9vPwo+IAo+IFllcywgdGhhdCB3b3VsZCBiZSBwZXJmZWN0LiBJZiBJdGFuaXVt
IHdvcmtzIHRoZW4gSSBzdWdnZXN0IHRvIGFsaWduCj4gR1VJRHMgdG8gNCBieXRlcy4gVGhpcyBh
bGlnbm1lbnQgaXMgdXNlZCBpbiB0aGUga2VybmVsIGZvciBtb3JlIHRoYW4KPiA0IHllYXJzIGFu
ZCBpdCBsb29rcyBub2JvZHkgY29tcGxhaW5zLi4uCj4gCj4gUGVkcm8sIEFkcmlhbiwgY291bGQg
eW91IGNoYW5nZSBHVUlEcyBhbGlnbm1lbnQgaW4gVmxhZGltaXIncyBwYXRjaGVzIHRvCj4gNCBh
bmQgdGVzdCB0aGVtIG9uIEl0YW5pdW0/CgpJZiBJIGZpbmQgdGhlIHRpbWUgdG9tb3Jyb3csIEkg
d2lsbCB0ZXN0IHRoYXQgY2hhbmdlLgoKQWRyaWFuCgotLSAKIC4nJ2AuICBKb2huIFBhdWwgQWRy
aWFuIEdsYXViaXR6CjogOicgOiAgRGViaWFuIERldmVsb3BlcgpgLiBgJyAgIFBoeXNpY2lzdAog
IGAtICAgIEdQRzogNjJGRiA4QTc1IDg0RTAgMjk1NiA5NTQ2ICAwMDA2IDc0MjYgM0IzNyBGNUI1
IEY5MTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
