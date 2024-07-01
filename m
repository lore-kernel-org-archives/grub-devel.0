Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BBDEEC3065A
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jul 2024 18:21:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sOLdy-0004fJ-9A; Mon, 01 Jul 2024 14:20:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOLdw-0004f6-UJ
 for grub-devel@gnu.org; Mon, 01 Jul 2024 14:20:48 -0400
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOLdv-0000X9-Cq
 for grub-devel@gnu.org; Mon, 01 Jul 2024 14:20:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1719858045; x=1720462845; i=scdbackup@gmx.net;
 bh=LDmdsHm+XkkEddW9oAS9jgD6lPViaJ3h3bJvzsUP2fA=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-Id:In-Reply-To:
 References:MIME-Version:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=RFwydqf3Kzi0yABwD+EjwklmSxtIZR+qTKAdL/mZ+kPX2sTKcalX4B2MychhBWhw
 dH+B/bTEVMK+NEjNjw8V4sRBm1joSv90qhsDweASx/YiUYfjrwhEh3acd15ONwW6o
 T9nMfGFbUgHDYFObFvcBTp/58uzBJ1D0N7NnX+WfOl2LucQvZumBzlgEMb0EWuTz2
 zx5uKBI5JSXmU2H1waHfT1FnONb7pFMO/yQTv2j1dgeu0C4kgkn9EzslaVq8t6w2F
 nVkyhSuOiPZRGMt0EZnr7XLxs6ZApYL549A4efY3dS1wB568Gwlvzkfs0bcpZ+0Hr
 gh81UZAn91zQwHLmzQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from ts7.local ([91.8.161.246]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MacOW-1rqfaB396A-00caST; Mon, 01
 Jul 2024 20:20:45 +0200
To: grub-devel@gnu.org
Subject: [PATCH] fs/iso9660.c: Correct error message for missing UUID
Date: Mon,  1 Jul 2024 20:20:14 +0200
Message-Id: <20240701182014.183541-2-scdbackup@gmx.net>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240701182014.183541-1-scdbackup@gmx.net>
References: <20240701182014.183541-1-scdbackup@gmx.net>
MIME-Version: 1.0
X-Provags-ID: V03:K1:5KQKOtz6Ks7iw6efU/li2/aZGE5iJGFnENyx1goXZzgeTBLbtb6
 r3GFEe/+po7xxfmNUsMDeyljmcqashugz7SZVRZXVO6Rr41SImrLU1RoUfMfWCArnHSRt1L
 71pSJAnUOryPL2nhy1al6HzLizmmRHF4a6zpb78Suzpz0MiG/PlROrFXMMOEvvGiIqWjSkP
 1QGaVjLt1kpoIDPCo9nqg==
UI-OutboundReport: notjunk:1;M01:P0:zTej4PdQQKc=;4IqsiPuizO3i7MwT8sMNfZeo2c+
 oeMv904d3oRmvf6cV3jT9JtTzdl9BIqDUY1fpfFbg79p6h5jIdNH9H/L8OtNkOem5k4lU/2Az
 iSgER2EJk+BtPWzRRj7hklRCcDDyOAM+bDf71rp1Ne8/pTNypislV1BKHpZNs70FWJDql1V5S
 xEBDIcGxO70fUQK4F8zpMi0KyTimcsPaGzaFNUzU4zrcfmInHLNcTkePLfvzLoU/r0+d04+Mz
 KxYOH+dPmQND0w6vtUWsHFBCqX6R+Xl/Tip6vrCgZDU+c8SOxC0zUZPBNhKaFsEfGrZev0avN
 +W5xPdneeVuMr2FBbRbXzlnkz8HfK6/O66U4QSuSuN3Pwr9TgnSNbMH9/bKODjUeeJKgT3kyL
 xSwySJ7x1XmE7OK6PnNkwj7kXsMEg6UbE2973dj/gNaVDtva4o68BFNpLcB7iv87fmhAbBwkL
 4zPRRB9EZcSngYP+aZ4lVTLc5Doy8iLh/6qxVa6ssWZ8ChhgXzGp/hSDM74EpNrTHQLDDc5oT
 2y4xT6Dxe0hmE3lwx8BNnBFk/n11EmZUuyFKdqx0C1cq1dCQZpYc0kmNgBKkdoTQHrX/v4BcP
 3AkwVMBTz/VkO+lUhbai3CRFrhOAQOmQ0zTJ2WVVkrmeEUjwj8cskwTQz4f36JzijBQ0DMbk5
 wjHuQDdYSvTVT44AV0bab8wE4sT2UUom7hLdMxOghw5QbK1uvUU8U3GjyWb1j2uUHnLL2O8O1
 LMpll+onjsiFkE6V8QEVwpjTJO4Rq24rbBua5OrsHIC9OT5ibjuLZKVcN/BRiVBy7IAr72Jzx
 49ptwWB/Ma9GdWED6beOjPf6gb6qQIkwtjkDYkT7EEzZ0=
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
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
