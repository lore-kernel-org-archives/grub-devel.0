Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0951ECF3973
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 22:02:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srPEP-000220-Gp; Thu, 19 Sep 2024 18:02:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPEL-00021M-SP
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:02:30 -0400
Received: from 7.mo561.mail-out.ovh.net ([46.105.57.200])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPEI-0006Ci-W6
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:02:29 -0400
Received: from director10.ghost.mail-out.ovh.net (unknown [10.109.176.202])
 by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4X8qHy3vkXz1KGx
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 22:02:22 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-d8d89 (unknown [10.110.113.120])
 by director10.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E6DE11FD1D;
 Thu, 19 Sep 2024 22:02:21 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.99])
 by ghost-submission-55b549bf7b-d8d89 with ESMTPSA
 id 1Ei8Gm2f7GbDAAAAaGv47g
 (envelope-from <sergii.dmytruk@3mdeb.com>); Thu, 19 Sep 2024 22:02:21 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-99G0038f95777d-95d0-43cf-8c6f-e98d797a6f84,
 99C041162C0C259C77A0020EFE842F0BAA4C6341) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v2 2/8] i386/msr: Rename grub_msr_read() and grub_msr_write()
Date: Fri, 20 Sep 2024 01:02:06 +0300
Message-ID: <62838f1d2a6c8741a92749a0c3d5946068602e1c.1726782837.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.1
In-Reply-To: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 11488119703079138460
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudelvddgtdeiucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddvhedtpdefjedrheelrddugedvrdelleenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehiedupdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=u0H5vKaquGYwnvPXyCrg9dOHcLAj5NXcP1Mby2eXUq0=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1726783342; v=1;
 b=SjU5MWxMm3lt8q1RUkJx+1l9yO7s2MxRc8rf2OWwzREzowfotjiTE8ukSwAI25F0VKTOKs+7
 t3zKzLS7HLfK4x3VG672gwmCTEWInD6WiXz2UdMX8iF82cazZsRoRuzjBQrRl6KElkkWtaHMB8r
 6uxoGTPJCtx09KRElkWgjIgok8UvMMufqHJVeP6uPcE1lbwQIITEi2oOzLLdigKFrJLmBrdwev5
 QuSqleMG+2+bKp0zOVwN/TZSlSv+gPy2ErEXf1bBcXOE+BrD5FdF54zaUpdt181aZ0XPNXSYYi3
 dIDzCAEq3W3bhrl1lunY3vKDKNEa8g5qncDmCCvc8NBwA==
Received-SPF: pass client-ip=46.105.57.200;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=7.mo561.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

RnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClVzZSBtb3JlIG9i
dmlvdXMgbmFtZXMgd2hpY2ggbWF0Y2ggY29ycmVzcG9uZGluZyBpbnN0cnVjdGlvbnM6CiAqIGdy
dWJfbXNyX3JlYWQoKSAgPT4gZ3J1Yl9yZG1zcigpCiAqIGdydWJfbXNyX3dyaXRlKCkgPT4gZ3J1
Yl93cm1zcigpCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21k
ZWIuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMgfCAyICstCiBncnVi
LWNvcmUvY29tbWFuZHMvaTM4Ni93cm1zci5jIHwgMiArLQogaW5jbHVkZS9ncnViL2kzODYvbXNy
LmggICAgICAgICB8IDQgKystLQogMyBmaWxlcyBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3Iu
YyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMKaW5kZXggZmE0NjIyZjllLi44OWVj
ZTc2NTcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMKKysrIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYwpAQCAtNzYsNyArNzYsNyBAQCBncnViX2Nt
ZF9tc3JfcmVhZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoq
YXJndikKICAgaWYgKCpwdHIgIT0gJ1wwJykKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX0FSR1VNRU5ULCBOXygiaW52YWxpZCBhcmd1bWVudCIpKTsKIAotICB2YWx1ZSA9IGdy
dWJfbXNyX3JlYWQgKGFkZHIpOworICB2YWx1ZSA9IGdydWJfcmRtc3IgKGFkZHIpOwogCiAgIGlm
IChjdHh0LT5zdGF0ZVswXS5zZXQpCiAgICAgewpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2kzODYvd3Jtc3IuYyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMKaW5kZXgg
OGYzNTJmMjA1Li5jZjZiZjZjOGYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9pMzg2
L3dybXNyLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvd3Jtc3IuYwpAQCAtNzcsNyAr
NzcsNyBAQCBncnViX2NtZF9tc3Jfd3JpdGUgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0
ZV9fICgodW51c2VkKSksIGludCBhcmdjLCBjaGFyCiAgIGlmICgqcHRyICE9ICdcMCcpCiAgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImludmFsaWQgYXJn
dW1lbnQiKSk7CiAKLSAgZ3J1Yl9tc3Jfd3JpdGUgKGFkZHIsIHZhbHVlKTsKKyAgZ3J1Yl93cm1z
ciAoYWRkciwgdmFsdWUpOwogCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQpkaWZmIC0tZ2l0
IGEvaW5jbHVkZS9ncnViL2kzODYvbXNyLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaAppbmRl
eCA3YjUyYjVkNjEuLjRmYmExYjhlMCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvbXNy
LmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvbXNyLmgKQEAgLTI1LDcgKzI1LDcgQEAKICAqLwog
CiBzdGF0aWMgaW5saW5lIGdydWJfdWludDY0X3QKLWdydWJfbXNyX3JlYWQgKGdydWJfdWludDMy
X3QgbXNyX2lkKQorZ3J1Yl9yZG1zciAoZ3J1Yl91aW50MzJfdCBtc3JfaWQpCiB7CiAgIGdydWJf
dWludDMyX3QgbG93LCBoaWdoOwogCkBAIC0zNSw3ICszNSw3IEBAIGdydWJfbXNyX3JlYWQgKGdy
dWJfdWludDMyX3QgbXNyX2lkKQogfQogCiBzdGF0aWMgaW5saW5lIHZvaWQKLWdydWJfbXNyX3dy
aXRlKGdydWJfdWludDMyX3QgbXNyX2lkLCBncnViX3VpbnQ2NF90IG1zcl92YWx1ZSkKK2dydWJf
d3Jtc3IgKGdydWJfdWludDMyX3QgbXNyX2lkLCBncnViX3VpbnQ2NF90IG1zcl92YWx1ZSkKIHsK
ICAgZ3J1Yl91aW50MzJfdCBsb3cgPSBtc3JfdmFsdWUsIGhpZ2ggPSBtc3JfdmFsdWUgPj4gMzI7
CiAKLS0gCjIuNDYuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
