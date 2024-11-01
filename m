Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2F6EE6F093
	for <grub-devel@archiver.kernel.org>; Fri,  1 Nov 2024 22:55:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t70Xq-0001Os-OK; Fri, 01 Nov 2024 18:55:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1t70Xn-0001MU-Vh
 for grub-devel@gnu.org; Fri, 01 Nov 2024 18:55:04 -0400
Received: from 20.mo581.mail-out.ovh.net ([46.105.49.208])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1t70Xm-0004zF-0H
 for grub-devel@gnu.org; Fri, 01 Nov 2024 18:55:03 -0400
Received: from director8.ghost.mail-out.ovh.net (unknown [10.109.176.32])
 by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4XgGQq6JDyz1Gqt
 for <grub-devel@gnu.org>; Fri,  1 Nov 2024 22:54:59 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-cgr49 (unknown [10.110.188.207])
 by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 9791F1FD7B
 for <grub-devel@gnu.org>; Fri,  1 Nov 2024 22:54:59 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.106])
 by ghost-submission-5b5ff79f4f-cgr49 with ESMTPSA
 id peJKHENcJWfJfwUA5/jnhg (envelope-from <sergii.dmytruk@3mdeb.com>)
 for <grub-devel@gnu.org>; Fri, 01 Nov 2024 22:54:59 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-106R006eb40a565-069a-4b1c-990a-290adb88368d,
 8AC8CBB4AC4DD5C300CCAEC17CAECB40A3BD72B9) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Subject: [PATCH] loader/i386/linux.c: Fix cleanup if kernel doesn't support
 64-bit addressing
Date: Sat,  2 Nov 2024 00:54:40 +0200
Message-ID: <20241101225440.30856-1-sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.47.0
MIME-Version: 1.0
X-Ovh-Tracer-Id: 6648157478733001857
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrvdeltddgtdefucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvffufffkofgggfestdekredtredttdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpeekueehtdejueehheeuhfefiefhtedtgeelvdekveelffeiveffjeetkeetveevffenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddruddtieenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehkedupdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=zHhvRE+yshg2uFrLrVtWmM2FdJYhUZpVUu3boHuv6DY=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1730501699; v=1;
 b=NoW9H0U2d4lT96pzS7+5MvuByuPTcOXNg8F5awghPf1pUb+8RoG+mbchrX43zAY93DuvbsVm
 yWLpoGlr2r0XhfSyXKwCF8zvGc+Wpd7pbTDLE/wJyxCApkBs5rivdGy4GaZCno6BJPgHv7vLESs
 lWXltX5Z92w0w8fvAoTiQ8L+DRBdH8lqUWDCs7SBlz6HXFaunjl4RoFEeLnWyCGtLRyZDUM6TPu
 gWZPBWpu8oZStVoqvFV4BZD6higTyNwn8+bySXhft++5fOhYHsMq2P5DDPWp6R8whAee7CkdOR+
 /zKd4oRp/CZHHcuVKvjj5JqN2S7Cm7KmMZKdNK8hIxsYA==
Received-SPF: pass client-ip=46.105.49.208;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=20.mo581.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

U2ltcGx5IHJldHVybmluZyBmcm9tIGBncnViX2NtZF9saW51eCgpYCBkb2Vzbid0IGZyZWUgYGZp
bGVgIHJlc291cmNlCm5vciBjYWxscyBgZ3J1Yl9kbF9yZWYobXlfbW9kKWAuICBKdW1wIHRvIGBm
YWlsYCBsYWJlbCBmb3IgcHJvcGVyCmNsZWFudXAgbGlrZSBvdGhlciBlcnJvciBjaGVja3MgZG8u
CgpTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRydWtAM21kZWIuY29t
PgotLS0KIGdydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jIHwgOCArKysrKy0tLQogMSBmaWxl
IGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51
eC5jCmluZGV4IDk3Nzc1N2YyYy4uMjZlZDI1NDI3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9h
ZGVyL2kzODYvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYwpAQCAt
ODM4LDkgKzgzOCwxMSBAQCBncnViX2NtZF9saW51eCAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0
cmlidXRlX18gKCh1bnVzZWQpKSwKICNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCiAjaWZkZWYgX194
ODZfNjRfXwogICBpZiAoZ3J1Yl9sZV90b19jcHUxNiAobGludXhfcGFyYW1zLnZlcnNpb24pIDwg
MHgwMjA4ICYmCi0gICAgICAoKGdydWJfYWRkcl90KSBncnViX2VmaV9zeXN0ZW1fdGFibGUgPj4g
MzIpICE9IDApCi0gICAgcmV0dXJuIGdydWJfZXJyb3IoR1JVQl9FUlJfQkFEX09TLAotCQkgICAg
ICAia2VybmVsIGRvZXMgbm90IHN1cHBvcnQgNjQtYml0IGFkZHJlc3NpbmciKTsKKyAgICAgICgo
Z3J1Yl9hZGRyX3QpIGdydWJfZWZpX3N5c3RlbV90YWJsZSA+PiAzMikgIT0gMCkgeworICAgIGdy
dWJfZXJybm8gPSBncnViX2Vycm9yKEdSVUJfRVJSX0JBRF9PUywKKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAia2VybmVsIGRvZXMgbm90IHN1cHBvcnQgNjQtYml0IGFkZHJlc3NpbmciKTsK
KyAgICBnb3RvIGZhaWw7CisgIH0KICNlbmRpZgogCiAgIGlmIChncnViX2xlX3RvX2NwdTE2IChs
aW51eF9wYXJhbXMudmVyc2lvbikgPj0gMHgwMjA4KQotLSAKMi40Ny4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
