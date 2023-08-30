Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B99E3C6FA8F
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 14:17:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbM09-0007HQ-Co; Wed, 30 Aug 2023 10:16:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbM03-0007Ee-OH
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:16:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbM01-0000CL-Na
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:16:51 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45170 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2193394AbjH3OQo (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Aug 2023 16:16:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Aug 2023 16:16:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: Laszlo Ersek <lersek@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Ard Biesheuvel <ardb@kernel.org>, Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Message-ID: <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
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
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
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

T24gRnJpLCBBdWcgMjUsIDIwMjMgYXQgMDU6NTA6NThBTSAtMDcwMCwgT2xpdmVyIFN0ZWZmZW4g
d3JvdGU6Cj4gUXVvdGluZyBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyAoMjAyMy0wOC0x
NSAxODoxNDoxMSkKClsuLi5dCgo+IEkgYW0gbm90IHN1cmUgd2hhdCB0aGUgYmVzdCB3YXkgZm9y
d2FyZCBpcyBub3csIGJ1dCB3ZSBhdCBsZWFzdCBoYXZlIHRoZQo+IHBhdGNoZXMgZnJvbSBWbGFk
aW1pciAodGhhbmtzISkuCj4KPiBQZWRybywgQWRyaWFuLCBjb3VsZCB5b3UgLSBpZiB5b3UgZ2V0
IGEgY2hhbmNlIC0gdHJ5IHRoZW0gd2l0aCBhIDQgYnl0ZQo+IGFsaWdubWVudCB0b28/CgpZZXMs
IHRoYXQgd291bGQgYmUgcGVyZmVjdC4gSWYgSXRhbml1bSB3b3JrcyB0aGVuIEkgc3VnZ2VzdCB0
byBhbGlnbgpHVUlEcyB0byA0IGJ5dGVzLiBUaGlzIGFsaWdubWVudCBpcyB1c2VkIGluIHRoZSBr
ZXJuZWwgZm9yIG1vcmUgdGhhbgo0IHllYXJzIGFuZCBpdCBsb29rcyBub2JvZHkgY29tcGxhaW5z
Li4uCgpQZWRybywgQWRyaWFuLCBjb3VsZCB5b3UgY2hhbmdlIEdVSURzIGFsaWdubWVudCBpbiBW
bGFkaW1pcidzIHBhdGNoZXMgdG8KNCBhbmQgdGVzdCB0aGVtIG9uIEl0YW5pdW0/CgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
