Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4085DEE57DA
	for <grub-devel@archiver.kernel.org>; Fri,  8 Sep 2023 07:15:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qeVhR-0003pG-2Y; Fri, 08 Sep 2023 03:14:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qeVhO-0003ks-7U
 for grub-devel@gnu.org; Fri, 08 Sep 2023 03:14:38 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qeVhL-0002zQ-5M
 for grub-devel@gnu.org; Fri, 08 Sep 2023 03:14:37 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1qeVhH-003hhX-FK; Fri, 08 Sep 2023 09:14:31 +0200
Received: from p5b13a40a.dip0.t-ipconnect.de ([91.19.164.10]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1qeVhH-003yc1-89; Fri, 08 Sep 2023 09:14:31 +0200
Message-ID: <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v9 02/11] Unify GUID types
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Oliver Steffen <osteffen@redhat.com>, Laszlo Ersek <lersek@redhat.com>, 
 Vladimir 'phcoder' Serbinenko
 <phcoder@gmail.com>, Ard Biesheuvel <ardb@kernel.org>, Frank Scheiner
 <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
Date: Fri, 08 Sep 2023 09:14:30 +0200
In-Reply-To: <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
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

SGkgUGVkcm8hCgpPbiBGcmksIDIwMjMtMDktMDggYXQgMDM6MjQgKzAwMDAsIFBlZHJvIE1pZ3Vl
bCBKdXN0byB3cm90ZToKPiAKPiA+IE9uIFNlcCA3LCAyMDIzLCBhdCAxMzowMiwgRGFuaWVsIEtp
cGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiA+IAo+ID4gUGVkcm8sIEFkcmlhbiwg
cGluZz8KPiAKPiBKdXN0IHRvIGJlIG92ZXJ6ZWFsb3VzIGFuZCBpbmNyZWRpYmx5IGRlbnNlLCBo
ZXJlIGlzIG15IGZ1bGwgdW5kZXJzdGFuZGluZyBvZiB3aGF0IGlzIGJlaW5nIGFza2VkIHRvIHRl
c3Q6Cj4gCj4gMSkgVGFrZSB0aGUgcGF5bG9hZCB0aGF0IHdhcyB0ZXN0ZWQgYmVmb3JlIGluIFsx
XVsyXQo+IDIpIFJlcGxhY2UgdGhlIDIgYF9fYXR0cmlidXRlX18gKChhbGlnbmVkKDgpKSlgIHRo
YXQgd2VyZSBhZGRlZCBjb21taXRzIFszXSBhbmQgWzRdIHdpdGggYF9fYXR0cmlidXRlX18gKChh
bGlnbmVkKDQpKSlgCj4gMykgU2VlIGlmIGl0IHN0aWxsIHdvcmtzCj4gCj4gQ29ycmVjdD8KCkkg
d291bGQgdmVyeSBtdWNoIGFwcHJlY2lhdGUgaWYgeW91IGNvdWxkIHRlc3QgdGhpcyBwYXJ0aWN1
bGFyIGNoYW5nZSBzbyB0aGF0CkkgZG9uJ3QgaGF2ZSB0byBob29rIHVwIG15IFJYMjYwMCB3aGlj
aCBpcyBjdXJyZW50bHkgc3RvcmVkIHVuZGVyIG15IHNvZmEgOy0pLgoKQWRyaWFuCgotLSAKIC4n
J2AuICBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6CjogOicgOiAgRGViaWFuIERldmVsb3Blcgpg
LiBgJyAgIFBoeXNpY2lzdAogIGAtICAgIEdQRzogNjJGRiA4QTc1IDg0RTAgMjk1NiA5NTQ2ICAw
MDA2IDc0MjYgM0IzNyBGNUI1IEY5MTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
