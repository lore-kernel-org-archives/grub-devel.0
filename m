Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86AC8C83F17
	for <grub-devel@archiver.kernel.org>; Thu, 31 Jul 2025 04:16:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhKh7-00048M-6z; Thu, 31 Jul 2025 00:15:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uhItI-00074r-WA
 for grub-devel@gnu.org; Wed, 30 Jul 2025 22:19:33 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uhItH-0007Ez-12
 for grub-devel@gnu.org; Wed, 30 Jul 2025 22:19:32 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4560d176f97so4362855e9.0
 for <grub-devel@gnu.org>; Wed, 30 Jul 2025 19:19:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1753928368; x=1754533168; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=tQ5WU/gkSZ1rOshU9PIZ3Be01nAKc/+E4R+gJ5u20cU=;
 b=RFzXfyvOXHDaJMHxp6E2KtJcOselKl8Ly+FAT2V0cCCb9QFZdeMxePLVlwpiRbpbQK
 xbxTc0c5jL0k6unoelMpILu1nQQTl+RhXavkGKj3oLkRvv9JAAewh4LMGnBbAdsDRIqB
 1KmlhrFDBdS7y6y47BreQi20+G/QyAte/m/qpJ/2wP1wH2z21Aztsb8IoZMyf1IqHsyl
 fIB9uAaXll5kBaHZ6yvtypgHstG3FzrJ0ckSBtNdKIGZAqcazZKfXGnnxl2d/oB/4gPi
 ELWC9+6KNLtXCuhAYLYBGUCJgNrwo+Dor15245fg5485CHrvmcoh2antSOewWjeHouTW
 djPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753928368; x=1754533168;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=tQ5WU/gkSZ1rOshU9PIZ3Be01nAKc/+E4R+gJ5u20cU=;
 b=oyNUsvPeEajDnfOaZXQAK8sROycgpyMx7xnw9H+IMgpH+Z4R7uNFNjgEqXNphbPX2K
 hM/afjxwMicr9Di6+FVsGu0fnkg6vOWehZMzNuzn232duooviYFcD0MGLaf16wZfFFfJ
 ytfWDH3LCEc8Y/mbz2iewz3rSuB8G8A+3B9sgvP1b1mCvallGWJ1Ed5XC4nS1vfpuAXY
 nFCICSFTcrRY7cDspFuS5QIyggDgnExt6fPjPoPeseL+1Yfy5psrshygPh1D9LgJY56N
 J+qaBbGN/HSQ6XONJDFC0RfhGeuTdPRji0tJp+f1GJwJhrzsEMDdu0B6JqZo2ndy60F3
 R/Qw==
X-Gm-Message-State: AOJu0YyFDQXes5irRm7s+KenHa1UIdQbJnXBXO3QFEcGJWKUwRISXsE6
 iw+hpl1OaWmSfmnPh7bztwMCG5Eq6dNjK+r66qwyUaFENCRCE896ZltnN5KMZlJ9vQNbZs2CZcp
 kS4mp
X-Gm-Gg: ASbGncvwK2f2TeHAGDWotAvkskdlbTfYUWb22yCeIX7Nikvq11eZ9kI/L83PYmS5vdn
 KrldCci8yp0unKlwgA2BgLZ6t2/JO6sEF41y0uN4cY9tKGPBPd+rBtrx+uzzW3cYOfl1OB+JWBu
 6jCLAeU0tl/Q+bDc80EzhI0sYz2pnpOGgKjTuBApVdhEvvTPzk34NCj17KdyfBh/WhLan3vVt5D
 OKyJpFQYtowOSkIqAjRG6i9PEcvHTHqCyLwaXkl5cy4nqVfauCBQHCEOmek5H6b+bnQmQiOSgpq
 6Kj8xCjyx1hoZ7RBApgwiM9U1ZF+eHZ/Fxw1UAVwT0VCjoXg3t3xSO8me2+ukg/tlyNAtQOAtvY
 pVugSY+h5V1X3dqf37e1WVx5R+SvJkBinN0s4AUEmlJs0gqHW3Q==
X-Google-Smtp-Source: AGHT+IHLFwhsMzyU6LKF39rttb/idLTuAHX49B9WThceeBsUlqRxyQmDwzJljWbb+LUubBLc4XylkQ==
X-Received: by 2002:a05:6000:1a86:b0:3a4:fb7e:5fa6 with SMTP id
 ffacd0b85a97d-3b794fc18d5mr4797843f8f.1.1753928368208; 
 Wed, 30 Jul 2025 19:19:28 -0700 (PDT)
Received: from localhost (111-240-141-18.dynamic-ip.hinet.net.
 [111.240.141.18]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-76bcce8f417sm221917b3a.44.2025.07.30.19.19.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Jul 2025 19:19:27 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/7] Support Argon2 KDF
Date: Thu, 31 Jul 2025 10:19:16 +0800
Message-ID: <20250731021923.23144-1-glin@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=glin@suse.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 31 Jul 2025 00:14:54 -0400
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
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgaW1wb3J0cyB0aGUgQXJnb24yIGNvZGUgYW5kIHRlc3RzIGZyb20g
bGliZ2NyeXB0IGFuZAphZGRzIEFyZ29uMiBzdXBwb3J0IHRvIExVS1MyLgoKUGF0Y2ggMSBhbmQg
MiBpbnRyb2R1Y2VzIGdydWJfY3J5cHRvX2FyZ29uMigpLgpQYXRjaCAzIGFuZCA0IGludGVncmF0
ZXMgdGhlIEFyZ29uMiB0ZXN0cyBmcm9tIGxpYmdjcnlwdCBpbnRvCmZ1bmN0aW9uYWxfdGVzdC4K
UGF0Y2ggNSBsZXZlcmFnZXMgZ3J1Yl9jcnlwdG9fYXJnb24yKCkgdG8gYWRkIEFyZ29uMiBzdXBw
b3J0IHRvIExVS1MyLgpQYXRjaCA2IGNoYW5nZXMgdGhlIGRlZmF1bHQgS0RGIG9mIHRoZSBMVUtT
MiB0ZXN0IHRvIEFyZ29uMmlkLgpQYXRjaCA3IGRvY3VtZW50cyBhcmdvbjIgYW5kIGFyZ29uMl90
ZXN0IG1vZHVsZXMuCgpHYXJ5IExpbiAoNyk6CiAgYXJnb24yOiBFeHRyYWN0IEFyZ29uMiBjb2Rl
IGZyb20gbGliZ2NyeXB0CiAgYXJnb24yOiBJbnRyb2R1Y2UgZ3J1Yl9jcnlwdG9fYXJnb24yKCkK
ICBJbXBvcnQgQXJnb24yIHRlc3RzIGZyb20gbGliZ2NyeXB0CiAgSW50ZWdyYXRlIEFyZ29uMiB0
ZXN0cyBpbnRvIGZ1bmN0aW9uYWxfdGVzdAogIGRpc2svbHVrczI6IEFkZCBBcmdvbjIgc3VwcG9y
dAogIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXI6IFVzZSBBcmdvbjJpZCBmb3IgTFVLUzIgdGVz
dAogIGRvY3M6IERvY3VtZW50IGFyZ29uMiBhbmQgYXJnb24yX3Rlc3QKCiBNYWtlZmlsZS51dGls
LmRlZiAgICAgICAgICAgICAgICAgICAgIHwgIDM3ICstCiBkb2NzL2dydWIudGV4aSAgICAgICAg
ICAgICAgICAgICAgICAgIHwgIDExICsKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAg
ICAgICAgfCAgMTMgKwogZ3J1Yi1jb3JlL2Rpc2svbHVrczIuYyAgICAgICAgICAgICAgICB8ICAz
OCArLQogZ3J1Yi1jb3JlL2xpYi9hcmdvbjIuYyAgICAgICAgICAgICAgICB8IDY1OSArKysrKysr
KysrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL3Rlc3RzL2FyZ29uMl90ZXN0LmMgICAgICAg
ICB8IDEzOSArKysrKysKIGdydWItY29yZS90ZXN0cy9saWIvZnVuY3Rpb25hbF90ZXN0LmMgfCAg
IDEgKwogaW5jbHVkZS9ncnViL2NyeXB0by5oICAgICAgICAgICAgICAgICB8ICAxOCArCiB0ZXN0
cy91dGlsL2dydWItZnMtdGVzdGVyLmluICAgICAgICAgIHwgIDEwICstCiA5IGZpbGVzIGNoYW5n
ZWQsIDkxMiBpbnNlcnRpb25zKCspLCAxNCBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0
NCBncnViLWNvcmUvbGliL2FyZ29uMi5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL3Rl
c3RzL2FyZ29uMl90ZXN0LmMKCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
