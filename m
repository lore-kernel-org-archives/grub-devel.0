Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 567F2CFB424
	for <grub-devel@archiver.kernel.org>; Sun,  6 Oct 2024 14:16:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxS2x-0002Uf-2F; Sun, 06 Oct 2024 10:15:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1sxS2j-0002TP-R6
 for grub-devel@gnu.org; Sun, 06 Oct 2024 10:15:29 -0400
Received: from 5.mo576.mail-out.ovh.net ([46.105.43.105])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1sxS2g-00015V-TZ
 for grub-devel@gnu.org; Sun, 06 Oct 2024 10:15:29 -0400
Received: from director6.ghost.mail-out.ovh.net (unknown [10.108.17.234])
 by mo576.mail-out.ovh.net (Postfix) with ESMTP id 4XM47J3FPbz1njp
 for <grub-devel@gnu.org>; Sun,  6 Oct 2024 14:15:24 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-667gj (unknown [10.110.101.173])
 by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id DEC261FDD1;
 Sun,  6 Oct 2024 14:15:23 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.102])
 by ghost-submission-55b549bf7b-667gj with ESMTPSA
 id Gd2tLXubAmeDCQAANIbPNg
 (envelope-from <sergii.dmytruk@3mdeb.com>); Sun, 06 Oct 2024 14:15:23 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-102R00461e0374a-864f-40b5-9140-7403f4302161,
 51AD38A300CCEBEC0E61DDD3261F05675D51764D) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 trenchboot-devel@googlegroups.com
Subject: [PATCH v4 6/6] i386/memory: Define GRUB_PAGE_MASK and GRUB_PAGE_{UP,
 DOWN} macros
Date: Sun,  6 Oct 2024 17:14:47 +0300
Message-ID: <da2cbd4113f563bd4b01b859aadb5b86eabc19cf.1728219382.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.2
In-Reply-To: <cover.1728219382.git.sergii.dmytruk@3mdeb.com>
References: <cover.1728219382.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 11203829977174619292
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrvddvjedgjeegucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmnecujfgurhephffvvefufffkofgjfhgggfestdekredtredttdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpefhheefheduieelieekfffgfffgfedutdevleevvdfhfffgledvgfdtuddtheefieenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddruddtvdenucevlhhushhtvghrufhiiigvpedvnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehjeeipdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=fL4zlEQYpqvpcQsAw9aJCTb1Vuk/fQLJ+WzJzNW8D6o=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1728224124; v=1;
 b=eWp6R3PjyBD6QyXfYm/blmALhoOIu/exAzJoWdCCdXxTMuDo/GYV6QV++aQUXz4yIP+qLXrE
 OhzA2yo5eztPtBWwnVp/zfWp//zFIPoIS/YzlefvRp9C09kiRZvMqrZcHs7xLMhL5PAedEyas9b
 1SgOPUZxVg/VS/Te3C7ZQ6V2m2XI+vvCtWPpxRzLjvj1prl47R2M2XltOUU6ZFeJeAruEGlWQd+
 k5UXMMJCe/h+Lmyz0EQEDbzd4oNYsMD4OReDEdtbJu++QpgwyVswvV2rFRQAM6/YtfsHea5XPeD
 BM79FEhKe0RV4dwJYX0HNKslJuhwC3fRbfU4NeSGkpEMw==
Received-SPF: pass client-ip=46.105.43.105;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=5.mo576.mail-out.ovh.net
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
LSAKMi40Ni4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
