Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ACD53D10F58
	for <grub-devel@archiver.kernel.org>; Wed, 26 Nov 2025 14:15:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vOGHm-0000gn-KE; Wed, 26 Nov 2025 09:14:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <integral@archlinux.org>)
 id 1vOBAU-0004cT-P1
 for grub-devel@gnu.org; Wed, 26 Nov 2025 03:46:31 -0500
Received: from mail.archlinux.org ([2a01:4f9:c010:3052::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <integral@archlinux.org>)
 id 1vOBAS-0003s0-Ht
 for grub-devel@gnu.org; Wed, 26 Nov 2025 03:46:30 -0500
From: George Hu <integral@archlinux.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1764146785;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=hF4wNUOUerkXdcMlXmqRJC4qpjqKJweJ9CefIei4v3s=;
 b=DduqqF0IwDpJYy77PMjIyRA4qkDHnx2mXP2fZGLM3iiKiPw/a2EuOh98GRgNgqelKKXvPj
 Tx8qF+zquQMjQy097u7Ty2FRgTUlsIfgwoH+VlGkWAaG7qF29d3CKX78jLceksihySdDNv
 N5EENmzTsqDOxka/SMtqwQHqOIqMGC4iNmjfAvyPMN2IsvFjiHZc6aumKZnvX1DF0f5JP3
 HSGolPbLrviMzFWGDZfJ7baG+tg0FZXdfHvmSzvD/GGh6bTJn2lwNXVWt0DfXXk07+A4/J
 EHHj6zMlR8YjljsnDIHPMwxaHnaGjseql3rNuretOMQYNg6SXs3i2d5ffH8gS3etOsImCS
 n9+wri5jqxY0n3yrsXCLINi29e8SaY0FgX3yv65XMXChRCahsPBYJOoPkVNG84GrATvRXP
 t2jLABUj2enMPoacOeZsEQI6/Ex/KZlXH4GTsLmPQ5Plaw1/uXtJP7oSpMvHbNlASDQNsL
 3zSBG2IX4348mcJxF7uds+Zf7L00j/SsYISTqc9MlBqJxubvd5TqisLD4TFmSzY4fPEmy5
 AotiIna/W/8mQsrrB8gGQ+tvae1Qk4COTzB+dnSzDAe0M1H4rx1CXNGFwxQsfLNlcdqG0u
 Y9gjwptNHuwyt+2VSwR9U4gIRoUt0dMBFkTEVvz8/C4MLwO6ps+fY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1764146785;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=hF4wNUOUerkXdcMlXmqRJC4qpjqKJweJ9CefIei4v3s=;
 b=DZ8SxqyG/pXxtNT6WrT5JqmeRTyC1PObQxnH6j1tr43iD4OJiLCi3QGEHegfSBhMQ8E5ID
 2yh/X2Q3PWeDOKCw==
Authentication-Results: mail.archlinux.org;
 auth=pass smtp.auth=integral smtp.mailfrom=integral@archlinux.org
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 George Hu <integral@archlinux.org>
Subject: [PATCH RESEND] lib/x86_64/setjmp: Use 32-bit zero idiom for shorter
 encoding
Date: Wed, 26 Nov 2025 16:45:46 +0800
Message-ID: <20251126084545.163625-2-integral@archlinux.org>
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
