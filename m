Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA30BCF9C6F
	for <grub-devel@archiver.kernel.org>; Mon, 23 Sep 2024 05:54:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssc1M-0000lq-1K; Mon, 23 Sep 2024 01:54:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1K-0000lM-HT
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:02 -0400
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ssc1I-0002yx-85
 for grub-devel@gnu.org; Mon, 23 Sep 2024 01:54:02 -0400
Received: by mail-qk1-x736.google.com with SMTP id
 af79cd13be357-7a9a3071c6bso500423685a.0
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 22:53:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1727070837;
 x=1727675637; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=LfHhR4SCGhc3xpRCcWOhs+D5TV+hXM+fteAGZq4hjsU=;
 b=KUREDnbTfpHDB9mTtQSIF15KVVk0vlHYP+i8usRfsZ5rBQPYtCE1r8YDbZAgz6TjDl
 9fwRo4nCu30v5zcq3H6++egXFdGGg4fYf8lHbavpo7EiN6cfAI4ICtxrzZe+sBAPknpd
 4ECO8k60B58Qyi4Nxp3gYTWIjv9+MvU6Cicut6yscBDq1IuNdQLiWDlTv6o1ZGPSiJvt
 Xh8UAAu6GqBA+hzn+mLqO5wtv/L0j0ojPCMfCbZobVTqMb9+EUSue3M05MFaXUngHavy
 1o74jzsQI+iL38kG5XOzWRiKwDo2SzUIc57wD/puDhDpB1tzVh9bSguMwMv17U6jFsQJ
 MMhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727070837; x=1727675637;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=LfHhR4SCGhc3xpRCcWOhs+D5TV+hXM+fteAGZq4hjsU=;
 b=KcpGfMtyNY6g4XAd0Tl3+k7wK4m9tmC2fVZmZJX60EM3O3LK86AYMBTpCFhlMUiCla
 j1Z7t0+EUrRybT5LER9qWwnHhjj2nVpLtK2Tu57O8wnYRB+jImVDiqBLQdXW5vQSKu6X
 sbkM2fhTl720g4YHz7M+Kmdchkj5O5Hmw/eBcatkz8OTmm6GZOdT4Qr3URVMhif3Ww5i
 M0NJwP4IcrVyB32shC9DB/+YLzqeAPsizGcWUdpjkkJvd1Qp7iRcI9JbSzPaQxWkuPCp
 cj6b6PHUYYsGx0Ao/bbyW3ta5zUg07QnKA4wL9pYBN/79VzOflBc5eZsxSM7UpylwBgm
 83Jg==
X-Gm-Message-State: AOJu0Yy5eTWCdZywWKXbgWdlBaknmLNmlRv2HYwednKeLbGJYEDpcV1e
 GdYROAvINa5llf6TLfh8Sjij0RfVMM4VBdUP6kk5OSvxqKqmkPeMvftfa7LK8Mq+L2YX7Nnmr7M
 =
X-Google-Smtp-Source: AGHT+IEhExUfZN61SYwD3jFtQPiNPQhDf5L6+VBKzb3R4EGe+RIZJR17mG2fJKeQzRm9+EUVvfoE6g==
X-Received: by 2002:a05:6214:4b01:b0:6c5:acca:7105 with SMTP id
 6a1803df08f44-6c7bc726f20mr188527316d6.26.1727070837400; 
 Sun, 22 Sep 2024 22:53:57 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c75e586c58sm43725906d6.140.2024.09.22.22.53.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Sep 2024 22:53:56 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: "Thomas Schmitt" <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
Date: Mon, 23 Sep 2024 00:53:18 -0500
Message-Id: <cover.1727070469.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::736;
 envelope-from=development@efficientek.com; helo=mail-qk1-x736.google.com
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

VGhvbWFzIFNjaG1pdHQgcHJvcG9zZWQgdmFyaWF0aW9ucyBvbiB0aGVzZSBmaXhlc1sxXS4gSSd2
ZSBicm9rZW4gaGlzCnBhdGNoIGludG8gc2V2ZXJhbCBwYXRjaGVzIHdpdGggaW1wcm92ZW1lbnRz
LgoKR2xlbm4KClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvOTk1NjMwODc1NjgwMDQ3
OTM0M0BzY2RiYWNrdXAud2ViZnJhbWUub3JnLwoKR2xlbm4gV2FzaGJ1cm4gKDQpOgogIHRlc3Rz
L3V0aWwvZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlcjogQWRkIG1pc3NpbmcgbGluZSB0byBjcmVhdGUg
UkVUCiAgICB2YXJpYWJsZSBpbiBjbGVhbnVwCiAgdGVzdHM6IENsZWF1cCB0aGUgY3J5cHRzZXR1
cCBzY3JpcHQgaW4gZ3J1Yl9jbWRfY3J5cHRvbW91bnQgdW5sZXNzCiAgICBkZWJ1ZyBpcyBlbmFi
bGVkCiAgdGVzdHM6IERlZmF1bHQgVE1QRElSIHRvIC90bXAgaW4gZ3J1Yl9jbWRfY3J5cHRvbW91
bnQgdGVzdHMKICB0ZXN0cy91dGlsL2dydWItc2hlbGw6IFJlbW92ZSB0aGUgd29yayBkaXJlY3Rv
cnkgb24gc3VjY2Vzc2Z1bCBydW4gYW5kCiAgICBkZWJ1ZyBpcyBub3Qgb24KCiB0ZXN0cy9ncnVi
X2NtZF9jcnlwdG9tb3VudC5pbiAgICAgICAgfCA4ICsrKysrKy0tCiB0ZXN0cy91dGlsL2dydWIt
c2hlbGwtbHVrcy10ZXN0ZXIuaW4gfCAxICsKIHRlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiAgICAg
ICAgICAgICB8IDEgKwogMyBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCgotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
