Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B23DC83F09
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 21:40:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZG16-0006CC-TL; Tue, 08 Jul 2025 17:38:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZEoG-00022t-H9
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:21:00 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZEoE-00075y-70
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:20:59 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-32cd0dfbdb8so38009621fa.0
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 13:20:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752006055; x=1752610855; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CZQJQg2LLSqPvXM5Nnt+x3EkOBTEX1PSI6FchJereC8=;
 b=aNLr0l4HZjquGY6sZr6bJPk66qZJHvscWbtrR1xIPzntLwgl/V+6LC81+vfzegQTes
 whtQgd2XBQKdsI+087SptEO8zRK6tSdoFtmTTHA3UGuPZ5aKPTfSQEvh9d0PuvoMdZr+
 7Iuo9UYlP+54mik6v2u2RRUIOJ+EXIEp5A6c4Ax9uTYde7w9PAbQEHTD0B1Zvatd9pQf
 X30tg8/xFqb1l83Blc9wfUumyqnT0ohZBn1FkHt7jcbjECz0VCngxY8k/ExYpJvBpaAw
 jHEF2Uj0Kn6olrqOEW/+Qvtw+5atsAO83JK5fidPqm4EqEnPbDDOzI6jH6HcSCAXq30N
 NAnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752006055; x=1752610855;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CZQJQg2LLSqPvXM5Nnt+x3EkOBTEX1PSI6FchJereC8=;
 b=bczvxygNKTmPm+6yIUwtanj0fVQpul9F5pjD7iP37HbU3aOATDl6IUdQroKc8uKjPn
 PvSeG2K4qeOjApxplthm9wRkDswvV4gd5tCuZwTlQSkunVuHQBCKgiEGSDLboAvxHEme
 9ZEXFY/R0GgY5W4rytGklot1AhkoK1bf5+UR4xgFk6hfy9jt9L1do0SoYWrbOGxFjLpZ
 dFvLhuBpY1ly08L+pPvjoDX62zyda257G0+s/UBD+56Qe8G40s9GAgr9mxcRnl9KQnoD
 vPlIc2vpat8vsr9fLDdrh4JDFfVGiDDobWyyzLEfzdG7pSND2Hv2hwYPijGIkwAqjaIu
 UAgA==
X-Gm-Message-State: AOJu0Yw0NLLC/4xl0IC7VDqk8jT6LHhd+pTYoRF8UqQbihE/dIsMAi4Q
 a2SmvEv2oG0GRHzFDsRq2D0RbHxXC4QWpmqlHmxqXYhUs4SI9eQRTsAYJAH7SjDoUGCmZe7HX3V
 Yx4yU
X-Gm-Gg: ASbGncunAh9gH6//xYPh0bV6N36232F0NVEalK6WQf12r5GqTAfpFO8VgT9IJM+NAFO
 DMoEl06RCrkx4iXqgSU8aSjeUEyIucfN1EFssZrgdpaQ+W7i97LxDomSR+hZt34mxc59RuHf0LL
 2bb8yhypjJHyQJ+14GwdF6mjLFLq/+xwE3GNfiPFhDjNTiMehcu1RNf9hyeBKyArEfISR0sLtG8
 uG/thi+pSxfxmnmQqkSSC/zocfCthCoFZCHCGuW0H2U5sZPnET/NGj1s3XCeOLWMFQqhrzJis7G
 F11qjNfHYBALfWNb4S6iGlT/YNHYuglAVka/C8gf2DY1X7EgHSCP0V172GLBoIfpk0noqGU5oBw
 FJkzzh5LAswwpH5xo
X-Google-Smtp-Source: AGHT+IHQNbf1VWYZPNPdykYA08F4TeYIbLDVubLuyErp/jgZCnxZqq+EbakTthwLlLBjNMQjfmMG7w==
X-Received: by 2002:a05:6000:2006:b0:3a5:2cb5:63fd with SMTP id
 ffacd0b85a97d-3b49700c452mr13043856f8f.10.1751963517317; 
 Tue, 08 Jul 2025 01:31:57 -0700 (PDT)
Received: from localhost (111-240-155-114.dynamic-ip.hinet.net.
 [111.240.155.114]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-23c84351a69sm104975335ad.63.2025.07.08.01.31.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 01:31:56 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 5/7] tss2: Implement grub_tcg2_cap_pcr() for EMU
Date: Tue,  8 Jul 2025 16:31:33 +0800
Message-ID: <20250708083135.14809-6-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250708083135.14809-1-glin@suse.com>
References: <20250708083135.14809-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=glin@suse.com; helo=mail-lj1-x231.google.com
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
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2luY2UgdGhlcmUgaXMgbm8gc3lzdGVtIGZpbXdhcmUgZm9yIGdydWItZW11LCB0aGUgVFBNMl9Q
Q1JfRXZlbnQKY29tbWFuZCBiZWNvbWVzIHRoZSBvbmx5IGNob2ljZSB0byBpbXBsZW1lbnQgZ3J1
Yl90Y2cyX2NhcF9wY3IoKS4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29t
PgotLS0KIGdydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jIHwgMTkgKysrKysrKysrKysrKysr
KysrKwogMSBmaWxlIGNoYW5nZWQsIDE5IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbGliL3RzczIvdGNnMl9lbXUuYyBiL2dydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5j
CmluZGV4IGNhYjkzMGQyYi4uZjQ2MTUxNWRlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL3Rz
czIvdGNnMl9lbXUuYworKysgYi9ncnViLWNvcmUvbGliL3RzczIvdGNnMl9lbXUuYwpAQCAtMjIs
NiArMjIsNyBAQAogCiAjaW5jbHVkZSA8dHNzMl9idWZmZXIuaD4KICNpbmNsdWRlIDx0c3MyX3N0
cnVjdHMuaD4KKyNpbmNsdWRlIDx0cG0yX2NtZC5oPgogI2luY2x1ZGUgPHRjZzIuaD4KIAogZ3J1
Yl9lcnJfdApAQCAtNDcsMyArNDgsMjEgQEAgZ3J1Yl90Y2cyX3N1Ym1pdF9jb21tYW5kIChncnVi
X3NpemVfdCBpbnB1dF9zaXplLCBncnViX3VpbnQ4X3QgKmlucHV0LAogCiAgIHJldHVybiBHUlVC
X0VSUl9OT05FOwogfQorCitncnViX2Vycl90CitncnViX3RjZzJfY2FwX3BjciAoZ3J1Yl91aW50
OF90IHBjcikKK3sKKyAgVFBNU19BVVRIX0NPTU1BTkRfdCBhdXRoQ21kID0gezB9OworICBUUE0y
Ql9FVkVOVF90IGRhdGEgPSB7MH07CisgIFRQTV9SQ190IHJjOworCisgIC8qIEEgU0VQQVJBVE9S
IGV2ZW50IGlzIGFuIGV2ZW50IHdpdGggNCAwLWJ5dGVzLiAqLworICBkYXRhLnNpemUgPSA0Owor
ICBhdXRoQ21kLnNlc3Npb25IYW5kbGUgPSBUUE1fUlNfUFc7CisKKyAgcmMgPSBncnViX3RwbTJf
cGNyX2V2ZW50IChwY3IsICZhdXRoQ21kLCAmZGF0YSwgTlVMTCwgTlVMTCk7CisgIGlmIChyYyAh
PSBUUE1fUkNfU1VDQ0VTUykKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RF
VklDRSwgTl8oImNhbm5vdCBjYXAgUENSICV1IiksIHBjcik7CisKKyAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7Cit9Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
