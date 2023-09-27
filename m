Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4D8CE810D0
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 11:14:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlSVK-00042y-6f; Wed, 27 Sep 2023 07:14:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlSVJ-00042W-1f
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:14:53 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlSVB-0005zC-CX
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:14:52 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 3E87A240103
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 13:14:43 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695813283; bh=mv3VWigwCpQLW1N/j+11AQE7cw2NDRX5sLFPmc8Wggc=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version:
 Content-Transfer-Encoding:From;
 b=fuQgbvt/FEIuOhgOBC8963adjk/G2UO+2Tu9nkDKxj21bJItlxqAy1Tb0DElPUk5T
 7YbCN6kNumAgWHiTuTnr+sIDlqXmqJL5kPF3h1ggg+sKWl5maavxv2D1gT9X47WfoH
 trNnuVlHf4ndcHOyRrRq0u9EUaYZ2k1MMwAOdg51jRLj2gSXmj1B1YvIQoglGU9hc7
 kwEqOMEpDUyAl+gSRPkS6ZWtCo+5qyM9H4iBk3EbWepjUfyJgv7PBkhndgtJUJa7Pz
 a8lOR/oSZR2+Z4Q/QK7fhrSShibYcrYhc1f+Ra1bBdkzqW9x7epKY7l4irPaFP5YrD
 NxWpUdX+nrxRg==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RwYst1VTDz9s1c;
 Wed, 27 Sep 2023 13:14:42 +0200 (CEST)
From: darkpenguin <darkpenguin@posteo.de>
To: grub-devel@gnu.org
Cc: xxc3ncoredxx@gmail.com, phcoder@gmail.com, nvinson234@gmail.com,
 dkiper@net-space.pl, darkpenguin <darkpenguin@posteo.de>
Subject: [PATCH 1/2] Allow specifying the boot device by its label instead of
 UUID
Date: Wed, 27 Sep 2023 11:13:34 +0000
Message-Id: <20230927111335.650395-2-darkpenguin@posteo.de>
In-Reply-To: <20230927111335.650395-1-darkpenguin@posteo.de>
References: <20230927111335.650395-1-darkpenguin@posteo.de>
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

LS0tCiB1dGlsL2dydWItbWtjb25maWdfbGliLmluIHwgMTQgKysrKysrKysrKystLS0KIHV0aWwv
Z3J1Yi5kLzEwX2xpbnV4LmluICAgfCAgMyArKysKIDIgZmlsZXMgY2hhbmdlZCwgMTQgaW5zZXJ0
aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25maWdf
bGliLmluIGIvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgppbmRleCAwODk1MzI4N2MuLmJkNDNi
YzAxZCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgorKysgYi91dGlsL2dy
dWItbWtjb25maWdfbGliLmluCkBAIC0xNTgsMTQgKzE1OCwyMiBAQCBwcmVwYXJlX2dydWJfdG9f
YWNjZXNzX2RldmljZSAoKQogICBmaQogICBpZiBbICJ4JHtHUlVCX0RJU0FCTEVfVVVJRH0iICE9
ICJ4dHJ1ZSIgXSAmJiBmc191dWlkPSJgIiR7Z3J1Yl9wcm9iZX0iIC0tZGV2aWNlICRAIC0tdGFy
Z2V0PWZzX3V1aWQgMj4gL2Rldi9udWxsYCIgOyB0aGVuCiAgICAgaGludHM9ImAiJHtncnViX3By
b2JlfSIgLS1kZXZpY2UgJEAgLS10YXJnZXQ9aGludHNfc3RyaW5nIDI+IC9kZXYvbnVsbGAiIHx8
IGhpbnRzPQorCisgICAgaWYgWyAieCR7R1JVQl9ESVNBQkxFX0xJTlVYX1VVSUR9IiA9ICJ4TEFC
RUwiIF0gXAorICAgICAgICAmJiBbIC1iICIvZGV2L2Rpc2svYnktbGFiZWwvJChibGtpZCAtbCAt
dCBVVUlEPSR7ZnNfdXVpZH0gLXMgTEFCRUwgLW8gdmFsdWUpIiBdOyB0aGVuCisgICAgICBkZXZp
Y2U9Ii0tbGFiZWwgJChibGtpZCAtbCAtdCBVVUlEPSR7ZnNfdXVpZH0gLXMgTEFCRUwgLW8gdmFs
dWUpIgorICAgIGVsc2UKKyAgICAgIGRldmljZT0iLS1mcy11dWlkICR7ZnNfdXVpZH0iCisgICAg
ZmkKKwogICAgIGlmIFsgIngkaGludHMiICE9IHggXTsgdGhlbgogICAgICAgZWNobyAiaWYgWyB4
XCRmZWF0dXJlX3BsYXRmb3JtX3NlYXJjaF9oaW50ID0geHkgXTsgdGhlbiIKLSAgICAgIGVjaG8g
IiAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290ICR7aGludHN9ICR7ZnNf
dXVpZH0iCisgICAgICBlY2hvICIgIHNlYXJjaCAtLW5vLWZsb3BweSAtLXNldD1yb290ICR7aGlu
dHN9ICR7ZGV2aWNlfSIKICAgICAgIGVjaG8gImVsc2UiCi0gICAgICBlY2hvICIgIHNlYXJjaCAt
LW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAke2ZzX3V1aWR9IgorICAgICAgZWNobyAi
ICBzZWFyY2ggLS1uby1mbG9wcHkgLS1zZXQ9cm9vdCAke2RldmljZX0iCiAgICAgICBlY2hvICJm
aSIKICAgICBlbHNlCi0gICAgICBlY2hvICJzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0t
c2V0PXJvb3QgJHtmc191dWlkfSIKKyAgICAgIGVjaG8gInNlYXJjaCAtLW5vLWZsb3BweSAtLXNl
dD1yb290ICR7ZGV2aWNlfSIKICAgICBmaQogICBmaQogICBJRlM9IiRvbGRfaWZzIgpkaWZmIC0t
Z2l0IGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4gYi91dGlsL2dydWIuZC8xMF9saW51eC5pbgpp
bmRleCBjYzM5M2JlN2UuLmQyOWEwMDRlMyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMTBfbGlu
dXguaW4KKysrIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4KQEAgLTYxLDYgKzYxLDkgQEAgaWYg
KCBbICJ4JHtHUlVCX0RFVklDRV9VVUlEfSIgPSAieCIgXSAmJiBbICJ4JHtHUlVCX0RFVklDRV9Q
QVJUVVVJRH0iID0gIngiIF0gKQogZWxpZiBbICJ4JHtHUlVCX0RFVklDRV9VVUlEfSIgPSAieCIg
XSBcCiAgICAgfHwgWyAieCR7R1JVQl9ESVNBQkxFX0xJTlVYX1VVSUR9IiA9ICJ4dHJ1ZSIgXTsg
dGhlbgogICBMSU5VWF9ST09UX0RFVklDRT1QQVJUVVVJRD0ke0dSVUJfREVWSUNFX1BBUlRVVUlE
fQorZWxpZiBbICJ4JHtHUlVCX0RJU0FCTEVfTElOVVhfVVVJRH0iID0gInhMQUJFTCIgXSBcCisg
ICAgJiYgWyAtYiAiL2Rldi9kaXNrL2J5LWxhYmVsLyQoYmxraWQgLWwgLXQgVVVJRD0ke0dSVUJf
REVWSUNFX1VVSUR9IC1zIExBQkVMIC1vIHZhbHVlKSIgXTsgdGhlbgorICBMSU5VWF9ST09UX0RF
VklDRT1MQUJFTD0iJChibGtpZCAtbCAtdCBVVUlEPSR7R1JVQl9ERVZJQ0VfVVVJRH0gLXMgTEFC
RUwgLW8gdmFsdWUpIgogZWxzZQogICBMSU5VWF9ST09UX0RFVklDRT1VVUlEPSR7R1JVQl9ERVZJ
Q0VfVVVJRH0KIGZpCi0tIAoyLjMwLjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
