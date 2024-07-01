Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3AA09C2BD09
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jul 2024 18:21:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sOLdq-0004e8-1k; Mon, 01 Jul 2024 14:20:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOLdm-0004dZ-D0
 for grub-devel@gnu.org; Mon, 01 Jul 2024 14:20:38 -0400
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOLdk-0000WA-BR
 for grub-devel@gnu.org; Mon, 01 Jul 2024 14:20:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1719858032; x=1720462832; i=scdbackup@gmx.net;
 bh=LDmdsHm+XkkEddW9oAS9jgD6lPViaJ3h3bJvzsUP2fA=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-Id:
 MIME-Version:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=Z5u3asce5OZHeTxl5fGzczWweMSzmVYI+6CGbQNGktaUEUcL50GZCSlX/XCCRlaa
 eIHSGtdxtXb8UXuI3OXp1vkYYDMs6EkaxD+1TJkApV7EIAEVU+EG0XLBbV+VLcwnw
 Q3fkEynpq3+y7vd/51Z5BIP03DZDucjIywGQHZBNBSbbANttKuuoq0kGChji8byfb
 hazzSSzRJM2Rb6mNmLSqDvlkxlCY7rKUFapHl0ouoyMk2jSZwQUw6mFhVgolYeNbQ
 g9xKe6zcsw6OGVSFYSnZam6M6CJ/i2aS5zb8rDnMnktHrUtP23YvGHpzHgB+/ElGe
 Bf6sO3k8NRvcfnmujA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from ts7.local ([91.8.161.246]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MHG8g-1sbUmG3R3Y-00F6YZ; Mon, 01
 Jul 2024 20:20:32 +0200
To: grub-devel@gnu.org
Subject: [PATCH] fs/iso9660.c: Correct error message for missing UUID
Date: Mon,  1 Jul 2024 20:20:13 +0200
Message-Id: <20240701182014.183541-1-scdbackup@gmx.net>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
X-Provags-ID: V03:K1:DfFIOih51HuNXi+ihHCkd1t5EUHO93PFvYQXm+0XoFZ57ZpZWTV
 pZV0dR2Jdxf4Yg+708pzbHfxME4930O57fEutrOq9++H196UeumqIejbx+U6htmygroPiLX
 yk0np9NdG2g2MpO4kbAiBpJ2JGao3w29u8Ok0nsxASCFySfN9NMmao6Ti1ZVSqzW9iW4GeO
 Bpm5beEZkpxjzmkGTtjrA==
UI-OutboundReport: notjunk:1;M01:P0:/kgzrWYc828=;8AYyuObLlgKkJIF05xwFZquMhd9
 nIts16y6IIi7mw4kuaQoUi6mm5v8mQs0nlxhHMyHjKBolvC2XPDXb7Nds9AQG8x2yul6jTegw
 b+EMLGL0pi/Nz9tEaFf/rD9CT090j2MjpetU2Xdu1Mj4qpj1lf9EMwebrUyUog22LANS+hSVv
 iTxrbFYCS4zHea8m5aKOnLbH7NH87ITln9ymx6/DwfSy5Bj4zcrRqjHpSGOK2hRMWSWYdZyZ+
 n0lSB9+VIwbzpZO7BEP9Hn4+PedhEWy4P/ZGCwUz5pnRiq/mzVwlW2AlPnQIi8wILT+OX6CJV
 UdNpw5MKtZipbe4Ikku0mEJSfRYmXZ1UL+g6TbDhLEQFvnKMYdtqsWZhP0tUbusgYmEl3ik9h
 k6IbVfpq6XjbanoAkzhAtVI8Jp+Xt20fPKeZFUdSN9eEnY60wAXcTFhQMQhc1YtSHWaTgNipJ
 GnxfY1H8PUV2aLEzuzDGLPB3YqgrUAHjq0qtnUY0adglP7x8yflAhzlBU1CLUO67zWFQtla2l
 w5ZOuY9bP1rI8FlkubBaNhXBasg//VRfNIXs3zfd36n80PVHimQZhpdW/OzcxBCVLWuOzA2Yk
 NfDYDXdJRu5l+zqn/9qYCdHCWueYCJZ2JxMgKxLje8jDVILd/SBiGeYt49NLXquGnGTbbvT/4
 WNqb3mjFULa72pLX3mtCrfJlxJQgl8+leUW40adqgfKpRuovVahH2X3SnlW+Xf+1ghtHGpPm9
 PlEq82YNnKyDkZp/qHhTMdAZYTrdCr9MwiysAzyjYGTC60oDt+5WkGwhxNB+YFVK5Ja5qXFWK
 9H+3molL47BmmTZAVZ9OURqg9Qnq4IJD7qurYyAVZZRiw=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIFVVSUQgZW1pdHRlZCBieSBmdW5jdGlvbiBncnViX2lzbzk2NjBfdXVpZCBpcyBkZXJpdmVk
IGZyb20gdGhlCklTTyA5NjYwIFByaW1hcnkgVm9sdW1lIERlc2NyaXB0b3IgZmllbGQgIlZvbHVt
ZSBNb2RpZmljYXRpb24gRGF0ZSBhbmQKVGltZSIuIEJ1dCB0aGUgZXJyb3IgbWVzc2FnZSBhYm91
dCBwb3NzaWJsZSBpbnZhbGlkIGNvbnRlbnQgb2YgdGhpcwpmaWVsZCB0YWxrcyBvZiAiY3JlYXRp
b24gZGF0ZSIgcmF0aGVyIHRoYW4gb2YgIm1vZGlmaWNhdGlvbiBkYXRlIi4KClNpZ25lZC1vZmYt
Ynk6IFRob21hcyBTY2htaXR0IDxzY2RiYWNrdXBAZ214Lm5ldD4KLS0tCiBncnViLWNvcmUvZnMv
aXNvOTY2MC5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0
aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYyBiL2dydWItY29yZS9m
cy9pc285NjYwLmMKaW5kZXggOGMzNDhiNTlhLi5hNDBjMGZjMGUgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9mcy9pc285NjYwLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2lzbzk2NjAuYwpAQCAtMTE2Niw3
ICsxMTY2LDcgQEAgZ3J1Yl9pc285NjYwX3V1aWQgKGdydWJfZGV2aWNlX3QgZGV2aWNlLCBjaGFy
ICoqdXVpZCkKIAkgICYmICEgZGF0YS0+dm9sZGVzYy5tb2RpZmllZC5zZWNvbmRbMF0gJiYgISBk
YXRhLT52b2xkZXNjLm1vZGlmaWVkLnNlY29uZFsxXQogCSAgJiYgISBkYXRhLT52b2xkZXNjLm1v
ZGlmaWVkLmh1bmRyZWR0aFswXSAmJiAhIGRhdGEtPnZvbGRlc2MubW9kaWZpZWQuaHVuZHJlZHRo
WzFdKQogCXsKLQkgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9OVU1CRVIsICJubyBjcmVhdGlv
biBkYXRlIGluIGZpbGVzeXN0ZW0gdG8gZ2VuZXJhdGUgVVVJRCIpOworCSAgZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQkFEX05VTUJFUiwgIm5vIG1vZGlmaWNhdGlvbiBkYXRlIGluIGZpbGVzeXN0ZW0g
dG8gZ2VuZXJhdGUgVVVJRCIpOwogCSAgKnV1aWQgPSBOVUxMOwogCX0KICAgICAgIGVsc2UKLS0K
Mi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
