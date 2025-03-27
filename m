Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57CABC36013
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 21:13:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txuWi-00036K-2P; Thu, 27 Mar 2025 17:12:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1txuWe-00035f-Fw
 for grub-devel@gnu.org; Thu, 27 Mar 2025 17:12:33 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1txuWb-0000R4-SJ
 for grub-devel@gnu.org; Thu, 27 Mar 2025 17:12:32 -0400
Received: from localhost.localdomain (unknown
 [IPv6:2001:470:1f10:a2:665d:271d:525b:dd1e])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id E3B433431B4;
 Thu, 27 Mar 2025 21:12:16 +0000 (UTC)
From: Mike Gilbert <floppym@gentoo.org>
To: grub-devel@gnu.org
Cc: Mike Gilbert <floppym@gentoo.org>, Daniel Axtens <dja@axtens.net>,
 Hernan Gatta <hegatta@linux.microsoft.com>
Subject: [PATCH 2/2] build: include missing header files in source tarball
Date: Thu, 27 Mar 2025 17:12:13 -0400
Message-ID: <20250327211213.1163805-2-floppym@gentoo.org>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250327211213.1163805-1-floppym@gentoo.org>
References: <20250327211213.1163805-1-floppym@gentoo.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Rml4ZXM6IDQ4ZTIzMGMzMSAoa2V5X3Byb3RlY3RvcjogQWRkIFRQTTIgS2V5IFByb3RlY3RvcikK
Rml4ZXM6IDk5Y2RhNjc4OCAoYXNuMV90ZXN0OiBUZXN0IG1vZHVsZSBmb3IgbGlidGFzbjEpClNp
Z25lZC1vZmYtYnk6IE1pa2UgR2lsYmVydCA8ZmxvcHB5bUBnZW50b28ub3JnPgotLS0KIE1ha2Vm
aWxlLnV0aWwuZGVmICAgICAgICAgICB8IDIgKysKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRl
ZiB8IDYgKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdp
dCBhL01ha2VmaWxlLnV0aWwuZGVmIGIvTWFrZWZpbGUudXRpbC5kZWYKaW5kZXggMDM4MjUzYjM3
Li5jY2U1NWUxYWMgMTAwNjQ0Ci0tLSBhL01ha2VmaWxlLnV0aWwuZGVmCisrKyBiL01ha2VmaWxl
LnV0aWwuZGVmCkBAIC0yMTgsNiArMjE4LDggQEAgcHJvZ3JhbSA9IHsKICAgY29tbW9uID0gZ3J1
Yi1jb3JlL2xpYi90c3MyL3RzczJfbXUuYzsKICAgY29tbW9uID0gZ3J1Yi1jb3JlL2xpYi90c3My
L3RwbTJfY21kLmM7CiAgIGNvbW1vbiA9IGdydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90
ZWN0b3IvYXJncy5jOworICBjb21tb24gPSBncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJv
dGVjdG9yL3RwbTJfYXJncy5oOworICBjb21tb24gPSBncnViLWNvcmUvY29tbWFuZHMvdHBtMl9r
ZXlfcHJvdGVjdG9yL3RwbTIuaDsKICAgY29tbW9uID0gZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJf
a2V5X3Byb3RlY3Rvci90cG0ya2V5X2FzbjFfdGFiLmM7CiAgIGNvbW1vbiA9IHV0aWwvZ3J1Yi1w
cm90ZWN0LmM7CiAgIGNvbW1vbiA9IHV0aWwvcHJvYmUuYzsKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCBm
NzBlMDJlNjkuLmE3OTc0M2M5ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUu
ZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMjU4Niw3ICsyNTg2LDEw
IEBAIG1vZHVsZSA9IHsKICAgbmFtZSA9IHRwbTJfa2V5X3Byb3RlY3RvcjsKICAgY29tbW9uID0g
Y29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL2FyZ3MuYzsKICAgY29tbW9uID0gY29tbWFuZHMv
dHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jOworICBjb21tb24gPSBjb21tYW5kcy90cG0yX2tl
eV9wcm90ZWN0b3IvdHBtMl9hcmdzLmg7CisgIGNvbW1vbiA9IGNvbW1hbmRzL3RwbTJfa2V5X3By
b3RlY3Rvci90cG0yLmg7CiAgIGNvbW1vbiA9IGNvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci90
cG0ya2V5LmM7CisgIGNvbW1vbiA9IGNvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci90cG0ya2V5
Lmg7CiAgIGNvbW1vbiA9IGNvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci90cG0ya2V5X2FzbjFf
dGFiLmM7CiAgIC8qIFRoZSBwbGFmb3JtIHN1cHBvcnQgb2YgdHBtMl9rZXlfcHJvdGVjdG9yIGRl
cGVuZHMgb24gdGhlIHRjZzIgaW1wbGVtZW50YXRpb24gaW4gdHNzMi4gKi8KICAgZW5hYmxlID0g
ZWZpOwpAQCAtMjY1OCw2ICsyNjYxLDggQEAgbW9kdWxlID0gewogbW9kdWxlID0gewogICBuYW1l
ID0gYXNuMV90ZXN0OwogICBjb21tb24gPSB0ZXN0cy9hc24xL3Rlc3RzL0NWRS0yMDE4LTEwMDA2
NTQuYzsKKyAgY29tbW9uID0gdGVzdHMvYXNuMS90ZXN0cy9DVkUtMjAxOC0xMDAwNjU0LTFfYXNu
MV90YWIuaDsKKyAgY29tbW9uID0gdGVzdHMvYXNuMS90ZXN0cy9DVkUtMjAxOC0xMDAwNjU0LTJf
YXNuMV90YWIuaDsKICAgY29tbW9uID0gdGVzdHMvYXNuMS90ZXN0cy9vYmplY3QtaWQtZGVjb2Rp
bmcuYzsKICAgY29tbW9uID0gdGVzdHMvYXNuMS90ZXN0cy9vYmplY3QtaWQtZW5jb2RpbmcuYzsK
ICAgY29tbW9uID0gdGVzdHMvYXNuMS90ZXN0cy9vY3RldC1zdHJpbmcuYzsKQEAgLTI2NjYsNiAr
MjY3MSw3IEBAIG1vZHVsZSA9IHsKICAgY29tbW9uID0gdGVzdHMvYXNuMS90ZXN0cy9UZXN0X3Np
bXBsZS5jOwogICBjb21tb24gPSB0ZXN0cy9hc24xL3Rlc3RzL1Rlc3Rfc3RyaW5ncy5jOwogICBj
b21tb24gPSB0ZXN0cy9hc24xL2FzbjFfdGVzdC5jOworICBjb21tb24gPSB0ZXN0cy9hc24xL2Fz
bjFfdGVzdC5oOwogICBjZmxhZ3MgPSAnLVduby11bmluaXRpYWxpemVkJzsKICAgY3BwZmxhZ3Mg
PSAnLUkkKHNyY2RpcikvbGliL2xpYnRhc24xLWdydWIgLUkkKHNyY2RpcikvdGVzdHMvYXNuMS8n
OwogfTsKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
