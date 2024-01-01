Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A33BC3DA6E
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jan 2024 03:21:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rK8rf-0008Ub-U9; Sun, 31 Dec 2023 22:21:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rK8rd-0008UC-Mu
 for grub-devel@gnu.org; Sun, 31 Dec 2023 22:21:17 -0500
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rK8rc-0002tA-6O
 for grub-devel@gnu.org; Sun, 31 Dec 2023 22:21:17 -0500
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-50e67f70f34so7236845e87.0
 for <grub-devel@gnu.org>; Sun, 31 Dec 2023 19:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1704079274;
 x=1704684074; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=nEovCA4UL7VJgvS/3EOxYukg6zaR2V7Aj2tgxXFfVRQ=;
 b=chLmmj4tUFRLPmjqju7GT4pNeABPMoOoWPnFmifcXpOuuKhNxosLJCttJEFNAlZWNj
 EwrS/bmTG3KGIYbuqLmryhR+W5D7nHKB8txNkTDVNmQqYFqo7FzpYlPq3ArjRY6mi+Di
 pXi/M3CNOPK9//U8q6cLFpowOQqxARcFUl8XrGIEeqibeFRTQo0fRrVoC4xUfeixMeMS
 V16Iyi0xX+/aECm1X5XZ4ehUtoUPT4RjCAf8IQZtOb96n/ncpkkPYC/P11fBAZ8aAf+g
 rinvTUGJ805kHEbFI1V8u7d15IoV5icfnjUIcXYl75Jj1W1rlgsLvG1bkkc5kFMrB7ld
 2WUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1704079274; x=1704684074;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=nEovCA4UL7VJgvS/3EOxYukg6zaR2V7Aj2tgxXFfVRQ=;
 b=cO5A/oFVRlL0z9sHjSGTNz5waXgJIHZqvTyYCze8OwzNEOyJHHESJYDB/uNxyb5kQK
 ZBk/xPGm/avINseeyzqS2kW2USnxGXCQwNeopqVkGRz/aCyqj8tYiIqX5ZD8if4eE8i0
 F89dtzIpx8yuUCrPa2EipwDVaGMI5iSFDPliWVG5aHMQ3VSXOV0opu6xGJss3ecv1mxi
 TeNAtCek7uILUg80Zct+JZCPiEoja0nl/7iGXfQ/KSi/D9Q9ILGHh/YwqUt9B0QZCQQK
 D5Djj21ce8riP33y8ARoN1awG2LI8GX9Zhwx4tpSDvCUg5rAVcGPEnsL+atubrT/kdGq
 Dwiw==
X-Gm-Message-State: AOJu0Yy+0uoQJzbhka+WvRhtcb7CD+N4jvAaHn2HbvQPB74ubGnR8Sdd
 a/b59eYLUnxKcioBSOzMkVQ1RrZUY+UJ
X-Google-Smtp-Source: AGHT+IHwzxgedkMP6kr8eD4Wc97XwMev9YYnIp6OVZFfP7tUciYx4xQTiMzVf1+IGp540VL1n0XNBA==
X-Received: by 2002:ac2:51a7:0:b0:50e:3b91:999e with SMTP id
 f7-20020ac251a7000000b0050e3b91999emr6285759lfk.104.1704079273943; 
 Sun, 31 Dec 2023 19:21:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 ck15-20020a0564021c0f00b00555f908b2e4sm2779375edb.40.2023.12.31.19.21.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 31 Dec 2023 19:21:13 -0800 (PST)
Date: Sun, 31 Dec 2023 21:21:04 -0600
From: Glenn Washburn <development@efficientek.com>
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH] tests: switch password quality check off for luks2 test
Message-ID: <20231231212104.38278605@crass-HP-ZBook-15-G2>
In-Reply-To: <20231229090820.31981-1-glin@suse.com>
References: <20231229090820.31981-1-glin@suse.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=development@efficientek.com; helo=mail-lf1-x136.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCAyOSBEZWMgMjAyMyAxNzowODoyMCArMDgwMApHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4gd3JvdGU6Cgo+IFdoZW4gYWRkaW5nL2NoYW5naW5nIHRoZSBwYXNzd29yZCBmb3IgdGhlIGx1
a3MyIHBhcnRpdGlvbiwgY3J5cHRzZXR1cAo+IG1heSByZWplY3QgdGhlIGNvbW1hbmQgZHVlIHRv
IHRoZSB3ZWFrIHBhc3N3b3JkLiBTaW5jZSB0aGlzIGlzIG9ubHkgZm9yCj4gdGVzdGluZywgYWRk
ICctLWZvcmNlLXBhc3N3b3JkJyB0byBzd2l0Y2ggcGFzc3dvcmQgcXVhbGl0eSBjaGVjayBvZmYg
dG8KPiBhdm9pZCB0aGUgdW5leHBlY3RlZCBmYWlsdXJlLgoKVGhpcyB3YXMgY2F1Z2h0IGluIHRo
ZSBmcyB0ZXN0cyBidXQgbm90IGFkZGVkIGhlcmUuIFRoYW5rcy4KClJldmlld2VkLWJ5OiBHbGVu
biBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgoKR2xlbm4KCj4gU2lnbmVk
LW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gIHRlc3RzL2dydWJfY21k
X2NyeXB0b21vdW50LmluIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyks
IDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91
bnQuaW4gYi90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgo+IGluZGV4IDQ1NzhhYjcwOS4u
ZjRkOGYzNTQ3IDEwMDY0NAo+IC0tLSBhL3Rlc3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCj4g
KysrIGIvdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4KPiBAQCAtMTczLDcgKzE3Myw3IEBA
IGV2YWwgdGVzdGNhc2VfZmFpbCAiJ0xVS1MyIHRlc3Qgd2l0aCBhcmdvbjIgcGJrZGY6JyIgXAo+
ICAjIEFkZCBnb29kIHBhc3N3b3JkIHRvIHNlY29uZCBzbG90IGFuZCBjaGFuZ2UgZmlyc3Qgc2xv
dCB0byB1bmNoZWNrZWQgcGFzc3dvcmQKPiAgY3NzY3JpcHQ9YG1rdGVtcCAiJHtUTVBESVI6LS90
bXB9L3RtcC5YWFhYWFhYWFhYImAgfHwgZXhpdCA5OQo+ICBjYXQgPiRjc3NjcmlwdCA8PCdFT0Yn
Cj4gLSAgICBDU09QVFM9Ii0tcGJrZGYtZm9yY2UtaXRlcmF0aW9ucyAxMDAwIC0tcGJrZGY9cGJr
ZGYyIgo+ICsgICAgQ1NPUFRTPSItLXBia2RmLWZvcmNlLWl0ZXJhdGlvbnMgMTAwMCAtLXBia2Rm
PXBia2RmMiAtLWZvcmNlLXBhc3N3b3JkIgo+ICAgICAgY3J5cHRzZXR1cCAkQ1NPUFRTIC0ta2V5
LWZpbGUgJGx1a3NrZXlmaWxlIGx1a3NBZGRLZXkgJGx1a3NkaXNrZmlsZSAkbHVrc2tleWZpbGUK
PiAgICAgIGVjaG8gIm5ld3Bhc3MiIHwgY3J5cHRzZXR1cCAkQ1NPUFRTIC0ta2V5LWZpbGUgJGx1
a3NrZXlmaWxlIC0ta2V5LXNsb3QgMCBsdWtzQ2hhbmdlS2V5ICRsdWtzZGlza2ZpbGUKPiAgRU9G
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
