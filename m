Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 81BABCF9C69
	for <grub-devel@archiver.kernel.org>; Sun, 22 Sep 2024 17:19:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssQE8-0006Kw-BE; Sun, 22 Sep 2024 13:18:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1ssQE5-0006KC-0N
 for grub-devel@gnu.org; Sun, 22 Sep 2024 13:18:25 -0400
Received: from 8.mo575.mail-out.ovh.net ([46.105.74.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1ssQE3-00066N-5z
 for grub-devel@gnu.org; Sun, 22 Sep 2024 13:18:24 -0400
Received: from director3.ghost.mail-out.ovh.net (unknown [10.109.176.103])
 by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4XBXrr5Ns9z1ff2
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 17:18:20 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-4zb78 (unknown [10.110.96.35])
 by director3.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D25BD1FD6A;
 Sun, 22 Sep 2024 17:18:19 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.102])
 by ghost-submission-55b549bf7b-4zb78 with ESMTPSA
 id sqvpI1tR8GZfVQAAjRb34g
 (envelope-from <sergii.dmytruk@3mdeb.com>); Sun, 22 Sep 2024 17:18:19 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-102R004b98de127-df85-4945-84f7-8205272dc286,
 42501FF02652386ED8AA2C6B2BC40F06723C6EF6) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v3 6/8] i386/memory: Define GRUB_PAGE_MASK and GRUB_PAGE_{UP,
 DOWN} macros
Date: Sun, 22 Sep 2024 20:17:52 +0300
Message-ID: <f56255d40870e72fcb869673f90c8bc8abb142cd.1727025231.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.1
In-Reply-To: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 5862560817672205468
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudeljedgudduvdcutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfqggfjpdevjffgvefmvefgnecuuegrihhlohhuthemucehtddtnecunecujfgurhephffvvefufffkofgjfhgggfestdekredtredttdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpefhheefheduieelieekfffgfffgfedutdevleevvdfhfffgledvgfdtuddtheefieenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddruddtvdenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehjeehpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=GuaZwR/Rem4n2lct1loOYXQ6ZLoN2+BkV2f1ymnfb4k=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1727025500; v=1;
 b=F4WRPvRyFyGiI/S7wh/fBmv1J2vJKTXUgJRxQIketFad1EuWY6tnj7DG8FrzGwu4n3i3HwdI
 aoNAW1QVd/6tDjNSADX93AENP1QPnUdJOZ51VdkTW9zViqlxKcuiAJpvoIAyYN15aJOdmwndc1F
 dZ+VdUelDe0fFDvVtYWvAIR9BL25MlARZmnMUxj9p9iqzR/XvUWhUujIp4A660J96+tZkVrd3Fc
 WUFQTxZUXpp3oLlsaQRHQ65W46AzIv+5x0uha396bszQVntE9emK4azD/juxrY7lPXXW1L2A4m5
 1mygTa+yebUzBGQWJMSfKv3AGAonWjkZNSglFQKNPM9rw==
Received-SPF: pass client-ip=46.105.74.219;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=8.mo575.mail-out.ovh.net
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
ZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29tPgotLS0KIGluY2x1ZGUvZ3J1
Yi9pMzg2L21lbW9yeS5oIHwgNSArKysrKwogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oIGIvaW5jbHVkZS9ncnVi
L2kzODYvbWVtb3J5LmgKaW5kZXggYzY0NTI5NjMwLi5jYTQ1MDk0OTcgMTAwNjQ0Ci0tLSBhL2lu
Y2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2L21lbW9yeS5o
CkBAIC0yMiw2ICsyMiw3IEBACiAKICNkZWZpbmUgR1JVQl9QQUdFX1NISUZUCQkxMgogI2RlZmlu
ZSBHUlVCX1BBR0VfU0laRQkJKDFVTCA8PCBHUlVCX1BBR0VfU0hJRlQpCisjZGVmaW5lIEdSVUJf
UEFHRV9NQVNLCQkofigoMUwgPDwgR1JVQl9QQUdFX1NISUZUKSAtIDEpKQogCiAvKiBUaGUgZmxh
ZyBmb3IgcHJvdGVjdGVkIG1vZGUuICAqLwogI2RlZmluZSBHUlVCX01FTU9SWV9DUFVfQ1IwX1BF
X09OCQkweDEKQEAgLTQzLDggKzQ0LDEyIEBACiAKICNkZWZpbmUgR1JVQl9NTUFQX01BTExPQ19M
T1cgMQogCisjaW5jbHVkZSA8Z3J1Yi9taXNjLmg+CiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgog
CisjZGVmaW5lIEdSVUJfUEFHRV9VUChwKQkJQUxJR05fVVAgKHAsIEdSVUJfUEFHRV9TSVpFKQor
I2RlZmluZSBHUlVCX1BBR0VfRE9XTihwKQlBTElHTl9ET1dOIChwLCBHUlVCX1BBR0VfU0laRSkK
Kwogc3RydWN0IGdydWJfZTgyMF9tbWFwX2VudHJ5CiB7CiAgIGdydWJfdWludDY0X3QgYWRkcjsK
LS0gCjIuNDYuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
