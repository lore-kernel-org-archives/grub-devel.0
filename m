Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 93407E77188
	for <grub-devel@archiver.kernel.org>; Mon, 30 Dec 2024 10:53:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tSDOG-0002ya-72; Mon, 30 Dec 2024 05:52:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chewi@gentoo.org>) id 1tSDOD-0002yB-Et
 for grub-devel@gnu.org; Mon, 30 Dec 2024 05:52:49 -0500
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <chewi@gentoo.org>) id 1tSDO8-0001VR-VC
 for grub-devel@gnu.org; Mon, 30 Dec 2024 05:52:47 -0500
From: James Le Cuirot <chewi@gentoo.org>
To: grub-devel@gnu.org
Cc: James Le Cuirot <jlecuirot@microsoft.com>
Subject: [PATCH] script/execute: Don't let trailing blank lines determine the
 return code
Date: Mon, 30 Dec 2024 10:52:23 +0000
Message-ID: <20241230105225.672563-1-chewi@gentoo.org>
X-Mailer: git-send-email 2.47.1
MIME-Version: 1.0
Received-SPF: pass client-ip=140.211.166.183; envelope-from=chewi@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

RnJvbTogSmFtZXMgTGUgQ3Vpcm90IDxqbGVjdWlyb3RAbWljcm9zb2Z0LmNvbT4KCmdydWJfc2Ny
aXB0X2V4ZWN1dGVfc291cmNlY29kZSgpIHBhcnNlcyBhbmQgZXhlY3V0ZXMgY29kZSBvbmUgbGlu
ZSBhdCBhCnRpbWUsIHVwZGF0aW5nIHRoZSByZXR1cm4gY29kZSBlYWNoIHRpbWUgYmVjYXVzZSBv
bmx5IHRoZSBsYXN0IGxpbmUKZGV0ZXJtaW5lcyB0aGUgZmluYWwgc3RhdHVzLiBIb3dldmVyLCB0
cmFpbGluZyBuZXcgbGluZXMgd2VyZSBhbHNvCmV4ZWN1dGVkLCBtYXNraW5nIGFueSBmYWlsdXJl
IG9uIHRoZSBwcmV2aW91cyBsaW5lLiBGaXggdGhpcyBieSBvbmx5CnRyeWluZyB0byBleGVjdXRl
IHRoZSBjb21tYW5kIHdoZW4gdGhlcmUgaXMgYWN0dWFsbHkgb25lIHByZXNlbnQuCgpUaGlzIGhh
cyBwcmVzdW1hYmx5IG5ldmVyIGJlZW4gbm90aWNlZCBiZWNhdXNlIHRoaXMgY29kZSBpcyBub3Qg
dXNlZCBieQpyZWd1bGFyIGZ1bmN0aW9ucywgb25seSBpbiBzcGVjaWFsIGNhc2VzIGxpa2UgZXZh
bCBhbmQgbWVudSBlbnRyaWVzLiBUaGUKbGF0dGVyIGdlbmVyYWxseSBkb24ndCByZXR1cm4gYXQg
YWxsLCBoYXZpbmcgYm9vdGVkIGFuIE9TLiBXaGVuIGZhaWxpbmcKdG8gYm9vdCwgdXBzdHJlYW0g
R1JVQiB0cmlnZ2VycyB0aGUgZmFsbGJhY2sgbWVjaGFuaXNtIHJlZ2FyZGxlc3Mgb2YgdGhlCnJl
dHVybiBjb2RlLgoKV2Ugbm90aWNlZCB0aGUgcHJvYmxlbSB3aGlsZSB1c2luZyBSZWQgSGF0J3Mg
cGF0Y2hlcywgd2hpY2ggY2hhbmdlIHRoaXMKYmVoYXZpb3VyIHRvIHRha2UgYWNjb3VudCBvZiB0
aGUgcmV0dXJuIGNvZGUuIEluIHRoYXQgY2FzZSwgYSBmYWlsdXJlCnRha2VzIHlvdSBiYWNrIHRv
IHRoZSBtZW51IHJhdGhlciB0aGFuIHRyaWdnZXJpbmcgYSBmYWxsYmFjay4KClNpZ25lZC1vZmYt
Ynk6IEphbWVzIExlIEN1aXJvdCA8amxlY3Vpcm90QG1pY3Jvc29mdC5jb20+Ci0tLQogZ3J1Yi1j
b3JlL3NjcmlwdC9leGVjdXRlLmMgfCAgNSArKysrLQogdGVzdHMvZ3J1Yl9zY3JpcHRfZXZhbC5p
biAgfCAxMCArKysrKysrKystCiAyIGZpbGVzIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKyksIDIg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3NjcmlwdC9leGVjdXRlLmMgYi9n
cnViLWNvcmUvc2NyaXB0L2V4ZWN1dGUuYwppbmRleCAxNGZmMDkwOTQuLjhjYjFlNzc5ZSAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL3NjcmlwdC9leGVjdXRlLmMKKysrIGIvZ3J1Yi1jb3JlL3Njcmlw
dC9leGVjdXRlLmMKQEAgLTg5Nyw3ICs4OTcsMTAgQEAgZ3J1Yl9zY3JpcHRfZXhlY3V0ZV9zb3Vy
Y2Vjb2RlIChjb25zdCBjaGFyICpzb3VyY2UpCiAJICBicmVhazsKIAl9CiAKLSAgICAgIHJldCA9
IGdydWJfc2NyaXB0X2V4ZWN1dGUgKHBhcnNlZF9zY3JpcHQpOworICAgICAgLyogRG9uJ3QgbGV0
IHRyYWlsaW5nIGJsYW5rIGxpbmVzIGRldGVybWluZSB0aGUgcmV0dXJuIGNvZGUuICAqLworICAg
ICAgaWYgKHBhcnNlZF9zY3JpcHQtPmNtZCkKKwlyZXQgPSBncnViX3NjcmlwdF9leGVjdXRlIChw
YXJzZWRfc2NyaXB0KTsKKwogICAgICAgZ3J1Yl9zY3JpcHRfZnJlZSAocGFyc2VkX3NjcmlwdCk7
CiAgICAgICBncnViX2ZyZWUgKGxpbmUpOwogICAgIH0KZGlmZiAtLWdpdCBhL3Rlc3RzL2dydWJf
c2NyaXB0X2V2YWwuaW4gYi90ZXN0cy9ncnViX3NjcmlwdF9ldmFsLmluCmluZGV4IGM5N2I3OGQ3
Ny4uOWM2MjExMDQyIDEwMDY0NAotLS0gYS90ZXN0cy9ncnViX3NjcmlwdF9ldmFsLmluCisrKyBi
L3Rlc3RzL2dydWJfc2NyaXB0X2V2YWwuaW4KQEAgLTMsNCArMywxMiBAQAogZXZhbCBlY2hvICJI
ZWxsbyB3b3JsZCIKIHZhbG5hbWU9dHN0CiBldmFsICR2YWxuYW1lPWhpCi1lY2hvICR0c3QKXCBO
byBuZXdsaW5lIGF0IGVuZCBvZiBmaWxlCitlY2hvICR0c3QKKworaWYgZXZhbCAiCitmYWxzZQor
IjsgdGhlbgorICBlY2hvIHNob3VsZCBoYXZlIGZhaWxlZAorZWxzZQorICBlY2hvIGZhaWxlZCBh
cyBleHBlY3RlZAorZmkKLS0gCjIuNDcuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
