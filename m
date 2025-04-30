Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AAC81C369DC
	for <grub-devel@archiver.kernel.org>; Wed, 30 Apr 2025 22:46:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAGCL-0004aH-J0; Wed, 30 Apr 2025 18:46:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAGC6-0004Br-6E
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:46:24 -0400
Received: from 10.mo561.mail-out.ovh.net ([87.98.165.232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAGC2-0004Sd-NF
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:46:21 -0400
Received: from director10.ghost.mail-out.ovh.net (unknown [10.108.17.203])
 by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4Znsjh1Dxmz1VB7
 for <grub-devel@gnu.org>; Wed, 30 Apr 2025 22:46:16 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-2wgzk (unknown [10.110.101.69])
 by director10.ghost.mail-out.ovh.net (Postfix) with ESMTPS id A7B761FE77;
 Wed, 30 Apr 2025 22:46:15 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.95])
 by ghost-submission-5b5ff79f4f-2wgzk with ESMTPSA
 id znZhGDeoEmjjGgAAaCqWKA
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 30 Apr 2025 22:46:15 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-95G0018e1a6b54-bb8c-4088-a7af-cd58ae761bda,
 7FFE21389DDF989CCD6FB7268846A7FDE11993D7) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v4 01/20] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
Date: Thu,  1 May 2025 01:45:43 +0300
Message-ID: <5e4879993143013eb61103b885af43b60b9cdf02.1746051502.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1746051502.git.sergii.dmytruk@3mdeb.com>
References: <cover.1746051502.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 12121438399105053852
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefvddrtddtgddvieejleefucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddujeekpdefjedrheelrddugedvrdelheenucevlhhushhtvghrufhiiigvpeegnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehiedumgdpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=2L04YUlqgjIqz+rYAkQpXICX5BC+cBVooZh6tM42QsE=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1746053176; v=1;
 b=ab0ltvWz5hnW/ix2+7f276Mzc7QLIURybR0Is/tnn+1xUob0qBJI9b6EB/MYctQrSQJJQJKK
 9tyP10g7HhQpKU7zwbVxn08AqU9tAShgOjC2GDmJVCYXiiIJVa2gE5imoHqJ8Wo9gdzI5o18ZFX
 +CTNqXmgP2Dc6ZDLzmiVAZmA8OCbBDIu3PoFMF3TpBND6OqbQ8JedahBbWi4UFIH7Diiw4TCMuw
 xUWzm2W9LQmmcgwGXKdf+Eo5/wO5fkEwjMASwwv9dCfHwY5SrLZtITYREOkHlm2btToFBtg0oP4
 y16vmK61sgPhDUMbQXpwSVdOdtcRdWACNcLI97syYpg7w==
Received-SPF: pass client-ip=87.98.165.232;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=10.mo561.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

RnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClRoZSBmdW5jdGlv
bnMgZmluZCB0aGUgbG93ZXN0IGFuZCBoaWdoZXN0IHZhbHVlcyB3aXRoIHJlZ2FyZCB0byB0aGUK
cGFzc2VkIGluIGxpbWl0LiAgUGFzc2luZyBhIGxvdyBsaW1pdCBvZiAwIG9yIGEgaGlnaCBsaW1p
dCBvZiB+MApjYWxjdWxhdGVzIGxvd2VzdCBhbmQgaGlnaGVzdCBhdmFpbGFibGUgUkFNIGFkZHJl
c3NlcyByZXNwZWN0aXZlbHkuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRt
eXRydWtAM21kZWIuY29tPgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlw
c29uQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL21tYXAvbW1hcC5jIHwgODMgKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL21lbW9yeS5o
IHwgIDMgKysKIDIgZmlsZXMgY2hhbmdlZCwgODYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9tbWFwL21tYXAuYyBiL2dydWItY29yZS9tbWFwL21tYXAuYwppbmRleCBjOGM4
MzEyYzUuLjgwZDZjNjBiOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL21tYXAvbW1hcC5jCisrKyBi
L2dydWItY29yZS9tbWFwL21tYXAuYwpAQCAtMjYsNiArMjYsNyBAQAogI2luY2x1ZGUgPGdydWIv
Y29tbWFuZC5oPgogI2luY2x1ZGUgPGdydWIvZGwuaD4KICNpbmNsdWRlIDxncnViL2kxOG4uaD4K
KyNpbmNsdWRlIDxncnViL3NhZmVtYXRoLmg+CiAKIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2Mysi
KTsKIApAQCAtMzQzLDYgKzM0NCw4OCBAQCBncnViX21tYXBfdW5yZWdpc3RlciAoaW50IGhhbmRs
ZSkKIAogI2VuZGlmIC8qICEgR1JVQl9NTUFQX1JFR0lTVEVSX0JZX0ZJUk1XQVJFICovCiAKK3R5
cGVkZWYgc3RydWN0Cit7CisgIGdydWJfdWludDY0X3QgYWRkcjsKKyAgZ3J1Yl91aW50NjRfdCBs
aW1pdDsKK30gYWRkcl9saW1pdF90OworCisvKiBIZWxwZXIgZm9yIGdydWJfbW1hcF9nZXRfbG93
ZXN0KCkuICovCitzdGF0aWMgaW50Citsb3dlc3RfaG9vayAoZ3J1Yl91aW50NjRfdCBhZGRyLCBn
cnViX3VpbnQ2NF90IHNpemUsIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAorICAgICAgICAgICAg
IHZvaWQgKmRhdGEpCit7CisgIGFkZHJfbGltaXRfdCAqYWwgPSBkYXRhOworICBncnViX3VpbnQ2
NF90IGVuZDsKKworICBpZiAodHlwZSAhPSBHUlVCX01FTU9SWV9BVkFJTEFCTEUpCisgICAgcmV0
dXJuIDA7CisKKyAgaWYgKGdydWJfYWRkIChhZGRyLCBzaXplLCAmZW5kKSkKKyAgICByZXR1cm4g
MDsKKworICBpZiAoYWRkciA+PSBhbC0+bGltaXQpCisgICAgYWwtPmFkZHIgPSBncnViX21pbiAo
YWwtPmFkZHIsIGFkZHIpOworCisgIGlmICgoYWRkciA8IGFsLT5saW1pdCkgJiYgKGVuZCA+IGFs
LT5saW1pdCkpCisgICAgYWwtPmFkZHIgPSBhbC0+bGltaXQ7CisKKyAgcmV0dXJuIDA7Cit9CisK
Ky8qCisgKiBUaGlzIGZ1bmN0aW9uIGNhbGN1bGF0ZXMgbG93ZXN0IGF2YWlsYWJsZSBSQU0gYWRk
cmVzcyB0aGF0IGlzIGF0IG9yIGFib3ZlCisgKiB0aGUgcGFzc2VkIGxpbWl0LiAgSWYgbm8gUkFN
IGV4aXN0cyBhYm92ZSB0aGUgbGltaXQsIH4wIGlzIHJldHVybmVkLgorICovCitncnViX3VpbnQ2
NF90CitncnViX21tYXBfZ2V0X2xvd2VzdCAoZ3J1Yl91aW50NjRfdCBsaW1pdCkKK3sKKyAgYWRk
cl9saW1pdF90IGFsID0ge34wLCBsaW1pdH07CisKKyAgZ3J1Yl9tbWFwX2l0ZXJhdGUgKGxvd2Vz
dF9ob29rLCAmYWwpOworCisgIHJldHVybiBhbC5hZGRyOworfQorCisvKiBIZWxwZXIgZm9yIGdy
dWJfbW1hcF9nZXRfaGlnaGVzdCgpLiAqLworc3RhdGljIGludAoraGlnaGVzdF9ob29rIChncnVi
X3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3Qgc2l6ZSwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5
cGUsCisgICAgICAgICAgICAgIHZvaWQgKmRhdGEpCit7CisgIGFkZHJfbGltaXRfdCAqYWwgPSBk
YXRhOworICBncnViX3VpbnQ2NF90IGVuZDsKKworICBpZiAodHlwZSAhPSBHUlVCX01FTU9SWV9B
VkFJTEFCTEUpCisgICAgcmV0dXJuIDA7CisKKyAgaWYgKGdydWJfYWRkIChhZGRyLCBzaXplLCAm
ZW5kKSkKKyAgICByZXR1cm4gMDsKKworICBpZiAoZW5kIDwgYWwtPmxpbWl0KQorICAgIGFsLT5h
ZGRyID0gZ3J1Yl9tYXggKGFsLT5hZGRyLCBlbmQpOworCisgIGlmICgoYWRkciA8IGFsLT5saW1p
dCkgJiYgKGVuZCA+PSBhbC0+bGltaXQpKQorICAgIGFsLT5hZGRyID0gYWwtPmxpbWl0OworCisg
IHJldHVybiAwOworfQorCisvKgorICogVGhpcyBmdW5jdGlvbiBjYWxjdWxhdGVzIGhpZ2hlc3Qg
YXZhaWxhYmxlIFJBTSBhZGRyZXNzIHRoYXQgaXMgYmVsb3cgdGhlCisgKiBwYXNzZWQgbGltaXQu
ICBSZXR1cm5lZCBhZGRyZXNzIGlzIGVpdGhlciBvbmUgYnl0ZSBhZnRlciBsYXN0IGJ5dGUgb2Yg
UkFNIG9yCisgKiBlcXVhbCB0byBsaW1pdCwgd2hpY2hldmVyIGlzIGxvd2VyLiAgSWYgbm8gUkFN
IGV4aXN0cyBiZWxvdyBsaW1pdCwgMCBpcworICogcmV0dXJuZWQuCisgKi8KK2dydWJfdWludDY0
X3QKK2dydWJfbW1hcF9nZXRfaGlnaGVzdCAoZ3J1Yl91aW50NjRfdCBsaW1pdCkKK3sKKyAgYWRk
cl9saW1pdF90IGFsID0gezAsIGxpbWl0fTsKKworICBncnViX21tYXBfaXRlcmF0ZSAoaGlnaGVz
dF9ob29rLCAmYWwpOworCisgIHJldHVybiBhbC5hZGRyOworfQorCiAjZGVmaW5lIENIVU5LX1NJ
WkUJMHg0MDAKIAogc3RydWN0IGJhZHJhbV9lbnRyeSB7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dy
dWIvbWVtb3J5LmggYi9pbmNsdWRlL2dydWIvbWVtb3J5LmgKaW5kZXggNmRhMTE0YTFiLi44ZjIy
Zjc1MjUgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9tZW1vcnkuaAorKysgYi9pbmNsdWRlL2dy
dWIvbWVtb3J5LmgKQEAgLTY5LDYgKzY5LDkgQEAgdm9pZCAqZ3J1Yl9tbWFwX21hbGlnbl9hbmRf
cmVnaXN0ZXIgKGdydWJfdWludDY0X3QgYWxpZ24sIGdydWJfdWludDY0X3Qgc2l6ZSwKIAogdm9p
ZCBncnViX21tYXBfZnJlZV9hbmRfdW5yZWdpc3RlciAoaW50IGhhbmRsZSk7CiAKK2V4dGVybiBn
cnViX3VpbnQ2NF90IGdydWJfbW1hcF9nZXRfbG93ZXN0IChncnViX3VpbnQ2NF90IGxpbWl0KTsK
K2V4dGVybiBncnViX3VpbnQ2NF90IGdydWJfbW1hcF9nZXRfaGlnaGVzdCAoZ3J1Yl91aW50NjRf
dCBsaW1pdCk7CisKICNpZm5kZWYgR1JVQl9NTUFQX1JFR0lTVEVSX0JZX0ZJUk1XQVJFCiAKIHN0
cnVjdCBncnViX21tYXBfcmVnaW9uCi0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
