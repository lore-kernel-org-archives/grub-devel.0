Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 619A6E77184
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 08:13:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tOBe2-0001wu-3J; Thu, 19 Dec 2024 03:12:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tOBdz-0001wI-Od
 for grub-devel@gnu.org; Thu, 19 Dec 2024 03:12:27 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tOBdy-0008Tm-0l
 for grub-devel@gnu.org; Thu, 19 Dec 2024 03:12:27 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-385ef8b64b3so370670f8f.0
 for <grub-devel@gnu.org>; Thu, 19 Dec 2024 00:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734595943; x=1735200743; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=55cNmED148Rpj8PADtcep26buHLLIczDY6Djk0nFFv4=;
 b=WErnKOAw7OE/mfPiqzFTZylMpqBiFgrrqm8dvtHqkjoPIfMa6P+MLQlC8L8jHfWYqB
 97JX1bE3PZmMNGlu+wYF1mkiQ9U4uO8whwYhPX+GC606KcWYIWymfMbEvMOSGz/1mmMt
 nIGnf8vNjJzGkyYhfZ0Eq+s6nKCn4mPvQNevtKrrKFdSvzd5OvgkMkZvmsW/6/Q1sVYh
 eHvZTZZW8ucja+1QuqI92UXROsnzO39OJWlg9+pPbfTd6qUBKE5CuMp8ncs2l54LvTY0
 o74QYwfPhw70KKhY/TNN8uHAZ7Lo7LzRKXc01r942guCIxQlZ8PgNJjHQMhJWhFEzsYV
 doyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734595943; x=1735200743;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=55cNmED148Rpj8PADtcep26buHLLIczDY6Djk0nFFv4=;
 b=UkUq+LRDfg2T/00Koqyp3cA0SCHcXUO+LDdtJv1E1BEgzroBtsSkv18LipdWq/BwVz
 LMhtP7Xqxjn7epIrBoylt26/8h8aqHJkaCJdKMl2oV+GcOrIlt3TwKwP3RrFcshLC/cw
 RFAcRn/N9oQ00IK73vRA5Wmew7PxG4RzKZS6AAvrMSupq4jEpBymCPeHCJPC6DtuBHO3
 wXiwac02+mZxq6ijIGNFBCaxfR5jo9eiRekz+loy9KQFQuhbq3hrwOlNU0ZM9FoE9j0r
 zBI/rEuStiL+MPxvLzGQRhw5AEYV9U73Z3tPZjGVccOZz0uC93xRsmwHmLiVZPn5q9Uq
 qDew==
X-Gm-Message-State: AOJu0YyXEY8Ecb3IK9A3MMxdlXCpZE3r38sMMASVMWLgjZBwoR6wE2ZL
 E4F0y/OWC4jPsZmAI7wyPpzyzkOo0oRY90hV0gjLfUpvcOnDEMvymg21dnT5ocm2MEw7zSJm9Lb
 w
X-Gm-Gg: ASbGnctkH+vTXLhSE2PdDgPe/FkgOvUKO0tV5cUbucI7d4Q4IrEKddgsctr2tG64bVJ
 UlfeRtfvuH32YKJRKOA0BxpPf3uHawxDa7MsxMthKP+g7a/7mlJwv2kwbKh01WcmfhwRfGGiSIo
 dgacfSwDBBwzOMbGQn2NfkQMDquWh0HC/LY8QmLgoo4CFBXdnqufbz6Av7T7/5Pwuz2YjwdYRHD
 JkQ9jnfJmsCLmwR2Qh/UZEjPTzGGwjP21q4crCq1Nh9TG7RtRvmx/hI1jo8TlyAzVY4i8aaz5Z6
 Lj/Sl4VX
X-Google-Smtp-Source: AGHT+IHCedslO927q1yQlGBCM4TxzmfSHEdaATcRizYNI6+M87anQvlQ4nkr8wL5ve1xwsnAeYuFUg==
X-Received: by 2002:a05:6000:4b15:b0:385:e1eb:a7be with SMTP id
 ffacd0b85a97d-388e4d58fd4mr5544060f8f.26.1734595943351; 
 Thu, 19 Dec 2024 00:12:23 -0800 (PST)
Received: from localhost (111-240-151-87.dynamic-ip.hinet.net.
 [111.240.151.87]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-219dca01924sm7099475ad.246.2024.12.19.00.12.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Dec 2024 00:12:22 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 00/10] TPM2 key protector follow-up patches
Date: Thu, 19 Dec 2024 16:12:10 +0800
Message-ID: <20241219081220.22076-1-glin@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=glin@suse.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z2l0OiBodHRwczovL2dpdGh1Yi5jb20vbGNwL2dydWIyL3RyZWUvdHBtMi1mb2xsb3ctdXAKClRo
aXMgcGF0Y2hzZXQgaXMgdGhlIGNvbGxlY3Rpb24gb2Ygc2V2ZXJhbCBlbmhhbmNlbWVudHMgZm9y
IFRQTTIga2V5CnByb3RlY3Rvci4KCiogUGF0Y2ggMSBpbnRyb2R1Y2VzIHRoZSBQQ1IgZHVtcCB0
byBoZWxwIGRlYnVnZ2luZyBwb2xpY3kgZmFpbC4KKiBQYXRjaCAyfjMgYWRkcyB0aGUgbmV3IGNv
bW1hbmQgdG8gZHVtcCBQQ1JzIGluIEdSVUIgc2hlbGwgYW5kIHRoZQoqIGRvY3VtZW50YXRpb24g
b2YgdGhlIGNvbW1hbmQuCiogUGF0Y2ggNCBmaXhlcyBhIG1pbm9yIGlzc3VlIGluIHRzczIuCiog
UGF0Y2ggNX44IGV4dGVuZHMgdGhlIE5WIGluZGV4IG1vZGUgdG8gc3VwcG9ydCAnTlYgaW5kZXgn
IGhhbmRsZXMKICBhbmQgVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQuCiAgLSBUaGFua3MgdG8gSmFt
ZXMgQm90dG9tbGV5IGZvciBob3cgdG8gZGV0ZWN0IFRQTSAyLjAgS2V5IEZpbGUgZm9ybWF0Lgog
ICAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMTEv
bXNnMDAwNzguaHRtbAoqIFBhdGNoIDl+MTAgdXBkYXRlIHRoZSB0ZXN0IGNhc2VzIGFuZCB0aGUg
ZG9jdW1lbnRhdGlvbiBmb3IgTlYgaW5kZXgKICBtb2RlLgoKR2FyeSBMaW4gKDEwKToKICB0cG0y
X2tleV9wcm90ZWN0b3I6IGR1bXAgUENScyBvbiBwb2xpY3kgZmFpbAogIHRwbTJfa2V5X3Byb3Rl
Y3RvcjogQWRkICd0cG0yX2R1bXBfcGNyJyBjb21tYW5kCiAgZG9jczogRG9jdW1lbnQgdHBtMl9k
dW1wX3BjcgogIHRzczI6IEZpeCB0aGUgbWlzc2luZyBhdXRoQ29tbWFuZAogIHRzczI6IEFkZCBU
UE0gMi4wIE5WIGluZGV4IGNvbW1hbmRzCiAgdHBtMl9rZXlfcHJvdGVjdG9yOiBVbnNlYWwga2V5
IGZyb20gYSBidWZmZXIKICB0cG0yX2tleV9wcm90ZWN0b3I6IFN1cHBvcnQgTlYgaW5kZXggaGFu
ZGxlcwogIHV0aWwvZ3J1Yi1wcm90ZWN0OiBTdXBwb3J0IE5WIGluZGV4IG1vZGUKICB0ZXN0cy90
cG0yX2tleV9wcm90ZWN0b3JfdGVzdDogQW1lbmQgdGhlIE5WIGluZGV4IG1vZGUgdGVzdAogIGRv
Y3M6IFVwZGF0ZSBOViBpbmRleCBtb2RlIG9mIFRQTTIga2V5IHByb3RlY3RvcgoKIGRvY3MvZ3J1
Yi50ZXhpICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8IDE5OCArKysrKysrKy0tCiAu
Li4vY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jICAgICAgfCAzNDcgKysrKysr
KysrKysrKystLS0KIGdydWItY29yZS9saWIvdHNzMi90cG0yX2NtZC5jICAgICAgICAgICAgICAg
ICB8IDIxMSArKysrKysrKysrLQogZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmggICAgICAg
ICAgICAgICAgIHwgIDMyICsrCiBncnViLWNvcmUvbGliL3RzczIvdHNzMl9tdS5jICAgICAgICAg
ICAgICAgICAgfCAgMzkgKysKIGdydWItY29yZS9saWIvdHNzMi90c3MyX211LmggICAgICAgICAg
ICAgICAgICB8ICAxMiArCiBncnViLWNvcmUvbGliL3RzczIvdHNzMl90eXBlcy5oICAgICAgICAg
ICAgICAgfCAgIDYgKwogdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gICAgICAgICAg
ICAgIHwgMTUxICsrKy0tLS0tCiB1dGlsL2dydWItcHJvdGVjdC5jICAgICAgICAgICAgICAgICAg
ICAgICAgICAgfCAzNTggKysrKysrKysrKysrKysrLS0tCiA5IGZpbGVzIGNoYW5nZWQsIDExMjIg
aW5zZXJ0aW9ucygrKSwgMjMyIGRlbGV0aW9ucygtKQoKLS0gCjIuNDMuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
