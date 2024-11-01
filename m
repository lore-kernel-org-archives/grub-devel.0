Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 403B4E6F093
	for <grub-devel@archiver.kernel.org>; Fri,  1 Nov 2024 22:53:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t70W3-0006ny-5u; Fri, 01 Nov 2024 18:53:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1t70Vz-0006nH-DI
 for grub-devel@gnu.org; Fri, 01 Nov 2024 18:53:12 -0400
Received: from 18.mo581.mail-out.ovh.net ([188.165.56.163])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1t70Vx-0004ml-BW
 for grub-devel@gnu.org; Fri, 01 Nov 2024 18:53:11 -0400
Received: from director1.ghost.mail-out.ovh.net (unknown [10.108.2.89])
 by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4XgGNd2GXjz10Yc
 for <grub-devel@gnu.org>; Fri,  1 Nov 2024 22:53:05 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-7b2jq (unknown [10.108.42.203])
 by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id B9FB71FD97;
 Fri,  1 Nov 2024 22:53:04 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.102])
 by ghost-submission-5b5ff79f4f-7b2jq with ESMTPSA
 id LyLbFNBbJWecHgAA2AnYsw
 (envelope-from <sergii.dmytruk@3mdeb.com>); Fri, 01 Nov 2024 22:53:04 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-102R004e1f0b026-500b-45c0-9d39-d451cb3d941d,
 8AC8CBB4AC4DD5C300CCAEC17CAECB40A3BD72B9) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v2 01/19] i386/memory: Define GRUB_PAGE_MASK and GRUB_PAGE_{UP,
 DOWN} macros
Date: Sat,  2 Nov 2024 00:52:11 +0200
Message-ID: <b396015880ef36ba26f5cc0426134fd371abb8b4.1730501434.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <cover.1730501434.git.sergii.dmytruk@3mdeb.com>
References: <cover.1730501434.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 6616069330261750940
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrvdeltddgtdefucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddvhedtpdefjedrheelrddugedvrddutddvnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheekuddpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=+Uq1oyg78ha01XAcwXmRDRLQ4SDpCkvSUPLgL1mVgCc=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1730501585; v=1;
 b=FNHcg+uGcOkLlXUgO22k1kTmtYaXhpAO99ULF9Y866V/Jq5U20tP1gTScI7JC8KGXYprab4a
 b3UInJJw1GDsifeaTxC9EiRZtH9M8jIaXQy6sPFqWzUpGyuLY5w8a+PIJzx8sFQIbsyKJ/H4QMS
 327oEJz2bgOgXM1D0Vml/pvHVi5d7W5x46NfVOD8HMd7zeMkpySWeAgtSBTMeo3S0od+1uDsAbZ
 AZw/CnxZ9gm7NOUWe3eJz3JA/3beWbEEG4fX2okSqbdgEW+stM1lt10FMWKEChKbwHkf9BEZ78v
 A6YGss4Pc4j9sAYpOnTRoANfhcM7DlghOtNcpNQqIBdng==
Received-SPF: pass client-ip=188.165.56.163;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=18.mo581.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogS3J5c3RpYW4gSGViZWwgPGtyeXN0aWFuLmhlYmVsQDNtZGViLmNvbT4KCkdSVUJfUEFH
RV9NQVNLIGlzIGludGVudGlvbmFsbHkgc2lnbmVkIHRvIG1ha2UgdXNlIG9mIHNpZ24gZXh0ZW5z
aW9uLgoKU3Vic2VxdWVudCBwYXRjaGVzIHdpbGwgdXNlIHRoZW0uCgpTaWduZWQtb2ZmLWJ5OiBL
cnlzdGlhbiBIZWJlbCA8a3J5c3RpYW4uaGViZWxAM21kZWIuY29tPgpTaWduZWQtb2ZmLWJ5OiBT
ZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29tPgpSZXZpZXdlZC1ieTogUm9z
cyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20+Ci0tLQogaW5jbHVkZS9ncnVi
L2kzODYvbWVtb3J5LmggfCA1ICsrKysrCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCsp
CgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2kzODYvbWVtb3J5LmggYi9pbmNsdWRlL2dydWIv
aTM4Ni9tZW1vcnkuaAppbmRleCBjNjQ1Mjk2MzAuLmNhNDUwOTQ5NyAxMDA2NDQKLS0tIGEvaW5j
bHVkZS9ncnViL2kzODYvbWVtb3J5LmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvbWVtb3J5LmgK
QEAgLTIyLDYgKzIyLDcgQEAKIAogI2RlZmluZSBHUlVCX1BBR0VfU0hJRlQJCTEyCiAjZGVmaW5l
IEdSVUJfUEFHRV9TSVpFCQkoMVVMIDw8IEdSVUJfUEFHRV9TSElGVCkKKyNkZWZpbmUgR1JVQl9Q
QUdFX01BU0sJCSh+KCgxTCA8PCBHUlVCX1BBR0VfU0hJRlQpIC0gMSkpCiAKIC8qIFRoZSBmbGFn
IGZvciBwcm90ZWN0ZWQgbW9kZS4gICovCiAjZGVmaW5lIEdSVUJfTUVNT1JZX0NQVV9DUjBfUEVf
T04JCTB4MQpAQCAtNDMsOCArNDQsMTIgQEAKIAogI2RlZmluZSBHUlVCX01NQVBfTUFMTE9DX0xP
VyAxCiAKKyNpbmNsdWRlIDxncnViL21pc2MuaD4KICNpbmNsdWRlIDxncnViL3R5cGVzLmg+CiAK
KyNkZWZpbmUgR1JVQl9QQUdFX1VQKHApCQlBTElHTl9VUCAocCwgR1JVQl9QQUdFX1NJWkUpCisj
ZGVmaW5lIEdSVUJfUEFHRV9ET1dOKHApCUFMSUdOX0RPV04gKHAsIEdSVUJfUEFHRV9TSVpFKQor
CiBzdHJ1Y3QgZ3J1Yl9lODIwX21tYXBfZW50cnkKIHsKICAgZ3J1Yl91aW50NjRfdCBhZGRyOwot
LSAKMi40Ny4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
