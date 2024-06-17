Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57ECFC2BA15
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 11:44:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJAmo-0000XV-HU; Mon, 17 Jun 2024 07:44:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJAmd-0000WW-4D
 for grub-devel@gnu.org; Mon, 17 Jun 2024 07:44:27 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJAma-0006M3-9r
 for grub-devel@gnu.org; Mon, 17 Jun 2024 07:44:21 -0400
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-57a4d7ba501so5345511a12.2
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 04:44:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718624658; x=1719229458; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SOLcjpwebC+lWE1ED1Ie0axQZj40zylpl7GLQb+fPkQ=;
 b=esW1WlYRHJtNe+Nld4ocBeJjy1Ejn4Rr4trZIYJFAmPF0M6yDmkORmNrilYs1iVfUw
 /CC5cs72ARUp8Vq/huS+02SYg52GAhsIe5GZ6tUiIgdsLtKara1xZAsXC7wjXTXHjJj1
 LPJtJioker8zdCWtNGNiCnR5dJtWEeUTW2GFVug3yJGxqSBtAIkoBd9BnU+c7iJ2LwNG
 GGAoJfJ+KZCZvlgMFOiITr55ZZG3I2hnAUreqfVogukyZCDS14eDZc8Cp1wlM0nMfLtY
 wCd4Xr43nM3Zz4IwzZFEI6qwd6EMBYfInheCymPkPRK6IQW99FaXSrFhkgUqOzEWd77v
 1imw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718624658; x=1719229458;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=SOLcjpwebC+lWE1ED1Ie0axQZj40zylpl7GLQb+fPkQ=;
 b=qRRprepRzgVfOnyp/7IgPRdVk8OvlimXg7CHHafdvkn6myi1Ko+NQYtdQkLYywvVw0
 FKTYuzzJ+L0CGdg9U4BQEUenUPnsSdxnF96Yn5hE/FzjiGDsB630Q4X9GdkICaauJO4O
 liVFMFaBIz+tlifJJfYNIw4A5d9RtUy6ENMJs8AHQ5SqQOs/Jv3NRhimHX3Rgpvwur7m
 VfGu4UP9kaaSn5vqsv8SUXGKm8/fsUbSN3T3CDnEJ2xPR1k7zkxMdOCAYLEkFAntOTi5
 YN/9RNATgGHTg+vz+GaXYQWhV109SBefB4UUPkm2Jyj9RxCTwwRmS5eTbeeWoLJmoBHS
 oAJg==
X-Gm-Message-State: AOJu0YyAR8NUT6eBj0ZAuNwFvKxQfh10lf/i7Cd+Uki3lVXi4hwDGSHD
 Zr3HsfQFSY18a0u/1geP+m5xhYehC+hr6Hd2s0IprvxgfGq0QtetEr8g8oK7oFbpIg==
X-Google-Smtp-Source: AGHT+IH6ZwCraEzkiDRzMQxJdnTfkJ/cwFV6Y0pCLV1xC6KIn2X61fKnZX9O0eiLEktuOlIk/FbtJw==
X-Received: by 2002:a50:d5c2:0:b0:57c:5ec6:1466 with SMTP id
 4fb4d7f45d1cf-57cbd67dbdfmr6763794a12.25.1718624657119; 
 Mon, 17 Jun 2024 04:44:17 -0700 (PDT)
Received: from localhost ([37.252.83.172]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-57cb741e777sm6231257a12.61.2024.06.17.04.44.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 04:44:16 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/2] zfs: Add test for zfs zstd
Date: Mon, 17 Jun 2024 14:44:09 +0300
Message-Id: <20240617114409.1686-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240617114409.1686-1-phcoder@gmail.com>
References: <20240617114409.1686-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
c3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggZGY1ZGM3NTQyLi41NjkwNjY1ZDAgMTAw
NjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9n
cnViLWZzLXRlc3Rlci5pbgpAQCAtNzc5LDcgKzc3OSw3IEBAIGZvciBMT0dTRUNTSVpFIGluICQo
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
