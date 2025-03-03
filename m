Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 26B8BC282C5
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 08:13:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0uw-0006dD-8B; Mon, 03 Mar 2025 03:12:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0ud-0006NY-QS
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:31 -0500
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0uc-0006P7-5S
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:12:31 -0500
Received: by mail-qk1-x730.google.com with SMTP id
 af79cd13be357-7c3be0d212fso90864485a.2
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 00:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740989548;
 x=1741594348; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=WyfGWVnc2YeD4vBrt4AX0+RrZ7MVChxG8ObXzec64/w=;
 b=p9qJRjwO2mPXRRfl3SP+rzv/Qwk/6xstLT9itxq/mGitioFesSMOk5/wuk82xSHYEL
 R7FK8UY9c4xLTat1SJUTJCpV3rbtZA6dOSCXDF0zuv78JuGx//uu2S1WyX2u+y0hrxLb
 BsR4GylNUvuMj8RGy0DHQRx+i/Byf8d2VUSYe8otYyXFWPalNx81S4/av9QODFFFrA6b
 oX8OgnowFgMYfsnS7x8RgGL9lwuofKsfaZkICVs/E3GMGtmh71lUGqd7x8DDud3SUZ6e
 hOiuNeSfJarloD3uSVOXKSEGY/JI7SozgiXFV5x96pNuslR8Q2BwoAxezvpsExznxl0E
 KA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740989548; x=1741594348;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=WyfGWVnc2YeD4vBrt4AX0+RrZ7MVChxG8ObXzec64/w=;
 b=PJVluto9Gf9yneIkq4yblf7LOn6u8s/shvopn7SYD7HCpuGPwzKQ8B2DI6x9GMjaSJ
 NaRN0h1V8zX+7Tdfed83Nk41Xq0OMPz565J8cvW55jiQX2VN3hjbDklbNTYMPznhDbIN
 CDqg9soerTmpsfE+e8AQ23uk2Ht8OAtQ5q2pTPcrw7hdhpD8rgEYaNOwCPp3CFHr4MdO
 +Bq1PHY6mOhljHrWI7VEEUCiOyoIUWJk5UiZD5fm65VYx8+5Hv6X3iX5nAcQGsLWHXYd
 sRjuRSFBc7e4dZfpquNc3MQyaXoPDfhM7SYj5XbhEXIofXMO8NVIsy+uvzcJ0vCWRC05
 qoQg==
X-Gm-Message-State: AOJu0Yzynn+T95ZidBnRiabYN3121L0sNIc3kK3+vD6Sk1bjMbKDp/8y
 4Ud542tUj2Rr6xF3zRaDteoRsTnHo5YFc5jYKIFue4bIBRV4cOxX7NQ6jDZzXuawDIFac99q574
 =
X-Gm-Gg: ASbGncu840oYaytyHCPweS+XRseKvY2EhuNVOeqZTDU54bceppyDXB0I2snSeC0WqvQ
 0HcgIPv6vYuH9YT1nOXCuMHRTgpgnNQ7EcyauMqQ6UIjv53yMKzFsjui1aUx1IzNtuGjlzf8qsX
 8EtIaeO9F2dvmUnlu16Ak4IPRoaxPWCw6+bHrJkJAM7Ibt9wlWaunnl5DeEbvpiQhYalmu0/r8N
 mScOcVfRCah8T4bEauh4rjbbRU7Lo/gycXhlDZxZu+4+HM6Tn4HmgI8/gTRJveFWH/ckgHZXaTA
 oC7AuWCZqHWywX6kTf8Sm1nIPKEXoRAx2oU0FAMQzJWWtpzXz9HfoDzQKPIZCNahAw==
X-Google-Smtp-Source: AGHT+IHQtg871sCObtihmqYe7Z98FDnDJNQhgVrH7aDDzSVZh9u0FyDMYrjOzFIj59CGe4lDcIBv8Q==
X-Received: by 2002:a05:620a:2495:b0:7c0:97c2:cff3 with SMTP id
 af79cd13be357-7c39c4b6081mr1893161985a.18.1740989547955; 
 Mon, 03 Mar 2025 00:12:27 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c3c1c5b10asm58798585a.100.2025.03.03.00.12.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 00:12:27 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/6] tests: Cleanup generated files on expected failure in
 grub_cmd_cryptomount
Date: Mon,  3 Mar 2025 02:12:02 -0600
Message-Id: <f94ebf9f040e1350fa8696dc30c0c0b7604f8dad.1740988397.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1740988397.git.development@efficientek.com>
References: <cover.1740988397.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=development@efficientek.com; helo=mail-qk1-x730.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yi1zaGVsbC1sdWtzLXRlc3RlciBvbmx5IGNsZWFucyB1cCBnZW5lcmF0ZWQgZmlsZXMgd2hl
biB0aGUgdGVzdCBpdApydW5zIHJldHVybnMgc3VjY2Vzcy4gU29tZXRpbWVzIHRlc3RzIGFyZSBy
dW4gdGhhdCBzaG91bGQgZmFpbC4gQWRkIGEKLS14ZmFpbCBhcmd1bWVudCB0byBncnViLXNoZWxs
LWx1a3MtdGVzdGVyIGFuZCBwYXNzIGl0IGZyb20KZ3J1Yl9jbWRfY3J5cHRvbW91bnQgd2hlbiBp
bnZva2luZyBhIHRlc3QgdGhhdCBpcyBleHBlY3RlZCB0byBmYWlsLgoKUmVwb3J0ZWQtYnk6IFRo
b21hcyBTY2htaXR0IDxzY2RiYWNrdXBAZ214Lm5ldD4KU2lnbmVkLW9mZi1ieTogR2xlbm4gV2Fz
aGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiB0ZXN0cy9ncnViX2NtZF9j
cnlwdG9tb3VudC5pbiAgICAgICAgfCAxICsKIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRl
c3Rlci5pbiB8IDYgKysrKystCiAyIGZpbGVzIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluIGIv
dGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4KaW5kZXggZjRkOGYzNTQ3M2QwLi42M2VkOGU1
MWJlYzMgMTAwNjQ0Ci0tLSBhL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCisrKyBiL3Rl
c3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCkBAIC00OCw2ICs0OCw3IEBAIF90ZXN0Y2FzZSgp
IHsKICAgICBfVE1QRElSPSRUTVBESVIKICAgICBUTVBESVI9JFRNUERJUi9gZWNobyAtbiAiJChk
YXRlICslcykuJExPR1BSRUZJWCIgfCBzZWQgLWUgJ3MsWyAvXSxfLGcnIC1lICdzLDokLCxnJ2AK
ICAgICBta2RpciAtcCAiJFRNUERJUiIKKyAgICBzZXQgLS0gIiRAIiAkKFsgIiR7RVhQRUNURURS
RVN9IiAtZXEgMSBdICYmIGVjaG8gIi0teGZhaWwiKQogCiAgICAgb3V0cHV0PWAiJEAiIDI+JjFg
IHx8IHJlcz0kPwogICAgIFRNUERJUj0kX1RNUERJUgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9n
cnViLXNoZWxsLWx1a3MtdGVzdGVyLmluIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVz
dGVyLmluCmluZGV4IDg1NWFkMzljMTljMy4uYWJiMDAxM2U0Mzg3IDEwMDY0NAotLS0gYS90ZXN0
cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLXNo
ZWxsLWx1a3MtdGVzdGVyLmluCkBAIC0zNiw2ICszNiw3IEBAIGtleWZpbGU9CiBrZXlmaWxlX29m
ZnNldD0KIGtleWZpbGVfc2l6ZT0KIEtFWUZJTEVfU0laRV9NQVg9NDA5NgorZXhwZWN0ZWRfcmVz
PTAKIAogZGVidWc9IiR7R1JVQl9TSEVMTF9MVUtTX0RFRkFVTFRfREVCVUc6LSRHUlVCX1RFU1Rf
REVGQVVMVF9ERUJVR30iCiBHUlVCX1NIRUxMX0xVS1NfVElNRU9VVD0ke0dSVUJfU0hFTExfTFVL
U19USU1FT1VUOi0ke0dSVUJfU0hFTExfREVGQVVMVF9USU1FT1VUOi02MDBzfX0KQEAgLTU4LDYg
KzU5LDcgQEAgcnVubmluZyBpbiBhIFFFTVUgaW5zdGFuY2UuCiAgIC0tZGV0YWNoZWQtaGVhZGVy
ICAgICAgIFVzZSBhIGRldGFjaGVkIGhlYWRlcgogICAtLWtleWZpbGVbPUZJTEVdICAgICAgICBV
c2UgYSByYW5kb21seSBnZW5lcmF0ZWQga2V5IGZpbGUgb2Ygc2l6ZSAkS0VZRklMRV9TSVpFX01B
WCBpZiBub3QKICAgICAgICAgICAgICAgICAgICAgICAgICAgZ2l2ZW4gYSBGSUxFIHRvIHVzZSBh
cyB0aGUga2V5IGZpbGUuCisgIC0teGZhaWwgICAgICAgICAgICAgICAgIEV4cGVjdGVkIGZhaWx1
cmUsIHNvIGNsZWFudXAgYXMgaWYgb24gc3VjY2VzcwogCiAkMCBjcmVhdGVzIGEgTFVLUyBkaXNr
IHdpdGggY3J5cHRzZXR1cCwgdGhlbiB2ZXJpZnkgdGhhdCBpdCBpcyBhY2Nlc3NpYmxlIGJ5CiBn
cnViIHJ1bm5pbmcgaW4gYSBRRU1VIGluc3RhbmNlLgpAQCAtMTE4LDYgKzEyMCw4IEBAIGZvciBv
cHRpb24gaW4gIiRAIjsgZG8KICAgICAtLWRpc2tzaXplPSopCiAgICAgICAgIHFzPWBlY2hvICIk
b3B0aW9uIiB8IHNlZCAtZSAncy8tLWRpc2tzaXplPS8vJ2AKICAgICAgICAgZGlza3NpemU9IiRx
cyIgOzsKKyAgICAtLXhmYWlsKQorICAgICAgICBleHBlY3RlZF9yZXM9MSA7OwogICAgIC0qKQog
CWVjaG8gIlVucmVjb2duaXplZCBvcHRpb24gXGAkb3B0aW9uJyIgMT4mMgogCXVzYWdlCkBAIC0x
NDcsNyArMTUxLDcgQEAgY2xlYW51cCgpIHsKICAgICBpZiBbIC1lICIkbHVrc2RldiIgXTsgdGhl
bgogICAgICAgICBjcnlwdHNldHVwIGNsb3NlICIkbHVrc2RldiIKICAgICBmaQotICAgIGlmIFsg
LXogIiRkZWJ1ZyIgXSAmJiBbICIke1JFVDotMX0iIC1lcSAwIF07IHRoZW4KKyAgICBpZiBbIC16
ICIkZGVidWciIF0gJiYgWyAiJFJFVCIgLWVxICIkZXhwZWN0ZWRfcmVzIiBdOyB0aGVuCiAgICAg
ICAgIHJtIC1yZiAiJGx1a3N0ZXN0ZGlyIiB8fCA6CiAgICAgZmkKIH0KLS0gCjIuMzQuMQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
