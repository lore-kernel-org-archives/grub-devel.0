Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42720C5321E
	for <grub-devel@archiver.kernel.org>; Mon, 26 Aug 2024 12:45:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1siZ69-0002oZ-Pn; Mon, 26 Aug 2024 08:45:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1siZ5z-0002ka-P8
 for grub-devel@gnu.org; Mon, 26 Aug 2024 08:45:19 -0400
Received: from 4.mo584.mail-out.ovh.net ([178.32.98.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1siZ5y-0007aM-3L
 for grub-devel@gnu.org; Mon, 26 Aug 2024 08:45:19 -0400
Received: from director11.ghost.mail-out.ovh.net (unknown [10.109.139.157])
 by mo584.mail-out.ovh.net (Postfix) with ESMTP id 4Wsr4D0Nccz18hw
 for <grub-devel@gnu.org>; Mon, 26 Aug 2024 12:45:15 +0000 (UTC)
Received: from ghost-submission-6684bf9d7b-8hcpb (unknown [10.110.118.154])
 by director11.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 745091FEBC;
 Mon, 26 Aug 2024 12:45:15 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.99])
 by ghost-submission-6684bf9d7b-8hcpb with ESMTPSA
 id vbD1GNt4zGY5IhEA+yJBnw
 (envelope-from <sergii.dmytruk@3mdeb.com>); Mon, 26 Aug 2024 12:45:15 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-99G0031042d50e-31e1-472b-9e6b-81cbfdd1a032,
 3CB806F6B2F81E5451CD8484CA7EDC666794A900) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.182.154
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>,
 trenchboot-devel@googlegroups.com
Subject: [PATCH 18/24] loader/i386/linux.c: Fix cleanup if kernel doesn't
 support 64-bit addressing
Date: Mon, 26 Aug 2024 15:44:28 +0300
Message-ID: <ab6e64fa6773b22691463e68c11aef8a3b4f0d5c.1724676214.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 8708554308277220508
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddruddvkedgheehucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedvrdduheegpdefjedrheelrddugedvrdelleenucevlhhushhtvghrufhiiigvpedunecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehkeegpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=5CoRXg32LuNt4QLfgrY7Wthe4FZa37rQkh1pBFG/AjM=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1724676316; v=1;
 b=mBnS7Z/s5nm/9i7bLuiv2sZJuMNoKdEFDcKHov74ZgulSJ0/YG84BI7g+r6bqOtal7Gyf0Ve
 N1jbSan8FehNRrXozCf07KE+hJE3NwcsFzOA9/5YuYoHsGy8FFcu458P9PhPqGpI7eggolAHi8Y
 9zW2GaNds89bkUk73ADuWkloTOn7vvcU5PesVnocLwEFt+jv7Wbe2reX2oEzCIaTDjEDESNPOgf
 pQ6URZZuQFdEyNRxlPEYgtEQT5nZLHViTH4ArqzxDmUVXvb1+SWqRcFsGtJ6ISaDnveBrAA+na6
 Exdl/Mfc/dtRKWxcDOgqbi91Y8AvlL9g00dkKFrK9633w==
Received-SPF: pass client-ip=178.32.98.131;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=4.mo584.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

U2ltcGx5IHJldHVybmluZyBkaWRuJ3QgZnJlZSBmaWxlIHJlc291cmNlIG5vciBjYWxsZWQKYGdy
dWJfZGxfcmVmKG15X21vZClgLiAgSnVtcCB0byBgZmFpbGAgbGFiZWwgaW5zdGVhZC4KClNpZ25l
ZC1vZmYtYnk6IFNlcmdpaSBEbXl0cnVrIDxzZXJnaWkuZG15dHJ1a0AzbWRlYi5jb20+Ci0tLQog
Z3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMgfCA4ICsrKysrLS0tCiAxIGZpbGUgY2hhbmdl
ZCwgNSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9sb2FkZXIvaTM4Ni9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMKaW5k
ZXggZjQ4MmZhNGFmLi43MGQ0MmVjOGQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvaTM4
Ni9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jCkBAIC0xMTI4LDkg
KzExMjgsMTEgQEAgZ3J1Yl9jbWRfbGludXggKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0
ZV9fICgodW51c2VkKSksCiAjaWZkZWYgR1JVQl9NQUNISU5FX0VGSQogI2lmZGVmIF9feDg2XzY0
X18KICAgaWYgKGdydWJfbGVfdG9fY3B1MTYgKGxpbnV4X3BhcmFtcy52ZXJzaW9uKSA8IDB4MDIw
OCAmJgotICAgICAgKChncnViX2FkZHJfdCkgZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlID4+IDMyKSAh
PSAwKQotICAgIHJldHVybiBncnViX2Vycm9yKEdSVUJfRVJSX0JBRF9PUywKLQkJICAgICAgImtl
cm5lbCBkb2VzIG5vdCBzdXBwb3J0IDY0LWJpdCBhZGRyZXNzaW5nIik7CisgICAgICAoKGdydWJf
YWRkcl90KSBncnViX2VmaV9zeXN0ZW1fdGFibGUgPj4gMzIpICE9IDApIHsKKyAgICBncnViX2Vy
cm5vID0gZ3J1Yl9lcnJvcihHUlVCX0VSUl9CQURfT1MsCisgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgImtlcm5lbCBkb2VzIG5vdCBzdXBwb3J0IDY0LWJpdCBhZGRyZXNzaW5nIik7CisgICAg
Z290byBmYWlsOworICB9CiAjZW5kaWYKIAogICBpZiAoZ3J1Yl9sZV90b19jcHUxNiAobGludXhf
cGFyYW1zLnZlcnNpb24pID49IDB4MDIwOCkKLS0gCjIuNDYuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
