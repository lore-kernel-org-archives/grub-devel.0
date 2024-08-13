Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C4FB7C52D7C
	for <grub-devel@archiver.kernel.org>; Tue, 13 Aug 2024 14:34:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sdsbc-0002jH-M1; Tue, 13 Aug 2024 10:34:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sdsbT-0002B0-DB
 for grub-devel@gnu.org; Tue, 13 Aug 2024 10:34:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sdsbR-0006I8-Dh
 for grub-devel@gnu.org; Tue, 13 Aug 2024 10:34:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57404 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2093232AbkHMOeW (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Aug 2024 16:34:22 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Aug 2024 16:34:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efi/chainloader: Do not print device path of chainloaded
 file
Message-ID: <20240813143421.f5z42jubzth6id7b@tomti.i.net-space.pl>
References: <20240802105202.51473-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240802105202.51473-1-mate.kukri@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBBdWcgMDIsIDIwMjQgYXQgMTE6NTI6MDJBTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBVc2VycyBoYXZlIG5vIHJlYXNvbiB0byBzZWUgdGhpcyB3aXRob3V0IGV4cGxpY3RpbHkg
YXNraW5nIGZvciBpdCwgYW5kCgpVc2VycyBkbyBub3QgaGF2ZSBhbnkgb3B0aW9uIHRvIGFzayBm
b3IgaXQuIFdoeSBkbyBub3QgdXNlIGdydWJfZHByaW50ZigiZWZpIiwgLi4uKQppbnN0ZWFkIG9m
IGdydWJfcHJpbnRmKCk/CgpEYW5pZWwKCj4gaXQgY2FuIGJyZWFrIGdyYXBoaWNhbCBib290Lgo+
Cj4gU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgo+
IC0tLQo+ICBncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jIHwgNCAtLS0tCj4gIDEg
ZmlsZSBjaGFuZ2VkLCA0IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9s
b2FkZXIvZWZpL2NoYWlubG9hZGVyLmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRl
ci5jCj4gaW5kZXggZWI4MzNiNjc4Li4xMWI2NGFjMWIgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwo+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2No
YWlubG9hZGVyLmMKPiBAQCAtMTgzLDcgKzE4Myw2IEBAIG1ha2VfZmlsZV9wYXRoIChncnViX2Vm
aV9kZXZpY2VfcGF0aF90ICpkcCwgY29uc3QgY2hhciAqZmlsZW5hbWUpCj4gICAgLyogRmlsbCB0
aGUgZmlsZSBwYXRoIGZvciB0aGUgZGlyZWN0b3J5LiAgKi8KPiAgICBkID0gKGdydWJfZWZpX2Rl
dmljZV9wYXRoX3QgKikgKChjaGFyICopIGZpbGVfcGF0aAo+ICAJCQkJICArICgoY2hhciAqKSBk
IC0gKGNoYXIgKikgZHApKTsKPiAtICBncnViX2VmaV9wcmludF9kZXZpY2VfcGF0aCAoZCk7Cj4g
ICAgaWYgKGNvcHlfZmlsZV9wYXRoICgoZ3J1Yl9lZmlfZmlsZV9wYXRoX2RldmljZV9wYXRoX3Qg
KikgZCwKPiAgCQkgICAgICBkaXJfc3RhcnQsIGRpcl9lbmQgLSBkaXJfc3RhcnQpICE9IEdSVUJf
RVJSX05PTkUpCj4gICAgICB7Cj4gQEAgLTI3MCw5ICsyNjksNiBAQCBncnViX2NtZF9jaGFpbmxv
YWRlciAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiAgICAg
ICAgZmlsZV9wYXRoID0gbWFrZV9maWxlX3BhdGggKGRwLCBmaWxlbmFtZSk7Cj4gICAgICAgIGlm
IChmaWxlX3BhdGggPT0gTlVMTCkKPiAgCWdvdG8gZmFpbDsKPiAtCj4gLSAgICAgIGdydWJfcHJp
bnRmICgiZmlsZSBwYXRoOiAiKTsKPiAtICAgICAgZ3J1Yl9lZmlfcHJpbnRfZGV2aWNlX3BhdGgg
KGZpbGVfcGF0aCk7Cj4gICAgICB9Cj4KPiAgICBzaXplID0gZ3J1Yl9maWxlX3NpemUgKGZpbGUp
OwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
