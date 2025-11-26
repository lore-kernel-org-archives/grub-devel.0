Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16D93D10F4F
	for <grub-devel@archiver.kernel.org>; Wed, 26 Nov 2025 14:14:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vOGHm-0000gg-Jr; Wed, 26 Nov 2025 09:14:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <integral@archlinux.org>)
 id 1vO7ai-0002Jx-P9
 for grub-devel@gnu.org; Tue, 25 Nov 2025 23:57:20 -0500
Received: from mail.archlinux.org ([2a01:4f9:c010:3052::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <integral@archlinux.org>)
 id 1vO7ag-0005Ax-Rx
 for grub-devel@gnu.org; Tue, 25 Nov 2025 23:57:20 -0500
From: George Hu <integral@archlinux.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1764133032;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=hF4wNUOUerkXdcMlXmqRJC4qpjqKJweJ9CefIei4v3s=;
 b=wOxErTQ0E6ibeWfcIejJspLIC+ZTlnj4i9gMVJIYD2rLK3P7oz8SGtv/+dGOzcSDU4khiM
 KxlMdbJj3qoaSFwnqYHiigtnTneJbPf1eaq05N/mWOjQ4RrAnrkccFVavI9wtEm2EqDvmf
 ZEip0JlFzFa+nzZLltvipmB2jZCiNU4izGB/c0zbtTPAXC7wsC1W73riObipYhz/Hzqobt
 e54oLqas9HJjL10a0+UST2ymsBJbERayK68nThbUwP9xmYuXbR4sMjpyLxzsfQlegyCI2p
 1uEmNZnhtm4rWx7MmVLyC20ahn58PhT2sEU57fv1jzDtKbH51cYfWGh0DC9F2L1slnNrQT
 FVxpowJw/KsNuW6pdGbZhQPrPMl2J6aBukYbipNPBFFtnhU7rO9mN9ZuSsbYO5T0m5U0em
 8rqGlYvpQadHQ/sxlmz7ERiUdoS+oPOyLHmyqC1M5GLH+ofvETPtNAKZLnlaBZG21oN3d8
 AGlLj4hMUvYTydu3DhH/y+N3jUJrR3ZQvizE3LK4avC/2yVCBfYDnvesR3NODVDGLWQyMR
 3h58RaYschTtLJMWr2qpu390syYXt2hxznvAXEx2GFhvr6BPSkZYQ6kMHy8K49e59072Rl
 IHI3de4bxM3JLMsD+tvi+rO35JSQI/7EtDI8FGXmiVVeEgwpSEPc0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1764133032;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=hF4wNUOUerkXdcMlXmqRJC4qpjqKJweJ9CefIei4v3s=;
 b=Eh56iJNI15kCj2D5R0tj+1C5SaB2KNWs3FdzZIhXH3Nw7gesiwMmFGe3+C+iHqZaczoT5q
 mmNo9h4zwEQ2NFCg==
Authentication-Results: mail.archlinux.org;
 auth=pass smtp.auth=integral smtp.mailfrom=integral@archlinux.org
To: Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org,
	George Hu <integral@archlinux.org>
Subject: [PATCH] lib/x86_64/setjmp: Use 32-bit zero idiom for shorter encoding
Date: Wed, 26 Nov 2025 12:55:57 +0800
Message-ID: <20251126045557.126354-1-integral@archlinux.org>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a01:4f9:c010:3052::1;
 envelope-from=integral@archlinux.org; helo=mail.archlinux.org
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.152,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 26 Nov 2025 09:14:20 -0500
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

U3dpdGNoIGZyb20gYHhvcnEgJXJheCwgJXJheGAgdG8gYHhvcmwgJWVheCwgJWVheGAuIEluIDY0
LWJpdCBtb2RlLAp6ZXJvaW5nIEVBWCBpbXBsaWNpdGx5IGNsZWFycyBSQVgsIGFuZCB0aGUgMzIt
Yml0IGZvcm0gZW5jb2RlcyBvbmUKYnl0ZSBzbWFsbGVyIHdoaWxlIGtlZXBpbmcgaWRlbnRpY2Fs
IHNlbWFudGljcy4KClNpZ25lZC1vZmYtYnk6IEdlb3JnZSBIdSA8aW50ZWdyYWxAYXJjaGxpbnV4
Lm9yZz4KLS0tCiBncnViLWNvcmUvbGliL3g4Nl82NC9zZXRqbXAuUyB8IDIgKy0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9saWIveDg2XzY0L3NldGptcC5TIGIvZ3J1Yi1jb3JlL2xpYi94ODZfNjQvc2V0am1wLlMK
aW5kZXggNmIxNTFiYzRkLi40YzZjODEyNDkgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIveDg2
XzY0L3NldGptcC5TCisrKyBiL2dydWItY29yZS9saWIveDg2XzY0L3NldGptcC5TCkBAIC0zNiw3
ICszNiw3IEBAIEdSVUJfTU9EX0xJQ0VOU0UgIkdQTHYzKyIKICAqLwogRlVOQ1RJT04oZ3J1Yl9z
ZXRqbXApCiAJcG9wCSVyc2kJCS8qIFJldHVybiBhZGRyZXNzLCBhbmQgYWRqdXN0IHRoZSBzdGFj
ayAqLwotCXhvcnEJJXJheCwgJXJheAorCXhvcmwJJWVheCwgJWVheAogCW1vdnEJJXJieCwgMCgl
cmRpKQkvKiBSQlggKi8KIAltb3ZxCSVyc3AsIDgoJXJkaSkgICAvKiBSU1AgKi8KIAlwdXNoCSVy
c2kKLS0gCjIuNTIuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
