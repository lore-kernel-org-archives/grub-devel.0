Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2F12DE77184
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 20:41:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tONKU-0000p8-Oe; Thu, 19 Dec 2024 15:41:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yuriz@vodafonemail.de>)
 id 1tON8w-0006XC-NT
 for grub-devel@gnu.org; Thu, 19 Dec 2024 15:29:10 -0500
Received: from mr6.vodafonemail.de ([145.253.228.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yuriz@vodafonemail.de>)
 id 1tON8u-0001gB-UT
 for grub-devel@gnu.org; Thu, 19 Dec 2024 15:29:10 -0500
Received: from smtp.vodafone.de (unknown [10.0.0.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by mr6.vodafonemail.de (Postfix) with ESMTPS id 4YDhw56Tmgz1yFp;
 Thu, 19 Dec 2024 20:28:49 +0000 (UTC)
Received: from tachyon.qrv-systems.net
 (ip-095-222-025-162.um34.pools.vodafone-ip.de [95.222.25.162])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp.vodafone.de (Postfix) with ESMTPSA id 4YDhvt3bwjz904q;
 Thu, 19 Dec 2024 20:28:39 +0000 (UTC)
Received: from freedom.qrv-systems.net (freedom [192.168.0.65])
 by tachyon.qrv-systems.net (Postfix) with ESMTP id 01A982E00C4;
 Thu, 19 Dec 2024 21:28:39 +0100 (CET)
Received: by freedom.qrv-systems.net (Postfix, from userid 516)
 id C6F051F0367; Thu, 19 Dec 2024 21:28:38 +0100 (CET)
From: Yuri Zaporozhets <yuriz@qrv-systems.net>
To: grub-devel@gnu.org
Cc: Yuri Zaporozhets <yuriz@qrv-systems.net>
Subject: [PATCH] multiboot2: preparation to add RISC-V (64-bit) support
Date: Thu, 19 Dec 2024 21:27:43 +0100
Message-ID: <20241219202802.39741-1-yuriz@qrv-systems.net>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-purgate-type: clean
X-purgate: clean
X-purgate-size: 2009
X-purgate-ID: 155817::1734640125-BEFFC477-89F3583E/0/0
Received-SPF: pass client-ip=145.253.228.166;
 envelope-from=yuriz@vodafonemail.de; helo=mr6.vodafonemail.de
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.248, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 19 Dec 2024 15:41:04 -0500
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

SW4gcHJlcGFyYXRpb24gb2YgYWRkaW5nIFJJU0MtViAoNjQtYml0KSBzdXBwb3J0IHRvIG11bHRp
Ym9vdDI6CiAgICAqIG5ldyBmaWxlIGluY2x1ZGUvZ3J1Yi9yaXNjdjY0L211bHRpYm9vdC5oIGFk
ZGVkCiAgICAqIE1VTFRJQk9PVDJfQVJDSElURUNUVVJFX1JJU0NWNjQgZGVmaW5pdGlvbiBhZGRl
ZAoKU2lnbmVkLW9mZi1ieTogWXVyaSBaYXBvcm96aGV0cyA8eXVyaXpAcXJ2LXN5c3RlbXMubmV0
PgotLS0KIGluY2x1ZGUvZ3J1Yi9yaXNjdjY0L211bHRpYm9vdC5oIHwgMjQgKysrKysrKysrKysr
KysrKysrKysrKysrCiBpbmNsdWRlL211bHRpYm9vdDIuaCAgICAgICAgICAgICB8ICAxICsKIDIg
ZmlsZXMgY2hhbmdlZCwgMjUgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1
ZGUvZ3J1Yi9yaXNjdjY0L211bHRpYm9vdC5oCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Jp
c2N2NjQvbXVsdGlib290LmggYi9pbmNsdWRlL2dydWIvcmlzY3Y2NC9tdWx0aWJvb3QuaApuZXcg
ZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLmY0NTUwYTA0NgotLS0gL2Rldi9udWxs
CisrKyBiL2luY2x1ZGUvZ3J1Yi9yaXNjdjY0L211bHRpYm9vdC5oCkBAIC0wLDAgKzEsMjQgQEAK
Ky8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdo
dCAoQykgMjAwMiwyMDAzLDIwMDQsMjAwNywyMDA4LDIwMDkgIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgorICoKKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0
cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdO
VSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICogIHRoZSBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9yCisg
KiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisgKiAgR1JVQiBpcyBk
aXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAorICogIGJ1dCBX
SVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9m
CisgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NF
LiAgU2VlIHRoZQorICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFp
bHMuCisgKgorICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBH
ZW5lcmFsIFB1YmxpYyBMaWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUg
PGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpZm5kZWYgR1JVQl9NVUxU
SUJPT1RfQ1BVX0hFQURFUgorI2RlZmluZSBHUlVCX01VTFRJQk9PVF9DUFVfSEVBREVSCTEKKwor
I2RlZmluZSBNVUxUSUJPT1QyX0FSQ0hJVEVDVFVSRV9DVVJSRU5UIE1VTFRJQk9PVDJfQVJDSElU
RUNUVVJFX1JJU0NWNjQKKworI2VuZGlmCmRpZmYgLS1naXQgYS9pbmNsdWRlL211bHRpYm9vdDIu
aCBiL2luY2x1ZGUvbXVsdGlib290Mi5oCmluZGV4IGEwMzlhYTA0My4uN2IyNWM3OTNmIDEwMDY0
NAotLS0gYS9pbmNsdWRlL211bHRpYm9vdDIuaAorKysgYi9pbmNsdWRlL211bHRpYm9vdDIuaApA
QCAtNzcsNiArNzcsNyBAQAogCiAjZGVmaW5lIE1VTFRJQk9PVDJfQVJDSElURUNUVVJFX0kzODYg
IDAKICNkZWZpbmUgTVVMVElCT09UMl9BUkNISVRFQ1RVUkVfTUlQUzMyICA0CisjZGVmaW5lIE1V
TFRJQk9PVDJfQVJDSElURUNUVVJFX1JJU0NWNjQgNQogI2RlZmluZSBNVUxUSUJPT1RfSEVBREVS
X1RBR19PUFRJT05BTCAxCiAKICNkZWZpbmUgTVVMVElCT09UX0xPQURfUFJFRkVSRU5DRV9OT05F
IDAKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
