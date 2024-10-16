Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33FF9D2069D
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 05:22:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0wTZ-0005uj-7F; Wed, 16 Oct 2024 01:21:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1t0wTW-0005uT-Ox
 for grub-devel@gnu.org; Wed, 16 Oct 2024 01:21:34 -0400
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1t0wTU-0000no-8I
 for grub-devel@gnu.org; Wed, 16 Oct 2024 01:21:34 -0400
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 49G5KOpO000558;
 Wed, 16 Oct 2024 00:20:25 -0500
Message-ID: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
Subject: [PATCH] acpi: Fix out of bounds access in grub_acpi_xsdt_find_table()
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: grub-devel@gnu.org
Cc: Adam Williamson <awilliam@redhat.com>, Daniel Kiper <dkiper@net-space.pl>,
 Mate Kukri <mate.kukri@canonical.com>
Date: Wed, 16 Oct 2024 16:20:24 +1100
User-Agent: Evolution 3.52.3-0ubuntu1 
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

VGhlIGNhbGN1bGF0aW9uIG9mIHRoZSBzaXplIG9mIHRoZSB0YWJsZSB3YXMgaW5jb3JyZWN0IChj
b3B5L3Bhc3RhIGZyb20KZ3J1Yl9hY3BpX3JzZHRfZmluZF90YWJsZSgpIEkgYXNzdW1lLi4uKS4g
VGhlIGVudHJpZXMgYXJlIDY0LWJpdCBsb25nLgoKVGhpcyBjYXVzZXMgdXMgdG8gYWNjZXNzIGJl
eW9uZCB0aGUgZW5kIG9mIHRoZSB0YWJsZSB3aGljaCBpcyBjYXVzaW5nCmNyYXNoZXMgZHVyaW5n
IGJvb3Qgb24gc29tZSBzeXN0ZW1zLiBUeXBpY2FsbHkgdGhpcyBpcyBjYXVzaW5nIGEgY3Jhc2gK
b24gVk1XYXJlIHdoZW4gdXNpbmcgVUVGSSBhbmQgZW5hYmxpbmcgc2VyaWFsIGF1dG9kZXRlY3Rp
b24sIGFzCgpncnViX2FjcGlfZmluZF90YWJsZSAoR1JVQl9BQ1BJX1NQQ1JfU0lHTkFUVVJFKTsK
CldpbGwgZ29lcyBwYXN0IHRoZSBlbmQgb2YgdGhlIHRhYmxlICh0aGUgU1BDUiB0YWJsZSBkb2Vz
bid0IGV4aXRzKQoKU2lnbmVkLW9mZi1ieTogQmVuamFtaW4gSGVycmVuc2NobWlkdCA8YmVuaEBr
ZXJuZWwuY3Jhc2hpbmcub3JnPgotLS0KIGdydWItY29yZS9rZXJuL2FjcGkuYyB8IDIgKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9rZXJuL2FjcGkuYyBiL2dydWItY29yZS9rZXJuL2FjcGkuYwppbmRleCA0OGRl
ZDRlMmUuLjhmZjA4MzVkNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5jCisrKyBi
L2dydWItY29yZS9rZXJuL2FjcGkuYwpAQCAtNzUsNyArNzUsNyBAQCBncnViX2FjcGlfeHNkdF9m
aW5kX3RhYmxlIChzdHJ1Y3QKZ3J1Yl9hY3BpX3RhYmxlX2hlYWRlciAqeHNkdCwgY29uc3QgY2hh
ciAqc2lnKQogICAgIHJldHVybiAwOwogCiAgIHB0ciA9IChncnViX3VuYWxpZ25lZF91aW50NjRf
dCAqKSAoeHNkdCArIDEpOwotICBzID0gKHhzZHQtPmxlbmd0aCAtIHNpemVvZiAoKnhzZHQpKSAv
IHNpemVvZiAoZ3J1Yl91aW50MzJfdCk7CisgIHMgPSAoeHNkdC0+bGVuZ3RoIC0gc2l6ZW9mICgq
eHNkdCkpIC8gc2l6ZW9mIChncnViX3VpbnQ2NF90KTsKICAgZm9yICg7IHM7IHMtLSwgcHRyKysp
CiAgICAgewogICAgICAgc3RydWN0IGdydWJfYWNwaV90YWJsZV9oZWFkZXIgKnRibDsKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
