Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56E5CC83F0C
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:26:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYnjU-0003fG-M0; Mon, 07 Jul 2025 11:26:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFt-0000Xx-7u
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:43 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFr-0007eW-K7
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:41 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3a548a73ff2so3168164f8f.0
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:55:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900137; x=1752504937; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dvHufq+QICJijpRkhaEGqoSp3EtIEepx7xdPz3Neymc=;
 b=bzDwKT6+6M9D0+vJsd8T31qDVWMZId0HmqInNfmWKgVBPQaPTbrIB+UpWg6UMJesGq
 EQQd/XLNzSrrAcExB1weJ8UULmdYcd85qvy6JvMu42cqb/nJ99JoHIwFdXLQ+MqA141U
 iFW5KawFK/5stMy5QNCCD9haYmn/I1TVm+eOyyNvfkvIRS2K+RIGqLo2Weg/UK6+s2sG
 5pPnBLSXVzLkBU/0dNlwSGVrHLXsdxRbQ2f7Iq05NiAdvLIYqSMcQ42Qdgqrg7e2lU/T
 jZ/0KH1WBH3ou6X6UHQBtxm5hXKdQxxyUbv724wiRQqwlszPPN3haouJAz22Y9Kjqlnq
 lDCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900137; x=1752504937;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=dvHufq+QICJijpRkhaEGqoSp3EtIEepx7xdPz3Neymc=;
 b=W9eu0svkpQLB93SM3gb5dbg8FCy7Qd+XPOU9H3C7pl8bBVP9Yr1g3eh85RF+u/Qu+6
 Z+vPorsWe1r43I7NhNVDFYM1ejOLa6YWObqVIHPFI078WgnSVQFGUZNb7wex2ByNmibu
 wXtOIXsBFUaLW9Lxm9+RIsQONs6uDN0iLXZoSPCVkNn0R27xx36U8PUeic1Qednt7Y+w
 bya42Ix+IGrzPR3H8C22cEbdMjTg4BUqAjBMa51KcCq40qSiHBL+hDOTvuZddUnWz+u4
 QailoZggu4xsgkuANkn/a33N/NW9DRXT7fGpQv1bJt6qEQr9wKVaUuJMcmSz3wrsZgpt
 MghQ==
X-Gm-Message-State: AOJu0YwV1IcwxP5VrnMcWfVq8jvIzI1tw4ajLQjXM4aSmYTDTgpXGKcj
 umcYrT859uvEEWFDTANzNw2h+QNwEb8U1a8ujNhsjhDoS6TSpGd4s7tVV6LL0mWz
X-Gm-Gg: ASbGncuWCflhIS9YCa09Iyb7WPQs115/B9HMdzgdnSNvCWQpY85X2cZsN4lzxlg5tNt
 991N90g01dcOvqXdPTJYGO6q60sj+ZVQXMi6DsDkIrJ2bEBYxqJszsvTS722c7so84Tlq1YjyJv
 oiWWMMFwqMCvnjvBmOettM5Qr4wZPStBq4u/v8qQtESLy7gPDi9Urm35igXHaWyzQeZx8NSZn+u
 OD6NOtl/+3lXoGWvGnzslQXXmJMjKJznXF7XV9+YLGyP39M1UcXcB0skpx7BWq5vHk6OSOvf6GU
 D7+0//xtS8kjdTHJpegI8R3oH84k7DScGg2Ggk1Kd5VoyH5xeIv1rfiGIMzEwiTLYn+IiV05vuS
 IPkjqqX5gI6Z5zGpQpftlpKZh0w==
X-Google-Smtp-Source: AGHT+IHNbgV+E3CjpSEKtNHGns+L4h5MwfnmfQDvMxdYU5oBSri47u/Rs4v3WEsAi11efmqx54NTkg==
X-Received: by 2002:a5d:64c9:0:b0:3b1:9259:3ead with SMTP id
 ffacd0b85a97d-3b49aa73e31mr6087028f8f.28.1751900137345; 
 Mon, 07 Jul 2025 07:55:37 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-454a9beb2b2sm140143755e9.35.2025.07.07.07.55.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:55:36 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v14 11/15] import_gcry: Make compatible with python 3.4
Date: Mon,  7 Jul 2025 14:52:17 +0000
Message-ID: <20250707145318.97596-12-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250707145318.97596-1-phcoder@gmail.com>
References: <20250707145318.97596-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=phcoder@gmail.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogdXRpbC9pbXBvcnRfZ2NyeS5weSB8IDEwICsrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9pbXBvcnRf
Z2NyeS5weSBiL3V0aWwvaW1wb3J0X2djcnkucHkKaW5kZXggY2E5MThjNzc3Li45YjBlOGQ5MzYg
MTAwNjQ0Ci0tLSBhL3V0aWwvaW1wb3J0X2djcnkucHkKKysrIGIvdXRpbC9pbXBvcnRfZ2NyeS5w
eQpAQCAtMjQ5LDE1ICsyNDksMTUgQEAgZm9yIGNpcGhlcl9maWxlIGluIGNpcGhlcl9maWxlczoK
ICAgICAgICAgICAgICAgICBpZiBub3QgcmUuc2VhcmNoICgiICp9OyIsIGxpbmUpIGlzIE5vbmU6
CiAgICAgICAgICAgICAgICAgICAgIGVzY2FwZW5sID0gIiBcXCIgaWYgaXNtZGRlZmluZSBlbHNl
ICIiCiAgICAgICAgICAgICAgICAgICAgIGlmIG5vdCBpc2NvbW1hOgotICAgICAgICAgICAgICAg
ICAgICAgICAgZncud3JpdGUgKGYiICAgICx7ZXNjYXBlbmx9XG4iKQotICAgICAgICAgICAgICAg
ICAgICBmdy53cml0ZSAoZiIgICAgR1JVQl9VVElMX01PRE5BTUUoXCIlc1wiKXtlc2NhcGVubH1c
biIgJSBtb2RuYW1lKTsKKyAgICAgICAgICAgICAgICAgICAgICAgIGZ3LndyaXRlICgiICAgICwl
c1xuIiAlIGVzY2FwZW5sKQorICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoIiAgICBHUlVC
X1VUSUxfTU9ETkFNRShcIiVzXCIpJXNcbiIgJSAobW9kbmFtZSwgZXNjYXBlbmwpKQogICAgICAg
ICAgICAgICAgICAgICBpZiBpc21kOgogICAgICAgICAgICAgICAgICAgICAgICAgaWYgbm90ICht
ZG5hbWUgaW4gbWRibG9ja3NpemVzKToKICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwcmlu
dCAoIkVSUk9SOiBVbmtub3duIGRpZ2VzdCBibG9ja3NpemU6ICVzXG4iCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICUgbWRuYW1lKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGV4aXQgKDEpCi0gICAgICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoZiIgICAgLmJs
b2Nrc2l6ZSA9ICVze2VzY2FwZW5sfVxuIgotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICUgbWRibG9ja3NpemVzIFttZG5hbWVdKQorICAgICAgICAgICAgICAgICAgICAgICAgZncu
d3JpdGUgKCIgICAgLmJsb2Nrc2l6ZSA9ICVzJXNcbiIKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAlIChtZGJsb2Nrc2l6ZXMgW21kbmFtZV0sIGVzY2FwZW5sKSkKICAgICAgICAg
ICAgICAgICAgICAgaXNtZCA9IEZhbHNlCiAgICAgICAgICAgICAgICAgICAgIGlzbWRkZWZpbmUg
PSBGYWxzZQogICAgICAgICAgICAgICAgICAgICBtZGFyZyA9IDAKQEAgLTM2MSw3ICszNjEsNyBA
QCBmb3IgY2lwaGVyX2ZpbGUgaW4gY2lwaGVyX2ZpbGVzOgogICAgICAgICAgICAgaWYgaXNjIGFu
ZCBub3QgbSBpcyBOb25lOgogICAgICAgICAgICAgICAgIGJzID0gbS5ncm91cHMoKVswXQogICAg
ICAgICAgICAgICAgIGJpdHMgPSBtLmdyb3VwcygpWzJdCi0gICAgICAgICAgICAgICAgbWRuYW1l
ID0gZiJfZ2NyeV9kaWdlc3Rfc3BlY19ibGFrZTJ7YnN9X3tiaXRzfSIKKyAgICAgICAgICAgICAg
ICBtZG5hbWUgPSAiX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyJXNfJXMiICUgKGJzLCBiaXRzKQog
ICAgICAgICAgICAgICAgIG1kbmFtZXMuYXBwZW5kIChtZG5hbWUpCiAKICAgICAgICAgICAgIG0g
PSByZS5tYXRjaCAoIihjb25zdCApP2djcnlfbWRfc3BlY190IiwgbGluZSkKLS0gCjIuNDkuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
