Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 40D22EC8748
	for <grub-devel@archiver.kernel.org>; Sun, 10 Sep 2023 09:30:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qfGm2-0002vI-AH; Sun, 10 Sep 2023 05:30:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfGm0-0002sd-Ml
 for grub-devel@gnu.org; Sun, 10 Sep 2023 05:30:32 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfGly-0006rp-1X
 for grub-devel@gnu.org; Sun, 10 Sep 2023 05:30:32 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 24F58240101
 for <grub-devel@gnu.org>; Sun, 10 Sep 2023 11:30:28 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1694338228; bh=KBvDtNyNEi8bZ+gCaxhQy1k+6/4FX4hU1BQssA3+DME=;
 h=To:From:Subject:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=jn6j3unKazGXnYhl+fXAb8EDmFBwErxsQ2DhcVFCsfdNTMaAgGXBm7MFjVT3lA/T/
 o4GQF+BYd7e103ehRgj4uiJiSBBmoRrg503bKKsOMzEOIx9Z9X8cS+sYRa9dF4vk3B
 CTu1oBgz6/yOzS6R9FzYFTYfST1KR4V+OSBrBawa57YlMdfjHFjUDHJdYU0lbXpe64
 +pU2GKPVq4LNPcfZcOh6htD7BLhPc0A263OoxTyCd7MkW2RlHpaZY3qdXn3Q12PNI8
 KLPS9Fr12bUczb4mWBqvP3NKf/l1+5Rt1YiO8qcWxD1pl07H3JGMFAL6DyKb1uBnDq
 5YOo9yAYvuPew==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4Rk4MR5F8Kz6twx
 for <grub-devel@gnu.org>; Sun, 10 Sep 2023 11:30:27 +0200 (CEST)
To: grub-devel@gnu.org
From: darkpenguin <darkpenguin@posteo.de>
Subject: [PATCH] Add support for specifying the boot device by label
Message-ID: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
Date: Sun, 10 Sep 2023 09:30:24 +0000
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

U3BlY2lmeWluZyB0aGUgYm9vdCBkZXZpY2UgYnkgaXRzIGxhYmVsIHJhdGhlciB0aGFuIGl0cyBV
VUlEIGNhbiBiZQpwcmV0dHkgdXNlZnVsIGluIHZhcmlvdXMgc2l0dWF0aW9ucyAoZS5nLiBtdWx0
aXBsZSB0ZXN0IFZNcykuCgpUaGlzIG1pZ2h0IGhhdmUgdG8gYmUgYWRhcHRlZCBhIGxpdHRsZSB0
byBtZWV0IHRoZSBjb2Rpbmcgc3RhbmRhcmRzIEknbQpub3QgZmFtaWxpYXIgd2l0aC4gUGxlYXNl
IGZlZWwgZnJlZSB0byBpbXByb3ZlIGl0IGluIGFueSB3YXkgeW91IHdhbnQuCgpUaGlzIHBhdGNo
IHdvcmtzIGZvciBtZSBvbiBhbiBvbGRlciB2ZXJzaW9uIG9mIGdydWIyICg9Mi4wNi0xMyBpbiBE
ZWJpYW4KQm9va3dvcm0pLCBidXQgaXQncyByYXRoZXIgdHJpdmlhbCwgYW5kIG9ubHkgdG91Y2hl
cyB0d28gcGFydHMgdGhhdCBhcmUKb3RoZXJ3aXNlIHVudG91Y2hlZCBmb3IgYWdlcy4KCi0gU3Bl
Y2lmeSAiR1JVQl9ESVNBQkxFX0xJTlVYX1VVSUQ9TEFCRUwiIGluIC9ldGMvZGVmYXVsdC9ncnVi
Ci0gSXQgd2lsbCBhdHRlbXB0IHRvIHVzZSBhIGxhYmVsIGluc3RlYWQgb2YgVVVJRAotIElmIGEg
ZGV2aWNlIHdpdGggdGhlIG5lY2Vzc2FyeSBsYWJlbCBpcyBub3QgZm91bmQgaW4KL2Rldi9kaXNr
L2J5LWxhYmVsLyAsIGl0IGZhbGxzIGJhY2sgdG8gdXNpbmcgVVVJRAotIElmIHlvdSBqdXN0IGFz
c2lnbmVkIG5ldyBsYWJlbHMsIHJ1biAncGFydHByb2JlJyB0byBwb3B1bGF0ZQovZGV2L2Rpc2sv
YnktbGFiZWwvIHByb3Blcmx5CgpUaGUgZGVjaXNpb24gdG8gcmV1c2UgR1JVQl9ESVNBQkxFX0xJ
TlVYX1VVSUQgd2FzIGJlY2F1c2U6CjEpIFRoaXMgaXMgbW9yZSBvZiBhbiBhZGRpdGlvbiBvbiB0
b3Agb2YgVVVJRCByYXRoZXIgdGhhbiAiZGlzYWJsaW5nIgppdCwgaXQgc3RpbGwgdXNlcyBVVUlE
IGludGVybmFsbHksIGFuZCBpdCBmYWxscyBiYWNrIHRvIFVVSUQKMikgSSBjb3VsZCBub3QgY29t
ZSB1cCB3aXRoIGEgYmV0dGVyIHdheSB0byBkbyBpdAozKSBJIGNvdWxkIG5vdCBmaWd1cmUgb3V0
IGhvdyB0byBzb3VyY2Ugb3RoZXIgdmFyaWFibGVzIGZyb20KL2V0Yy9kZWZhdWx0cy9ncnViIGFu
ZCB3aHkgbm90IGFsbCBvZiB0aGVtIGFyZSB0aGVyZS4gOikKCgotLS0KZGlmZiAtLWdpdCBhL3V0
aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gYi91dGlsL2dydWItbWtjb25maWdfbGliLmluCmluZGV4
IDA4OTUzMjguLmJkNDNiYzAgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4K
KysrIGIvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgpAQCAtMTU4LDE0ICsxNTgsMjIgQEAgcHJl
cGFyZV9ncnViX3RvX2FjY2Vzc19kZXZpY2UgKCkKICAgZmkKICAgaWYgWyAieCR7R1JVQl9ESVNB
QkxFX1VVSUR9IiAhPSAieHRydWUiIF0gJiYKZnNfdXVpZD0iYCIke2dydWJfcHJvYmV9IiAtLWRl
dmljZSAkQCAtLXRhcmdldD1mc191dWlkIDI+IC9kZXYvbnVsbGAiIDsgdGhlbgogICAgIGhpbnRz
PSJgIiR7Z3J1Yl9wcm9iZX0iIC0tZGV2aWNlICRAIC0tdGFyZ2V0PWhpbnRzX3N0cmluZyAyPgov
ZGV2L251bGxgIiB8fCBoaW50cz0KKworICAgIGlmIFsgIngke0dSVUJfRElTQUJMRV9MSU5VWF9V
VUlEfSIgPSAieExBQkVMIiBdIFwKKyAgICAgICAgJiYgWyAtYiAiL2Rldi9kaXNrL2J5LWxhYmVs
LyQoYmxraWQgLWwgLXQgVVVJRD0ke2ZzX3V1aWR9IC1zCkxBQkVMIC1vIHZhbHVlKSIgXTsgdGhl
bgorICAgICAgZGV2aWNlPSItLWxhYmVsICQoYmxraWQgLWwgLXQgVVVJRD0ke2ZzX3V1aWR9IC1z
IExBQkVMIC1vIHZhbHVlKSIKKyAgICBlbHNlCisgICAgICBkZXZpY2U9Ii0tZnMtdXVpZCAke2Zz
X3V1aWR9IgorICAgIGZpCisKICAgICBpZiBbICJ4JGhpbnRzIiAhPSB4IF07IHRoZW4KICAgICAg
IGVjaG8gImlmIFsgeFwkZmVhdHVyZV9wbGF0Zm9ybV9zZWFyY2hfaGludCA9IHh5IF07IHRoZW4i
Ci0gICAgICBlY2hvICIgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAk
e2hpbnRzfSAke2ZzX3V1aWR9IgorICAgICAgZWNobyAiICBzZWFyY2ggLS1uby1mbG9wcHkgLS1z
ZXQ9cm9vdCAke2hpbnRzfSAke2RldmljZX0iCiAgICAgICBlY2hvICJlbHNlIgotICAgICAgZWNo
byAiICBzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgJHtmc191dWlkfSIK
KyAgICAgIGVjaG8gIiAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tc2V0PXJvb3QgJHtkZXZpY2V9Igog
ICAgICAgZWNobyAiZmkiCiAgICAgZWxzZQotICAgICAgZWNobyAic2VhcmNoIC0tbm8tZmxvcHB5
IC0tZnMtdXVpZCAtLXNldD1yb290ICR7ZnNfdXVpZH0iCisgICAgICBlY2hvICJzZWFyY2ggLS1u
by1mbG9wcHkgLS1zZXQ9cm9vdCAke2RldmljZX0iCiAgICAgZmkKICAgZmkKICAgSUZTPSIkb2xk
X2lmcyIKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIGIvdXRpbC9ncnViLmQv
MTBfbGludXguaW4KaW5kZXggY2MzOTNiZS4uZDI5YTAwNCAxMDA2NDQKLS0tIGEvdXRpbC9ncnVi
LmQvMTBfbGludXguaW4KKysrIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4KQEAgLTYxLDYgKzYx
LDkgQEAgaWYgKCBbICJ4JHtHUlVCX0RFVklDRV9VVUlEfSIgPSAieCIgXSAmJiBbCiJ4JHtHUlVC
X0RFVklDRV9QQVJUVVVJRH0iID0gIngiIF0gKQogZWxpZiBbICJ4JHtHUlVCX0RFVklDRV9VVUlE
fSIgPSAieCIgXSBcCiAgICAgfHwgWyAieCR7R1JVQl9ESVNBQkxFX0xJTlVYX1VVSUR9IiA9ICJ4
dHJ1ZSIgXTsgdGhlbgogICBMSU5VWF9ST09UX0RFVklDRT1QQVJUVVVJRD0ke0dSVUJfREVWSUNF
X1BBUlRVVUlEfQorZWxpZiBbICJ4JHtHUlVCX0RJU0FCTEVfTElOVVhfVVVJRH0iID0gInhMQUJF
TCIgXSBcCisgICAgJiYgWyAtYiAiL2Rldi9kaXNrL2J5LWxhYmVsLyQoYmxraWQgLWwgLXQgVVVJ
RD0ke0dSVUJfREVWSUNFX1VVSUR9Ci1zIExBQkVMIC1vIHZhbHVlKSIgXTsgdGhlbgorICBMSU5V
WF9ST09UX0RFVklDRT1MQUJFTD0iJChibGtpZCAtbCAtdCBVVUlEPSR7R1JVQl9ERVZJQ0VfVVVJ
RH0gLXMKTEFCRUwgLW8gdmFsdWUpIgogZWxzZQogICBMSU5VWF9ST09UX0RFVklDRT1VVUlEPSR7
R1JVQl9ERVZJQ0VfVVVJRH0KIGZpCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
