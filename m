Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 621A7C27C79
	for <grub-devel@archiver.kernel.org>; Thu, 20 Jun 2024 20:06:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKO2a-0000lK-Bf; Thu, 20 Jun 2024 16:05:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sKO2V-0000kg-2f
 for grub-devel@gnu.org; Thu, 20 Jun 2024 16:05:48 -0400
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sKO2T-0002we-2X
 for grub-devel@gnu.org; Thu, 20 Jun 2024 16:05:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718913943; x=1719518743; i=scdbackup@gmx.net;
 bh=qf019KNyBf+l0gDXMeKT8PQ3vF725i/sqs7Xm402+As=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-Id:In-Reply-To:
 References:MIME-Version:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=JEivnRYel4lB9PbQJLHwy8kzlaeSw8Hu8qug+7oN6hh6OPC9d6Kvb0rgTPCJ4FOB
 JCq1L0dCiaahSew0QONB2/jGu3vZg0yF9rZ/kEU7+6SP1naukptF5PRMNYNyk6sXW
 rFnAy1mVT7YbxolwELAzxSPRBy93KbZRvqJeOg4x+6/Drv0XGBtyhkhmOvfhodqjn
 Y6hwhsB38PIuR+BNlW0x+hMirdtV11ewhrC3vZq0OxX1TM0DYIsbeD8ieVUwQ+jwf
 DYV8y83w2ADTKhOFfedLE7EgjSCoqSgYxJ0vhF0HzwpBCefxaWI2xqFcxpwheLInW
 +UMnK+tbWRmXB0JK/g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from ts7.local ([84.179.232.55]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MjS9I-1snQ8j0bL0-00djkA; Thu, 20
 Jun 2024 22:05:43 +0200
To: grub-devel@gnu.org
Subject: [PATCH 2/2] tests: Use new grub-fstest option -E with iso9660_ce_loop
 test
Date: Thu, 20 Jun 2024 22:05:04 +0200
Message-Id: <20240620200504.466683-3-scdbackup@gmx.net>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240620200504.466683-1-scdbackup@gmx.net>
References: <20240620200504.466683-1-scdbackup@gmx.net>
MIME-Version: 1.0
X-Provags-ID: V03:K1:04/WAajUsQZrYX3XhWnQ1eQL/UbRxA9TzYE+/xrYacuvt+Ro3as
 8jmxk1wxTKA/R2eBBo5XH/o/ltIOX4FJmja+grWYKUXCTUisIb2jRb46y6GhzQF1+/LVDhg
 h+mI4juqwz8yyiHOKEXP7xPJuAXBT6DGx5l7EF+zB+f7DCFZebhXhYKZSplP6/B921jha1N
 megy2VKAqRdziV4xMefsg==
UI-OutboundReport: notjunk:1;M01:P0:UylJf9pnIWU=;QJzMK3m1rwYz/wA7+mkgF1fxY68
 LepFTlnwAjP8KqoNDi5tT8AumQJJUPNvQSuZ+uMxzOgw3ChfiDFcmzx+TpDR11J+4HOxhXg6Y
 dswKM5GkalD53AZMMt+JZ/1W3sol1ACzwx5s8kQN7gJVbM4oj+kzLCTxUafJucY7kc06iJ68s
 T2asHhVUGC0nfNRAUdQuG0IvH5Co90cPko6JKDk5AqecBf6HFnl0hn4M9o98KeXMids7l1x1h
 d3QmQMaUIHdMYpT1CZVO2lRnFBJFgD5o2ecUjrPMbO60uh6/2da2f5cCiBR2ds+MhVkW4UlBq
 N/UVTJAOR9dzNpLGPJ1mWdVF61oYzbXGLPTyfzxsV50jOgX9ZmowbyvOA6QglT6sarwht+sKe
 cWZTY8wnPnYu4Qfc4uQk6z4U5yn6fn1jKeHtyQTdmLR7lCLgfyClfSe/K1Fk6EIZx81P5xoRn
 zmemTP14tPlbkB3+NETU9lwo5WyxkfDbBPiFpcSywXWZU/L/aq8Bw0T3ayDKTHmrdlii3Jkvs
 DfShWFPu0UyrQVqzY5B+uNi+yCWXD+FTdjMiG4Sj0r7XCUx1XsbRovXScPs4cQ472bfc4jyX/
 3vHHKU1jvpgGrU+uYKv4BSv4tgxekab8eMMBthyqzGBFInPD78QtnC2By4W2vGQ6Zcw5LNemq
 VYwBjkV+47CHkp0HVAzYfPFVo3qtolmAkNDQZxbswayJlkLkmZ2U20+02Pk3U8X4xIXDylTmZ
 tGHd18w9JWnv0nH4yT33H4DTKs5VR79qGaIjfnGIPIpPNEiTueTdNMiwsf+L0FBlNAWeg6OwI
 19YkPjTxZVIWrSfbF3y/sZzrSmIfdTErI8VftHdp0OqJw=
Received-SPF: pass client-ip=212.227.15.15; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhpcyBwYXJ0IG9mIHRlc3RzL2lzbzk2NjBfdGVzdCB3b3JrcyBvbiBhbiBpbnRlbnRpb25hbGx5
IGJhZCBJU08gd2hpY2gKd2l0aCBvbGRlciB2ZXJzaW9ucyBvZiBHUlVCIHdpbGwgY2F1c2UgYW4g
ZW5kbGVzcyBjeWNsZS4gVGhlcmVmb3JlIHRoZQp0ZXN0IHJ1bnMgZ3J1Yi1mc3Rlc3QgdW5kZXIg
dGhlIHByb2dyYW0gdGltZW91dC4gQSBub24temVybyBleGl0IHZhbHVlCmlzIHRha2VuIGFzIGlu
ZGljYXRpb24gdGhhdCB0aGUgdGltZW91dCB3YXMgdHJpZ2dlcmVkLiBOb24tZW1wdHkgb3V0cHV0
CmZyb20gZ3J1Yi1mc3Rlc3QgaXMgdGFrZW4gYXMgaW5kaWNhdGlvbiB0aGF0IGEgQ0UgZW50cnkg
d2FzIHNraXBwZWQgYnkgYW4Kb2xkIGJ1ZywgdGh1cyBicmVha2luZyB0aGUgZW5kbGVzcyBjeWNs
ZSBieSBtaXN0YWtlLgoKQSBjaGFuZ2UgaW4gZ3J1Yi1mc3Rlc3QgY2F1c2VzIG91dHB1dCBvZiBh
biBlcnJvciBtZXNzYWdlIGFuZCBhIG5vbi16ZXJvCmV4aXQgdmFsdWUgd2hlbiB0aGUgYmFkIElT
TyBpcyBoYW5kbGVkIHByb3Blcmx5LgoKU28gYWRkIHRoZSBuZXcgZ3J1Yi1mc3Rlc3Qgb3B0aW9u
IC1FIHRvIHRoZSBydW4gb2YgZ3J1Yi1mc3Rlc3Qgb24KaXNvOTY2MF9jZV9sb29wLmlzbyBhbmQg
aXNvOTY2MF9jZV9sb29wMi5pc28uIFRoaXMgc3VwcHJlc3NlcyB0aGUgZXJyb3IKbWVzc2FnZSBh
bmQgdGhlIG5vbi16ZXJvIGV4aXQgdmFsdWUuCgpTaWduZWQtb2ZmLWJ5OiBUaG9tYXMgU2NobWl0
dCA8c2NkYmFja3VwQGdteC5uZXQ+Ci0tLQogdGVzdHMvaXNvOTY2MF90ZXN0LmluIHwgMiArLQog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvdGVzdHMvaXNvOTY2MF90ZXN0LmluIGIvdGVzdHMvaXNvOTY2MF90ZXN0LmluCmluZGV4IGEx
Zjc1MmFkZi4uNjc3Yzc3N2Q5IDEwMDY0NAotLS0gYS90ZXN0cy9pc285NjYwX3Rlc3QuaW4KKysr
IGIvdGVzdHMvaXNvOTY2MF90ZXN0LmluCkBAIC0yMCw3ICsyMCw3IEBAIGZvciBmcyBpbiBpc285
NjYwX2NlX2xvb3AgaXNvOTY2MF9jZV9sb29wMjsgZG8KICAgICB7IGVjaG8gIkZhaWxlZCB0byBt
YWtlIHRlbXBvcmFyeSBkaXJlY3RvcnkiOyBleGl0IDk5OyB9CiAgIGd1bnppcCA8IiRzcmNkaXIi
L3Rlc3RzLyR7ZnN9Lmlzby5neiA+IiR7dGVtcGRpcn0vJHtmc30uaXNvIiB8fCBleGl0IDk5CiAg
IG91dHB1dD0kKExDX0FMTD1DIHRpbWVvdXQgLXMgS0lMTCAiNjAiIFwKLSAgICAiQGJ1aWxkZGly
QC9ncnViLWZzdGVzdCIgIiR7dGVtcGRpcn0vJHtmc30uaXNvIiBscyAvICkgfHwgcmV0PSQ/Cisg
ICAgIkBidWlsZGRpckAvZ3J1Yi1mc3Rlc3QiIC1FICIke3RlbXBkaXJ9LyR7ZnN9LmlzbyIgbHMg
LyApIHx8IHJldD0kPwogICBybSAtcmYgIiR0ZW1wZGlyIgogICBpZiBbICIke3JldDotMH0iIC1u
ZSAwIC1vIC1uICIkb3V0cHV0IiBdOyB0aGVuCiAgICAgZWNobyAiRkFJTCAoJGZzKSIKLS0KMi4z
OS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
