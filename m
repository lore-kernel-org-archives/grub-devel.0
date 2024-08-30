Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B8BACA0FE8
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 12:29:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk0kv-0003Z4-Cm; Fri, 30 Aug 2024 08:29:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexxy@gentoo.org>) id 1sk0kt-0003YP-M7
 for grub-devel@gnu.org; Fri, 30 Aug 2024 08:29:31 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <alexxy@gentoo.org>) id 1sk0kr-0006Mz-Mh
 for grub-devel@gnu.org; Fri, 30 Aug 2024 08:29:31 -0400
From: alexxy@gentoo.org
To: grub-devel@gnu.org
Cc: Alexey Shvetsov <alexxy@gentoo.org>
Subject: [PATCH 1/1] fdt: allow to autogenerate entry for fdt files in grub.cfg
Date: Fri, 30 Aug 2024 15:28:37 +0300
Message-ID: <20240830122837.3797787-2-alexxy@gentoo.org>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20240830122837.3797787-1-alexxy@gentoo.org>
References: <20240830122837.3797787-1-alexxy@gentoo.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=140.211.166.183; envelope-from=alexxy@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

RnJvbTogQWxleGV5IFNodmV0c292IDxhbGV4eHlAZ2VudG9vLm9yZz4KClNvbWUgcGxhdGZvcm1z
IGxpa2UgYXJtLCBhcm02NCwgcmlzY3YgYW5kIG90aGVyIG5lZWQgZmR0IGZpbGVzIHRvIGJvb3Qu
ClRoaXMgY2hhbmdlIGFsbG93IHRvIGF1dG9nZW5lcmF0ZSBlbnRyeSBmb3IgdGhlbSBpZiBHUlVC
X0RFRkFVTFRfRFRCIGlzCnNldAoKU2lnbmVkLW9mZi1ieTogQWxleGV5IFNodmV0c292IDxhbGV4
eHlAZ2VudG9vLm9yZz4KLS0tCiB1dGlsL2dydWItbWtjb25maWcuaW4gICB8ICAzICsrLQogdXRp
bC9ncnViLmQvMTBfbGludXguaW4gfCAxNCArKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2Vk
LCAxNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnVi
LW1rY29uZmlnLmluIGIvdXRpbC9ncnViLW1rY29uZmlnLmluCmluZGV4IDMyYzQ4MGRhZS4uZDFi
ZjQ5ODNiIDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtjb25maWcuaW4KKysrIGIvdXRpbC9ncnVi
LW1rY29uZmlnLmluCkBAIC0yNTUsNyArMjU1LDggQEAgZXhwb3J0IEdSVUJfREVGQVVMVCBcCiAg
IEdSVUJfRU5BQkxFX0NSWVBUT0RJU0sgXAogICBHUlVCX0JBRFJBTSBcCiAgIEdSVUJfT1NfUFJP
QkVSX1NLSVBfTElTVCBcCi0gIEdSVUJfRElTQUJMRV9TVUJNRU5VCisgIEdSVUJfRElTQUJMRV9T
VUJNRU5VIFwKKyAgR1JVQl9ERUZBVUxUX0RUQgogCiBpZiB0ZXN0ICJ4JHtncnViX2NmZ30iICE9
ICJ4IjsgdGhlbgogICBybSAtZiAiJHtncnViX2NmZ30ubmV3IgpkaWZmIC0tZ2l0IGEvdXRpbC9n
cnViLmQvMTBfbGludXguaW4gYi91dGlsL2dydWIuZC8xMF9saW51eC5pbgppbmRleCBjYzM5M2Jl
N2UuLmRiZDlhOTE1NSAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4KKysrIGIv
dXRpbC9ncnViLmQvMTBfbGludXguaW4KQEAgLTE0NCw2ICsxNDQsMTIgQEAgbGludXhfZW50cnkg
KCkKICAgc2VkICJzL14vJHN1Ym1lbnVfaW5kZW50YXRpb24vIiA8PCBFT0YKIAllY2hvCSckKGVj
aG8gIiRtZXNzYWdlIiB8IGdydWJfcXVvdGUpJwogCWxpbnV4CSR7cmVsX2Rpcm5hbWV9LyR7YmFz
ZW5hbWV9IHJvb3Q9JHtsaW51eF9yb290X2RldmljZV90aGlzdmVyc2lvbn0gcm8gJHthcmdzfQor
RU9GCisgIGlmIHRlc3QgLW4gIiR7ZmR0fSIgOyB0aGVuCisgICAgIG1lc3NhZ2U9IiQoZ2V0dGV4
dF9wcmludGYgIkxvYWRpbmcgZmR0IC4uLiIpIgorICAgICBzZWQgInMvXi8kc3VibWVudV9pbmRl
bnRhdGlvbi8iIDw8IEVPRgorICAgICAgICBlY2hvICAgICckKGVjaG8gIiRtZXNzYWdlIiB8IGdy
dWJfcXVvdGUpJworICAgICAgICBkZXZpY2V0cmVlICAgICAgJHtyZWxfZGlybmFtZX0vJHtmZHR9
CiBFT0YKICAgaWYgdGVzdCAtbiAiJHtpbml0cmR9IiA7IHRoZW4KICAgICAjIFRSQU5TTEFUT1JT
OiByYW1kaXNrIGlzbid0IGlkZW50aWZpZXIuIFNob3VsZCBiZSB0cmFuc2xhdGVkLgpAQCAtMjUw
LDYgKzI1NiwxNCBAQCBmb3IgbGludXggaW4gJHtyZXZlcnNlX3NvcnRlZF9saXN0fTsgZG8KICAg
ICBnZXR0ZXh0X3ByaW50ZiAiRm91bmQgaW5pdHJkIGltYWdlOiAlc1xuIiAiJChlY2hvICRpbml0
cmRfZGlzcGxheSkiID4mMgogICBmaQogCisgIGZkdD0KKyAgZm9yIGkgaW4gImR0Yi0ke3ZlcnNp
b259IiAiZHRiLSR7YWx0X3ZlcnNpb259IiAiZHRicy8ke3ZlcnNpb259IjsgZG8KKyAgICBpZiB0
ZXN0IC1mICIke2Rpcm5hbWV9LyR7aX0vJHtHUlVCX0RFRkFVTFRfRFRCfSIgOyB0aGVuCisgICAg
ICBmZHQ9IiR7aX0vJHtHUlVCX0RFRkFVTFRfRFRCfSIKKyAgICAgIGJyZWFrCisgICAgZmkKKyAg
ZG9uZQorCiAgIGNvbmZpZz0KICAgZm9yIGkgaW4gIiR7ZGlybmFtZX0vY29uZmlnLSR7dmVyc2lv
bn0iICIke2Rpcm5hbWV9L2NvbmZpZy0ke2FsdF92ZXJzaW9ufSIgIi9ldGMva2VybmVscy9rZXJu
ZWwtY29uZmlnLSR7dmVyc2lvbn0iIDsgZG8KICAgICBpZiB0ZXN0IC1lICIke2l9IiA7IHRoZW4K
LS0gCjIuNDUuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
