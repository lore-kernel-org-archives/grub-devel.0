Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A8212E810CE
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 11:14:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlSV6-00041N-LJ; Wed, 27 Sep 2023 07:14:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlSV3-000415-Ux
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:14:37 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlSV1-0005yG-BN
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:14:36 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id DCDDF240105
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 13:14:31 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695813271; bh=f9RV3rscs+y+YzviXk6kMTjgkLtxHzXWPrAaRXnwPi4=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version:
 Content-Transfer-Encoding:From;
 b=Ug6z+IJNUNOax+qbJMEEonULF6M01/0PwYMDMMOQCIMwZ4tswbh2lAw7adJFc4Qgj
 ImToP4MPsVU/ZoioICfKOwh4eVO6FGdy3Uhq8z+ItbWhHB0d12UpyahcHaKVfmtajQ
 fPElhDTAFwNPY6wOI7f2QXYdUvBk73Bkk0OisIJvveGwV8ZT0juCQtXgBlWvxUGyrf
 ZyZQS6uTP9Q8MD1yN3qcrAfTjkhLS8HN222LQ3iq4Ua7aAU1tHpAldFm+8XWRmm3p8
 5H+1LpBhlOPJtoum1Ny/ihtMI3xbI6Yjt33d8pI9M/OXErO9lJxD+nGk9o1Z2NWu52
 CM0c43Nryek9g==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RwYsf51zSz9s1c;
 Wed, 27 Sep 2023 13:14:30 +0200 (CEST)
From: darkpenguin <darkpenguin@posteo.de>
To: grub-devel@gnu.org
Cc: xxc3ncoredxx@gmail.com, phcoder@gmail.com, nvinson234@gmail.com,
 dkiper@net-space.pl, darkpenguin <darkpenguin@posteo.de>
Subject: [PATCH 0/2] Add support for specifying the boot device by label
Date: Wed, 27 Sep 2023 11:13:33 +0000
Message-Id: <20230927111335.650395-1-darkpenguin@posteo.de>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.67.36.66; envelope-from=darkpenguin@posteo.de;
 helo=mout02.posteo.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

CkhlcmUgaXMgYW4gdXBkYXRlZCBwYXRjaCB0aGF0IHVzZXMgR1JVQl9FTkFCTEVfTElOVVhfTEFC
RUw9dHJ1ZSBpbnN0ZWFkLgoKU3VwcG9ydGluZyB3aGl0ZXNwYWNlIG9yIG90aGVyIHN5bWJvbHMg
aW4gdGhlIGxhYmVsIGRvZXNuJ3QgbWFrZSBzZW5zZQp1bnRpbCB3ZSBjYW4gZmlndXJlIG91dCBo
b3cgdG8gcHJvcGVybHkgc3BlY2lmeSB0aGVtIGluIGdydWIuY2ZnIC0gc28KZmFyLCBub3RoaW5n
IEkndmUgdHJpZWQgd29ya3MgKGVzY2FwaW5nLCBxdW90aW5nLCAlMjAsIFx4MjApLgoKCmRhcmtw
ZW5ndWluICgyKToKICBBbGxvdyBzcGVjaWZ5aW5nIHRoZSBib290IGRldmljZSBieSBpdHMgbGFi
ZWwgaW5zdGVhZCBvZiBVVUlECiAgVXNlIEdSVUJfRU5BQkxFX0xJTlVYX0xBQkVMPXRydWUgaW5z
dGVhZCBvZgogICAgR1JVQl9ESVNBQkxFX0xJTlVYX1VVSUQ9TEFCRUwKCiB1dGlsL2dydWItbWtj
b25maWcuaW4gICAgIHwgIDEgKwogdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiB8IDE0ICsrKysr
KysrKysrLS0tCiB1dGlsL2dydWIuZC8xMF9saW51eC5pbiAgIHwgIDMgKysrCiAzIGZpbGVzIGNo
YW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgotLSAKMi4zMC4yCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
