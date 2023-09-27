Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E98C1E810D0
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 11:15:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlSVL-00046i-Sm; Wed, 27 Sep 2023 07:14:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlSVI-00042P-P6
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:14:52 -0400
Received: from mout01.posteo.de ([185.67.36.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlSVH-0005zJ-3h
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:14:52 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout01.posteo.de (Postfix) with ESMTPS id 8340D240029
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 13:14:47 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695813287; bh=CrrvdkygCY+KXhvDHanIxFaFKQ0wIIAstIKMRBVowW0=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version:
 Content-Transfer-Encoding:From;
 b=f1F9vVGqgfYbJmfV42SXLzCoaUQcahtr3dag9nxqH8CIJ66nD7wvwnbcgq5d2KOHZ
 YCodPCgA397lSpR1DBQej3ZkmShb5xp1u4rsMB2tvivnx7csUqq73ZhR0H9cBotPpO
 +YBus9X7V+Jkm6V5tcHGZEIujMuEVhhIUGh/lzzI2dIthjy+A+ut1o5YOJFMPQqqbV
 NoFXGHBovEbctk+iSnm5lP6pCUrQtBu6/rDaxcR3W1WFdpq77v8c7l2LBFNMg2omdJ
 wULObVL12NiLRPImUUa8ny/+Hi29scoo4LgqjwYSYSSMK4NdQFUkBsrMUFTlMaXNbD
 qVUUwLDM0lY4Q==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RwYsy274tz9s2p;
 Wed, 27 Sep 2023 13:14:46 +0200 (CEST)
From: darkpenguin <darkpenguin@posteo.de>
To: grub-devel@gnu.org
Cc: xxc3ncoredxx@gmail.com, phcoder@gmail.com, nvinson234@gmail.com,
 dkiper@net-space.pl, darkpenguin <darkpenguin@posteo.de>
Subject: [PATCH 2/2] Use GRUB_ENABLE_LINUX_LABEL=true instead of
 GRUB_DISABLE_LINUX_UUID=LABEL
Date: Wed, 27 Sep 2023 11:13:35 +0000
Message-Id: <20230927111335.650395-3-darkpenguin@posteo.de>
In-Reply-To: <20230927111335.650395-1-darkpenguin@posteo.de>
References: <20230927111335.650395-1-darkpenguin@posteo.de>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.67.36.65; envelope-from=darkpenguin@posteo.de;
 helo=mout01.posteo.de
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

LS0tCiB1dGlsL2dydWItbWtjb25maWcuaW4gICAgIHwgMSArCiB1dGlsL2dydWItbWtjb25maWdf
bGliLmluIHwgMiArLQogdXRpbC9ncnViLmQvMTBfbGludXguaW4gICB8IDIgKy0KIDMgZmlsZXMg
Y2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0
aWwvZ3J1Yi1ta2NvbmZpZy5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgppbmRleCAzMmM0ODBk
YWUuLmZiNTAwMGQzZiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnLmluCisrKyBiL3V0
aWwvZ3J1Yi1ta2NvbmZpZy5pbgpAQCAtMjQ0LDYgKzI0NCw3IEBAIGV4cG9ydCBHUlVCX0RFRkFV
TFQgXAogICBHUlVCX0RJU0FCTEVfVVVJRCBcCiAgIEdSVUJfRElTQUJMRV9MSU5VWF9VVUlEIFwK
ICAgR1JVQl9ESVNBQkxFX0xJTlVYX1BBUlRVVUlEIFwKKyAgR1JVQl9FTkFCTEVfTElOVVhfTEFC
RUwgXAogICBHUlVCX0RJU0FCTEVfUkVDT1ZFUlkgXAogICBHUlVCX1ZJREVPX0JBQ0tFTkQgXAog
ICBHUlVCX0dGWE1PREUgXApkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiBi
L3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KaW5kZXggYmQ0M2JjMDFkLi5kZDcyNmM0YjMgMTAw
NjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KKysrIGIvdXRpbC9ncnViLW1rY29u
ZmlnX2xpYi5pbgpAQCAtMTU5LDcgKzE1OSw3IEBAIHByZXBhcmVfZ3J1Yl90b19hY2Nlc3NfZGV2
aWNlICgpCiAgIGlmIFsgIngke0dSVUJfRElTQUJMRV9VVUlEfSIgIT0gInh0cnVlIiBdICYmIGZz
X3V1aWQ9ImAiJHtncnViX3Byb2JlfSIgLS1kZXZpY2UgJEAgLS10YXJnZXQ9ZnNfdXVpZCAyPiAv
ZGV2L251bGxgIiA7IHRoZW4KICAgICBoaW50cz0iYCIke2dydWJfcHJvYmV9IiAtLWRldmljZSAk
QCAtLXRhcmdldD1oaW50c19zdHJpbmcgMj4gL2Rldi9udWxsYCIgfHwgaGludHM9CiAKLSAgICBp
ZiBbICJ4JHtHUlVCX0RJU0FCTEVfTElOVVhfVVVJRH0iID0gInhMQUJFTCIgXSBcCisgICAgaWYg
WyAieCR7R1JVQl9FTkFCTEVfTElOVVhfTEFCRUx9IiA9ICJ4dHJ1ZSIgXSBcCiAgICAgICAgICYm
IFsgLWIgIi9kZXYvZGlzay9ieS1sYWJlbC8kKGJsa2lkIC1sIC10IFVVSUQ9JHtmc191dWlkfSAt
cyBMQUJFTCAtbyB2YWx1ZSkiIF07IHRoZW4KICAgICAgIGRldmljZT0iLS1sYWJlbCAkKGJsa2lk
IC1sIC10IFVVSUQ9JHtmc191dWlkfSAtcyBMQUJFTCAtbyB2YWx1ZSkiCiAgICAgZWxzZQpkaWZm
IC0tZ2l0IGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4gYi91dGlsL2dydWIuZC8xMF9saW51eC5p
bgppbmRleCBkMjlhMDA0ZTMuLjA0Yjk3M2ZlNyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMTBf
bGludXguaW4KKysrIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4KQEAgLTYxLDcgKzYxLDcgQEAg
aWYgKCBbICJ4JHtHUlVCX0RFVklDRV9VVUlEfSIgPSAieCIgXSAmJiBbICJ4JHtHUlVCX0RFVklD
RV9QQVJUVVVJRH0iID0gIngiIF0gKQogZWxpZiBbICJ4JHtHUlVCX0RFVklDRV9VVUlEfSIgPSAi
eCIgXSBcCiAgICAgfHwgWyAieCR7R1JVQl9ESVNBQkxFX0xJTlVYX1VVSUR9IiA9ICJ4dHJ1ZSIg
XTsgdGhlbgogICBMSU5VWF9ST09UX0RFVklDRT1QQVJUVVVJRD0ke0dSVUJfREVWSUNFX1BBUlRV
VUlEfQotZWxpZiBbICJ4JHtHUlVCX0RJU0FCTEVfTElOVVhfVVVJRH0iID0gInhMQUJFTCIgXSBc
CitlbGlmIFsgIngke0dSVUJfRU5BQkxFX0xJTlVYX0xBQkVMfSIgPSAieHRydWUiIF0gXAogICAg
ICYmIFsgLWIgIi9kZXYvZGlzay9ieS1sYWJlbC8kKGJsa2lkIC1sIC10IFVVSUQ9JHtHUlVCX0RF
VklDRV9VVUlEfSAtcyBMQUJFTCAtbyB2YWx1ZSkiIF07IHRoZW4KICAgTElOVVhfUk9PVF9ERVZJ
Q0U9TEFCRUw9IiQoYmxraWQgLWwgLXQgVVVJRD0ke0dSVUJfREVWSUNFX1VVSUR9IC1zIExBQkVM
IC1vIHZhbHVlKSIKIGVsc2UKLS0gCjIuMzAuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
