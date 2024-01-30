Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E84CC46CD2
	for <grub-devel@archiver.kernel.org>; Tue, 30 Jan 2024 13:00:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rUniT-0001ts-67; Tue, 30 Jan 2024 07:59:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1rUniR-0001tL-Hy
 for grub-devel@gnu.org; Tue, 30 Jan 2024 07:59:51 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1rUniP-0006lm-NE
 for grub-devel@gnu.org; Tue, 30 Jan 2024 07:59:51 -0500
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id A614D3FD96
 for <grub-devel@gnu.org>; Tue, 30 Jan 2024 12:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1706619586;
 bh=MJmIE93RVYE1fU2ka04FAigtiGiQ6/qyOnpk4h96iSg=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=tuDxB7aAeWm5kakV7ZJxKwyPEKW+DeUZCDitv4iA5OLxRuJQ3R57Gu8jSliHtR7I4
 KA7BvAowTLZtwdNHt72c1y/VK/FawMJOO4MBGlNXCkIVT/OUe8x3MYMdcBxjA8Fcn/
 5vlhZXTqkSUORuS9C7FxV+efzcmflcxEk4ZbSa1MOw1uWIEsv1Zw6n+80k16do9iwL
 kCQZdYAerVwF5r04nW7aIE7M+BVYzERaX6i0RQxaCf/15tvxqJh6lbVBqB4+Nw7KSv
 CfiF04srBZ9CNkh06OYqoMgh70vt8jdbmr+97DrT3G606lFKeh7+ATp7yGP8z5wIGP
 zYFLA8xHwwVuQ==
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-40e478693bcso23892865e9.1
 for <grub-devel@gnu.org>; Tue, 30 Jan 2024 04:59:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706619585; x=1707224385;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=MJmIE93RVYE1fU2ka04FAigtiGiQ6/qyOnpk4h96iSg=;
 b=iek/uWxsWeLv//Esy52sZKtjNh45GF+ifXAlElYqItiRZi1bsno2coos1w8tylVt2I
 g9bKNeHXlufeHzwNIhwJxzLu7qKxqmpOKvHaAAVwJnxDCH7915P6PXHjLr1lAuT4wCgo
 7J16X/5g+JCg7x8fJ800rvZRYr9b9vxIfJSZVIp9GVnbIzas1hwD1awesrVmwIupC06S
 QLqb7dMvYOWX8aoJjIDmGBB74bjBWM4QqlGdhd8B2r79FPL7ZY5ttN/Y6ieby65nltq7
 K5mGMJcZiARmmPUY4AmTGpytLzPxVtZjDqxMDk+BNM/dzrVZCZC5jJlzTWLMlb1K2Gqc
 LlyQ==
X-Gm-Message-State: AOJu0YzxZz9+p+f2sdhESCRKN7MvUhMuxGM8UQp2iOEcSxnjQ41Osm62
 slggaRnwb6AxFOZW5NQ6G2VhBsAnOzAg4qMp+uRv5fcY+IQ0Dztl4OFe3I2ZUJc+GQJypcgNclP
 5Ebkl08zQ2Q54r6Tkj/qlB+xLGlhi6Ie9gGuUMgxjOJPZ/NIzMqssA6V9YGkYf1XU2Fz85KuS
X-Received: by 2002:a05:600c:5491:b0:40e:6ca9:98a0 with SMTP id
 iv17-20020a05600c549100b0040e6ca998a0mr1590496wmb.15.1706619585666; 
 Tue, 30 Jan 2024 04:59:45 -0800 (PST)
X-Google-Smtp-Source: AGHT+IEMeOmcyStB6VoE5QCbJ6l3kRDmfQMrJO3FNjRDZ5pte4riNHEUTfiRmx9VvXL0b1zIcoPeEw==
X-Received: by 2002:a05:600c:5491:b0:40e:6ca9:98a0 with SMTP id
 iv17-20020a05600c549100b0040e6ca998a0mr1590478wmb.15.1706619585289; 
 Tue, 30 Jan 2024 04:59:45 -0800 (PST)
Received: from jak-t14-g3.. ([2a02:908:2812:7d20::ca91])
 by smtp.gmail.com with ESMTPSA id
 q13-20020a05600c46cd00b0040e89ade84bsm17128091wmo.4.2024.01.30.04.59.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 30 Jan 2024 04:59:44 -0800 (PST)
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Julian Andres Klode <julian.klode@canonical.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH] Revert "templates: Reinstate unused version comparison
 functions with warning"
Date: Tue, 30 Jan 2024 13:59:43 +0100
Message-ID: <20240130125943.3138106-1-julian.klode@canonical.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.292,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

V2UgcmVpbnN0YXRlZCB0aGVzZSBmdW5jdGlvbnMgYmVmb3JlIHRoZSAyLjEyIHJlbGVhc2Ugd2l0
aCBhIHdhcm5pbmcKc3VjaCB0aGF0IHVzZXJzIHVwZ3JhZGluZyB0byAyLjEyIHdobyBoYWQgY3Vz
dG9tIHNjcmlwdHMgdXNpbmcgdGhlbQp3b3VsZCBub3QgZ2V0IGJyb2tlbiBpbiB0aGUgdXBncmFk
ZSwgYW5kIGFncmVlZCB0byByZW1vdmUgdGhlbSBhZnRlcgp0aGUgMi4xMiByZWxlYXNlLiBUaGlz
IHJlbW92ZXMgdGhlbSBhY2NvcmRpbmdseS4KClRoaXMgcmV2ZXJ0cyBjb21taXQgZTdhODMxOTYz
ZTMwYzZkOWM2MTAyN2E5N2U1MDM4ODg1NmM2OGQwMy4KCkNjOiBNYXRoaWV1IERlc25veWVycyA8
bWF0aGlldS5kZXNub3llcnNAZWZmaWNpb3MuY29tPgpDYzogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KU2lnbmVkLW9mZi1ieTogSnVsaWFuIEFuZHJlcyBLbG9kZSA8anVs
aWFuLmtsb2RlQGNhbm9uaWNhbC5jb20+Ci0tLQogdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiB8
IDU0IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5n
ZWQsIDU0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIu
aW4gYi91dGlsL2dydWItbWtjb25maWdfbGliLmluCmluZGV4IDMzZTE3NTBhZS4uMDg5NTMyODdj
IDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtjb25maWdfbGliLmluCisrKyBiL3V0aWwvZ3J1Yi1t
a2NvbmZpZ19saWIuaW4KQEAgLTI0NCw2MCArMjQ0LDYgQEAgZ3J1Yl9tb3ZlX3RvX2Zyb250ICgp
CiAgIGRvbmUKIH0KIAotdmVyc2lvbl90ZXN0X251bWVyaWMgKCkKLXsKLSAgZ3J1Yl93YXJuICJ2
ZXJzaW9uX3Rlc3RfbnVtZXJpYygpIGlzIGRlcHJlY2F0ZWQuIFVzZSB2ZXJzaW9uX3NvcnQoKSBp
bnN0ZWFkLiIKLSAgdmVyc2lvbl90ZXN0X251bWVyaWNfYT0iJDEiCi0gIHZlcnNpb25fdGVzdF9u
dW1lcmljX2NtcD0iJDIiCi0gIHZlcnNpb25fdGVzdF9udW1lcmljX2I9IiQzIgotICBpZiBbICIk
dmVyc2lvbl90ZXN0X251bWVyaWNfYSIgPSAiJHZlcnNpb25fdGVzdF9udW1lcmljX2IiIF0gOyB0
aGVuCi0gICAgY2FzZSAiJHZlcnNpb25fdGVzdF9udW1lcmljX2NtcCIgaW4KLSAgICAgIGdlfGVx
fGxlKSByZXR1cm4gMCA7OwotICAgICAgZ3R8bHQpIHJldHVybiAxIDs7Ci0gICAgZXNhYwotICBm
aQotICBpZiBbICIkdmVyc2lvbl90ZXN0X251bWVyaWNfY21wIiA9ICJsdCIgXSA7IHRoZW4KLSAg
ICB2ZXJzaW9uX3Rlc3RfbnVtZXJpY19jPSIkdmVyc2lvbl90ZXN0X251bWVyaWNfYSIKLSAgICB2
ZXJzaW9uX3Rlc3RfbnVtZXJpY19hPSIkdmVyc2lvbl90ZXN0X251bWVyaWNfYiIKLSAgICB2ZXJz
aW9uX3Rlc3RfbnVtZXJpY19iPSIkdmVyc2lvbl90ZXN0X251bWVyaWNfYyIKLSAgZmkKLSAgaWYg
KGVjaG8gIiR2ZXJzaW9uX3Rlc3RfbnVtZXJpY19hIiA7IGVjaG8gIiR2ZXJzaW9uX3Rlc3RfbnVt
ZXJpY19iIikgfCB2ZXJzaW9uX3NvcnQgfCBoZWFkIC1uIDEgfCBncmVwIC1xeCAiJHZlcnNpb25f
dGVzdF9udW1lcmljX2IiIDsgdGhlbgotICAgIHJldHVybiAwCi0gIGVsc2UKLSAgICByZXR1cm4g
MQotICBmaQotfQotCi12ZXJzaW9uX3Rlc3RfZ3QgKCkKLXsKLSAgZ3J1Yl93YXJuICJ2ZXJzaW9u
X3Rlc3RfZ3QoKSBpcyBkZXByZWNhdGVkLiBVc2UgdmVyc2lvbl9zb3J0KCkgaW5zdGVhZC4iCi0g
IHZlcnNpb25fdGVzdF9ndF9hPSJgZWNobyAiJDEiIHwgc2VkIC1lICJzL1teLV0qLS8vImAiCi0g
IHZlcnNpb25fdGVzdF9ndF9iPSJgZWNobyAiJDIiIHwgc2VkIC1lICJzL1teLV0qLS8vImAiCi0g
IHZlcnNpb25fdGVzdF9ndF9jbXA9Z3QKLSAgaWYgWyAieCR2ZXJzaW9uX3Rlc3RfZ3RfYiIgPSAi
eCIgXSA7IHRoZW4KLSAgICByZXR1cm4gMAotICBmaQotICBjYXNlICIkdmVyc2lvbl90ZXN0X2d0
X2E6JHZlcnNpb25fdGVzdF9ndF9iIiBpbgotICAgICoub2xkOioub2xkKSA7OwotICAgICoub2xk
OiopIHZlcnNpb25fdGVzdF9ndF9hPSJgZWNobyAiJHZlcnNpb25fdGVzdF9ndF9hIiB8IHNlZCAt
ZSAncy9cLm9sZCQvLydgIiA7IHZlcnNpb25fdGVzdF9ndF9jbXA9Z3QgOzsKLSAgICAqOioub2xk
KSB2ZXJzaW9uX3Rlc3RfZ3RfYj0iYGVjaG8gIiR2ZXJzaW9uX3Rlc3RfZ3RfYiIgfCBzZWQgLWUg
J3MvXC5vbGQkLy8nYCIgOyB2ZXJzaW9uX3Rlc3RfZ3RfY21wPWdlIDs7Ci0gIGVzYWMKLSAgdmVy
c2lvbl90ZXN0X251bWVyaWMgIiR2ZXJzaW9uX3Rlc3RfZ3RfYSIgIiR2ZXJzaW9uX3Rlc3RfZ3Rf
Y21wIiAiJHZlcnNpb25fdGVzdF9ndF9iIgotICByZXR1cm4gIiQ/IgotfQotCi12ZXJzaW9uX2Zp
bmRfbGF0ZXN0ICgpCi17Ci0gIGdydWJfd2FybiAidmVyc2lvbl9maW5kX2xhdGVzdCgpIGlzIGRl
cHJlY2F0ZWQuIFVzZSB2ZXJzaW9uX3NvcnQoKSBpbnN0ZWFkLiIKLSAgdmVyc2lvbl9maW5kX2xh
dGVzdF9hPSIiCi0gIGZvciBpIGluICIkQCIgOyBkbwotICAgIGlmIHZlcnNpb25fdGVzdF9ndCAi
JGkiICIkdmVyc2lvbl9maW5kX2xhdGVzdF9hIiA7IHRoZW4KLSAgICAgIHZlcnNpb25fZmluZF9s
YXRlc3RfYT0iJGkiCi0gICAgZmkKLSAgZG9uZQotICBlY2hvICIkdmVyc2lvbl9maW5kX2xhdGVz
dF9hIgotfQotCiAjIE9uZSBsYXllciBvZiBxdW90YXRpb24gaXMgZWF0ZW4gYnkgIiIgYW5kIHRo
ZSBzZWNvbmQgYnkgc2VkOyBzbyB0aGlzIHR1cm5zCiAjICcgaW50byBcJy4KIGdydWJfcXVvdGUg
KCkgewotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
