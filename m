Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7F2A8C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:43:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7h05-0006Co-IN; Thu, 16 May 2024 15:42:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7h03-000641-LI
 for grub-devel@gnu.org; Thu, 16 May 2024 15:42:47 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gzq-0000dw-EV
 for grub-devel@gnu.org; Thu, 16 May 2024 15:42:47 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-42016c8db2aso34647495e9.0
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:42:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715888552; x=1716493352; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rxJFFZelL/XtQ8vY+osvqDPnNHpLmXbjqYmBGidY188=;
 b=iXtwOuuZjzeQCtgAz2gwx30g4SmVsMKkt4WGkhLF6yd35JZOUFdiXJ85EvZoPnGUhO
 WDaMdbnZ1GvV4k1Y8jgriNTlaV9L29Diz5rkD9bNduXpg+NS9GF0MwMej44JSGeeHbKO
 UyOrVGCD8uxmP0ru/eSOQDn2Q8EzmHApc3LbUU3/PoqufNRZv/ZHSA6dG73Y658kD5KC
 VcD1BozQuT83rBI+84qGxLKNeZOxCu0cNZdjbggMrraHVf4UpFQFS7F6CiTb/nk+cL6y
 tF/fPSSu0MmaGBZGAF2esRIK68P43x0rK6hO90JGM2DGxb9bcFOFoHkV8LCuLBgUNo7g
 kMlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715888552; x=1716493352;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rxJFFZelL/XtQ8vY+osvqDPnNHpLmXbjqYmBGidY188=;
 b=ubYWQ31Dzm6HekbyU43GkudvHj5Rer1F+QlHnJpGTG38+X5cfFGcyiE8erJLxTk60r
 tHMCZKzOwAEXowT9Umeef7Jsombf46uS5HElOiN5nORBH8cvA+lhUW7h6pPDpJAt+ApY
 RQBk3qdDlQ7Mw8wQapibrYgY+SVdmqrU9Qh6xsXvJZF5oMrh7kFUlCQ4I4sRMo2T6hSQ
 EW0MDrXWbcrUYpGjvuNPUlKqmQ/UcQHY0U8WVklLeZBaUs7cO3/tgIIpvJln95xb232l
 /b1yKUodlZqmM/YesSaTM/eZTionuERcxxiCX1oUHBF9UPQaAor9aQ7uJIlMfbnHQgqC
 QlbA==
X-Gm-Message-State: AOJu0YzcXQYfKjg3KXlC9qkX3cN+o+SIyfL1TuvgvpUBA80Q/jwcIvLB
 PE0CGPbQLcw1hIn/2zjvwgyQNXVfGuaxJmk+XUj1IXsdAAUtZcQ212fKjebH
X-Google-Smtp-Source: AGHT+IGM0954ejrVJ12iAhzyT9kMFc5xEeY2KY/Mp14WO0BiaKOUKAQWIQiI+p0hAYW51yOJRoVi4A==
X-Received: by 2002:adf:e785:0:b0:34e:b69:1ae4 with SMTP id
 ffacd0b85a97d-3504a61c602mr12739834f8f.12.1715888552456; 
 Thu, 16 May 2024 12:42:32 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-5733c322c3csm10971213a12.83.2024.05.16.12.42.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 12:42:32 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/2] Add test for zfs zstd
Date: Thu, 16 May 2024 22:42:26 +0300
Message-Id: <20240516194226.5091-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240516194226.5091-1-phcoder@gmail.com>
References: <20240516194226.5091-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8IDIgKy0KIHRlc3RzL3pmc190ZXN0Lmlu
ICAgICAgICAgICAgfCAxICsKIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rl
c3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggZWE4YjJkMWY2Li5mMDQ1MWVjZDkgMTAw
NjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9n
cnViLWZzLXRlc3Rlci5pbgpAQCAtNzc1LDcgKzc3NSw3IEBAIGZvciBMT0dTRUNTSVpFIGluICQo
cmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgc2xl
ZXAgMQogCQkgICAgInpmcyIgY3JlYXRlIC1vIGNhc2VzZW5zaXRpdml0eT1pbnNlbnNpdGl2ZSAi
JEZTTEFCRUwiLyJncnViIGZzIgogCQkgICAgc2xlZXAgMTs7Ci0JCXgiemZzX2x6amIiIHwgeHpm
c19nemlwIHwgeHpmc196bGUpCisJCXgiemZzX2x6amIiIHwgeHpmc19nemlwIHwgeHpmc196bGUg
fCB4emZzX3pzdGQpCiAJCSAgICAienBvb2wiIGNyZWF0ZSAtTyBjb21wcmVzc2lvbj0ke2ZzL3pm
c18vfSAtUiAiJE1OVFBPSU5UUlciICIkRlNMQUJFTCIgIiR7TU9VTlRERVZJQ0V9IgogCQkgICAg
c2xlZXAgMQogCQkgICAgInpmcyIgY3JlYXRlIC1vIGNvbXByZXNzaW9uPSR7ZnMvemZzXy99ICIk
RlNMQUJFTCIvImdydWIgZnMiCmRpZmYgLS1naXQgYS90ZXN0cy96ZnNfdGVzdC5pbiBiL3Rlc3Rz
L3pmc190ZXN0LmluCmluZGV4IDU4Y2MyNWIyMi4uMGQwYTU3ZjdkIDEwMDY0NAotLS0gYS90ZXN0
cy96ZnNfdGVzdC5pbgorKysgYi90ZXN0cy96ZnNfdGVzdC5pbgpAQCAtMTksNiArMTksNyBAQCBm
aQogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19sempiCiAiQGJ1aWxkZGlyQC9ncnVi
LWZzLXRlc3RlciIgemZzX2d6aXAKICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfemxl
CisiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQKICJAYnVpbGRkaXJAL2dydWIt
ZnMtdGVzdGVyIiB6ZnNfcmFpZHozCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3Jh
aWR6MgogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkegotLSAKMi4zOS4yCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
