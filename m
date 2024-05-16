Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2950CC25B79
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 21:40:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7ipN-0006Pe-NU; Thu, 16 May 2024 17:39:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s7ipL-0006PL-Lq
 for grub-devel@gnu.org; Thu, 16 May 2024 17:39:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s7ipK-0002R3-46
 for grub-devel@gnu.org; Thu, 16 May 2024 17:39:51 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46724 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78472AbkEPVjq (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 May 2024 23:39:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 May 2024 23:39:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/2 v2] LVM Cachevol and Integrity volumes break entire
 LVM VG
Message-ID: <20240516213943.amkpqdvkhpbd2qpf@tomti.i.net-space.pl>
References: <CAOCpoWcobwPuYQJyRAAunncTOXb0b-VW2zaxtBnCn4aWKXLSRg@mail.gmail.com>
 <CAOCpoWe0OzaoUp2wAfKSsttxi4xo9YnXWg8RUc4bACUHF-Bwqw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWe0OzaoUp2wAfKSsttxi4xo9YnXWg8RUc4bACUHF-Bwqw@mail.gmail.com>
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

UGF0cmljaywKCk9uIFRodSwgTWF5IDE2LCAyMDI0IGF0IDAzOjM4OjE3UE0gLTA0MDAsIFBhdHJp
Y2sgUGxlbmVmaXNjaCB3cm90ZToKPiBEYW5pZWwsCj4KPiBJIGhhdmVuJ3QgaGVhcmQgYW55IHVw
ZGF0ZSBhYm91dCBteSBwYXRjaCBmcm9tIHlvdSBzaW5jZSBlYXJseSBGZWJydWFyeS4gSXMKPiB0
aGVyZSBhbnl0aGluZyBJIG5lZWQgdG8gZG8gb3IgaXMgdGhpcyBnb29kIHRvIGdvPyBJJ20gbm90
IHRvbyBmYW1pbGlhciB3aXRoCj4gYWN0dWFsbHkgc3VibWl0dGluZyBwYXRjaGVzIHRvIG1haWxp
bmctbGlzdCBiYXNlZCBkZXZlbG9wbWVudCwgc28gbGV0IG1lIGtub3cKPiBpZiBldmVyeXRoaW5n
IGlzIGFsbCBzZXQgb3IgSSBuZWVkIHRvIGRvIHNvbWV0aGluZyBlbHNlLgoKU29ycnksIEkgZm9y
Z290IGFib3V0IHlvdXIgcGF0Y2guIEkgd2lsbCB0YWtlIGEgbG9vayBhdCBpdCBuZXh0IHdlZWsu
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
