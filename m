Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 797C1E82CAE
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 16:26:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlXMC-0004BK-FF; Wed, 27 Sep 2023 12:25:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlXMA-0004B3-FY
 for grub-devel@gnu.org; Wed, 27 Sep 2023 12:25:46 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlXM8-00039J-Oj
 for grub-devel@gnu.org; Wed, 27 Sep 2023 12:25:46 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id AA769240101
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 18:25:42 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695831942; bh=h0DY5unKHX4NmDwBtK7FeLXizoKUxZp/n2pOAA5ByeM=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version:
 Content-Transfer-Encoding:From;
 b=MFPHQpS0QX/yKmxq0gX9+KLK9cCR3jrUEdjcakD9olh2xgNp7SR6517EGxDQjqoCL
 fFPBFpxxSalVuIrxEiuE6DdupEGVXm2PHQmcQYqgUCZJv7gi/blOHfhMek0qvq1kQV
 roDOe8MtnlSuS99QrctBmQyQpT8OcXrVZxM2SAOcqpkJdQW69aYxCOPYtNtF1M6HC4
 sU0aCitYhjlFeW9MmrG/yhl77QugYkI5NtLTN2dmmRSkqLBnUboaJz4BC3MBVMfYnJ
 mOcchFdZJBJ9aZxKDkB8YQFQL/I+vD4hG/4J8HBb5xRBFImPOo325mAVE7FfOWz5JF
 OE8FQCMjkFIaw==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4Rwhmk16ygz6twr;
 Wed, 27 Sep 2023 18:25:41 +0200 (CEST)
From: darkpenguin <darkpenguin@posteo.de>
To: grub-devel@gnu.org
Cc: darkpenguin <darkpenguin@posteo.de>
Subject: [PATCH] Allow specifying the boot device by its label instead of UUID
Date: Wed, 27 Sep 2023 16:25:23 +0000
Message-Id: <20230927162523.664433-1-darkpenguin@posteo.de>
In-Reply-To: <2dc8c8a0-c52a-4a1d-8112-a3a628df1df6@gmx.de>
References: <2dc8c8a0-c52a-4a1d-8112-a3a628df1df6@gmx.de>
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

SGVyZSBpdCBpcywgYXMgYSBzaW5nbGUgcGF0Y2gsIGFuZCBpbiByZXBseSB0byB0aGUgY29ycmVz
cG9uZGluZyB0aHJlYWQgdGhpcyB0aW1lIQoKLS0tCiB1dGlsL2dydWItbWtjb25maWcuaW4gICAg
IHwgIDEgKwogdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiB8IDE0ICsrKysrKysrKysrLS0tCiB1
dGlsL2dydWIuZC8xMF9saW51eC5pbiAgIHwgIDMgKysrCiAzIGZpbGVzIGNoYW5nZWQsIDE1IGlu
c2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1rY29u
ZmlnLmluIGIvdXRpbC9ncnViLW1rY29uZmlnLmluCmluZGV4IDMyYzQ4MGRhZS4uZmI1MDAwZDNm
IDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtjb25maWcuaW4KKysrIGIvdXRpbC9ncnViLW1rY29u
ZmlnLmluCkBAIC0yNDQsNiArMjQ0LDcgQEAgZXhwb3J0IEdSVUJfREVGQVVMVCBcCiAgIEdSVUJf
RElTQUJMRV9VVUlEIFwKICAgR1JVQl9ESVNBQkxFX0xJTlVYX1VVSUQgXAogICBHUlVCX0RJU0FC
TEVfTElOVVhfUEFSVFVVSUQgXAorICBHUlVCX0VOQUJMRV9MSU5VWF9MQUJFTCBcCiAgIEdSVUJf
RElTQUJMRV9SRUNPVkVSWSBcCiAgIEdSVUJfVklERU9fQkFDS0VORCBcCiAgIEdSVUJfR0ZYTU9E
RSBcCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25maWdfbGliLmluIGIvdXRpbC9ncnViLW1r
Y29uZmlnX2xpYi5pbgppbmRleCAwODk1MzI4N2MuLmRkNzI2YzRiMyAxMDA2NDQKLS0tIGEvdXRp
bC9ncnViLW1rY29uZmlnX2xpYi5pbgorKysgYi91dGlsL2dydWItbWtjb25maWdfbGliLmluCkBA
IC0xNTgsMTQgKzE1OCwyMiBAQCBwcmVwYXJlX2dydWJfdG9fYWNjZXNzX2RldmljZSAoKQogICBm
aQogICBpZiBbICJ4JHtHUlVCX0RJU0FCTEVfVVVJRH0iICE9ICJ4dHJ1ZSIgXSAmJiBmc191dWlk
PSJgIiR7Z3J1Yl9wcm9iZX0iIC0tZGV2aWNlICRAIC0tdGFyZ2V0PWZzX3V1aWQgMj4gL2Rldi9u
dWxsYCIgOyB0aGVuCiAgICAgaGludHM9ImAiJHtncnViX3Byb2JlfSIgLS1kZXZpY2UgJEAgLS10
YXJnZXQ9aGludHNfc3RyaW5nIDI+IC9kZXYvbnVsbGAiIHx8IGhpbnRzPQorCisgICAgaWYgWyAi
eCR7R1JVQl9FTkFCTEVfTElOVVhfTEFCRUx9IiA9ICJ4dHJ1ZSIgXSBcCisgICAgICAgICYmIFsg
LWIgIi9kZXYvZGlzay9ieS1sYWJlbC8kKGJsa2lkIC1sIC10IFVVSUQ9JHtmc191dWlkfSAtcyBM
QUJFTCAtbyB2YWx1ZSkiIF07IHRoZW4KKyAgICAgIGRldmljZT0iLS1sYWJlbCAkKGJsa2lkIC1s
IC10IFVVSUQ9JHtmc191dWlkfSAtcyBMQUJFTCAtbyB2YWx1ZSkiCisgICAgZWxzZQorICAgICAg
ZGV2aWNlPSItLWZzLXV1aWQgJHtmc191dWlkfSIKKyAgICBmaQorCiAgICAgaWYgWyAieCRoaW50
cyIgIT0geCBdOyB0aGVuCiAgICAgICBlY2hvICJpZiBbIHhcJGZlYXR1cmVfcGxhdGZvcm1fc2Vh
cmNoX2hpbnQgPSB4eSBdOyB0aGVuIgotICAgICAgZWNobyAiICBzZWFyY2ggLS1uby1mbG9wcHkg
LS1mcy11dWlkIC0tc2V0PXJvb3QgJHtoaW50c30gJHtmc191dWlkfSIKKyAgICAgIGVjaG8gIiAg
c2VhcmNoIC0tbm8tZmxvcHB5IC0tc2V0PXJvb3QgJHtoaW50c30gJHtkZXZpY2V9IgogICAgICAg
ZWNobyAiZWxzZSIKLSAgICAgIGVjaG8gIiAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAt
LXNldD1yb290ICR7ZnNfdXVpZH0iCisgICAgICBlY2hvICIgIHNlYXJjaCAtLW5vLWZsb3BweSAt
LXNldD1yb290ICR7ZGV2aWNlfSIKICAgICAgIGVjaG8gImZpIgogICAgIGVsc2UKLSAgICAgIGVj
aG8gInNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAke2ZzX3V1aWR9Igor
ICAgICAgZWNobyAic2VhcmNoIC0tbm8tZmxvcHB5IC0tc2V0PXJvb3QgJHtkZXZpY2V9IgogICAg
IGZpCiAgIGZpCiAgIElGUz0iJG9sZF9pZnMiCmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8xMF9s
aW51eC5pbiBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCmluZGV4IGNjMzkzYmU3ZS4uMDRiOTcz
ZmU3IDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8xMF9saW51eC5pbgorKysgYi91dGlsL2dydWIu
ZC8xMF9saW51eC5pbgpAQCAtNjEsNiArNjEsOSBAQCBpZiAoIFsgIngke0dSVUJfREVWSUNFX1VV
SUR9IiA9ICJ4IiBdICYmIFsgIngke0dSVUJfREVWSUNFX1BBUlRVVUlEfSIgPSAieCIgXSApCiBl
bGlmIFsgIngke0dSVUJfREVWSUNFX1VVSUR9IiA9ICJ4IiBdIFwKICAgICB8fCBbICJ4JHtHUlVC
X0RJU0FCTEVfTElOVVhfVVVJRH0iID0gInh0cnVlIiBdOyB0aGVuCiAgIExJTlVYX1JPT1RfREVW
SUNFPVBBUlRVVUlEPSR7R1JVQl9ERVZJQ0VfUEFSVFVVSUR9CitlbGlmIFsgIngke0dSVUJfRU5B
QkxFX0xJTlVYX0xBQkVMfSIgPSAieHRydWUiIF0gXAorICAgICYmIFsgLWIgIi9kZXYvZGlzay9i
eS1sYWJlbC8kKGJsa2lkIC1sIC10IFVVSUQ9JHtHUlVCX0RFVklDRV9VVUlEfSAtcyBMQUJFTCAt
byB2YWx1ZSkiIF07IHRoZW4KKyAgTElOVVhfUk9PVF9ERVZJQ0U9TEFCRUw9IiQoYmxraWQgLWwg
LXQgVVVJRD0ke0dSVUJfREVWSUNFX1VVSUR9IC1zIExBQkVMIC1vIHZhbHVlKSIKIGVsc2UKICAg
TElOVVhfUk9PVF9ERVZJQ0U9VVVJRD0ke0dSVUJfREVWSUNFX1VVSUR9CiBmaQotLSAKMi4zMC4y
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
