Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 686BDCFB424
	for <grub-devel@archiver.kernel.org>; Sun,  6 Oct 2024 14:16:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxS2e-0002SQ-RL; Sun, 06 Oct 2024 10:15:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1sxS2d-0002RW-K1
 for grub-devel@gnu.org; Sun, 06 Oct 2024 10:15:23 -0400
Received: from 19.mo550.mail-out.ovh.net ([178.32.97.206])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1sxS2b-00011j-Hm
 for grub-devel@gnu.org; Sun, 06 Oct 2024 10:15:23 -0400
Received: from director1.ghost.mail-out.ovh.net (unknown [10.108.17.88])
 by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4XM4732FSLz1Y0P
 for <grub-devel@gnu.org>; Sun,  6 Oct 2024 14:15:11 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-hngvr (unknown [10.110.101.87])
 by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id A5B2C1FD47;
 Sun,  6 Oct 2024 14:15:10 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.109])
 by ghost-submission-55b549bf7b-hngvr with ESMTPSA
 id mD9gGm6bAmdxNhkASwEckg
 (envelope-from <sergii.dmytruk@3mdeb.com>); Sun, 06 Oct 2024 14:15:10 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-109S003342f8e19-133a-434e-b984-371ea439c97d,
 51AD38A300CCEBEC0E61DDD3261F05675D51764D) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 trenchboot-devel@googlegroups.com
Subject: [PATCH v4 2/6] i386/msr: Rename grub_msr_read() and grub_msr_write()
Date: Sun,  6 Oct 2024 17:14:43 +0300
Message-ID: <cbd2549955438f63791a6414371e98e8d31dd913.1728219382.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.2
In-Reply-To: <cover.1728219382.git.sergii.dmytruk@3mdeb.com>
References: <cover.1728219382.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 11200170801441911964
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrvddvjedgjeegucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmnecujfgurhephffvvefufffkofgjfhgggfestdekredtredttdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpefhheefheduieelieekfffgfffgfedutdevleevvdfhfffgledvgfdtuddtheefieenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddruddtleenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehhedtpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=qZ7s7ovYnMGlDK6mDkPZocRyUEXSZU2hrbQO+aLm+sc=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1728224111; v=1;
 b=Y8ypvS/+q0IdUVf8PwiqiFF8uREQ1Th8RA5+lZIUpC+i9xTVFjoSGQ0O+tYOmlo+Qgtfdi0O
 3ThA/5H3NjvDoxiY7llQw8aLEShPabZvQ0xGOih0UtULGvCBRK8Sf5Fftp5+Zq43iz9cN2/fI45
 l5iuQvFUz1YjrGg0SwwDlvdXFoBXCYsQgj80uGPWYXTPKi6RRLjyRNlUc1lPRYnKqdgCFCZvNCY
 /pq1Vd6v5dzjdE3U0SmwVqNjaZ0rMRsB9LuRZWUboGYqigsYC5RLGF7Os2VtGCwvGX/TtNSFXDA
 1b+BvWXXPsPJ70WrP2AtG4luDggOK+Tw4jMFP5eDbjHog==
Received-SPF: pass client-ip=178.32.97.206;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=19.mo550.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

RnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClVzZSBtb3JlIG9i
dmlvdXMgbmFtZXMgd2hpY2ggbWF0Y2ggY29ycmVzcG9uZGluZyBpbnN0cnVjdGlvbnM6CiAqIGdy
dWJfbXNyX3JlYWQoKSAgPT4gZ3J1Yl9yZG1zcigpCiAqIGdydWJfbXNyX3dyaXRlKCkgPT4gZ3J1
Yl93cm1zcigpCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21k
ZWIuY29tPgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNs
ZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
PgotLS0KIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMgfCAyICstCiBncnViLWNvcmUv
Y29tbWFuZHMvaTM4Ni93cm1zci5jIHwgMiArLQogaW5jbHVkZS9ncnViL2kzODYvbXNyLmggICAg
ICAgICB8IDQgKystLQogMyBmaWxlcyBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMKaW5kZXggZmE0NjIyZjllLi44OWVjZTc2NTcg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMKKysrIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYwpAQCAtNzYsNyArNzYsNyBAQCBncnViX2NtZF9tc3Jf
cmVhZCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJndikK
ICAgaWYgKCpwdHIgIT0gJ1wwJykKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X0FSR1VNRU5ULCBOXygiaW52YWxpZCBhcmd1bWVudCIpKTsKIAotICB2YWx1ZSA9IGdydWJfbXNy
X3JlYWQgKGFkZHIpOworICB2YWx1ZSA9IGdydWJfcmRtc3IgKGFkZHIpOwogCiAgIGlmIChjdHh0
LT5zdGF0ZVswXS5zZXQpCiAgICAgewpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kz
ODYvd3Jtc3IuYyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMKaW5kZXggOGYzNTJm
MjA1Li5jZjZiZjZjOGYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNy
LmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvd3Jtc3IuYwpAQCAtNzcsNyArNzcsNyBA
QCBncnViX2NtZF9tc3Jfd3JpdGUgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgo
dW51c2VkKSksIGludCBhcmdjLCBjaGFyCiAgIGlmICgqcHRyICE9ICdcMCcpCiAgICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImludmFsaWQgYXJndW1lbnQi
KSk7CiAKLSAgZ3J1Yl9tc3Jfd3JpdGUgKGFkZHIsIHZhbHVlKTsKKyAgZ3J1Yl93cm1zciAoYWRk
ciwgdmFsdWUpOwogCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL2kzODYvbXNyLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaAppbmRleCA3YjUy
YjVkNjEuLjRmYmExYjhlMCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvbXNyLmgKKysr
IGIvaW5jbHVkZS9ncnViL2kzODYvbXNyLmgKQEAgLTI1LDcgKzI1LDcgQEAKICAqLwogCiBzdGF0
aWMgaW5saW5lIGdydWJfdWludDY0X3QKLWdydWJfbXNyX3JlYWQgKGdydWJfdWludDMyX3QgbXNy
X2lkKQorZ3J1Yl9yZG1zciAoZ3J1Yl91aW50MzJfdCBtc3JfaWQpCiB7CiAgIGdydWJfdWludDMy
X3QgbG93LCBoaWdoOwogCkBAIC0zNSw3ICszNSw3IEBAIGdydWJfbXNyX3JlYWQgKGdydWJfdWlu
dDMyX3QgbXNyX2lkKQogfQogCiBzdGF0aWMgaW5saW5lIHZvaWQKLWdydWJfbXNyX3dyaXRlKGdy
dWJfdWludDMyX3QgbXNyX2lkLCBncnViX3VpbnQ2NF90IG1zcl92YWx1ZSkKK2dydWJfd3Jtc3Ig
KGdydWJfdWludDMyX3QgbXNyX2lkLCBncnViX3VpbnQ2NF90IG1zcl92YWx1ZSkKIHsKICAgZ3J1
Yl91aW50MzJfdCBsb3cgPSBtc3JfdmFsdWUsIGhpZ2ggPSBtc3JfdmFsdWUgPj4gMzI7CiAKLS0g
CjIuNDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
