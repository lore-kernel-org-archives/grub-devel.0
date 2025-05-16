Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A36E3C3ABD8
	for <grub-devel@archiver.kernel.org>; Fri, 16 May 2025 19:20:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uG0bc-0001n3-3O; Fri, 16 May 2025 15:20:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uG0ba-0001me-9W
 for grub-devel@gnu.org; Fri, 16 May 2025 15:20:26 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uG0bY-000145-MY
 for grub-devel@gnu.org; Fri, 16 May 2025 15:20:26 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3a0b9303998so1657694f8f.0
 for <grub-devel@gnu.org>; Fri, 16 May 2025 12:20:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747423222; x=1748028022; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ddhD84CLO8UsPfH8lMX9/97QqK3k1IyisBwGRruZbZI=;
 b=YnlbEgvBrM0Edaq4jkKn5msb+DCYLWT3F5TSJYOjU1q0V0PY2mYt1HFUk07KjSQyP6
 m65TQpMvdNoBFk3YLIFR/Uv4BSVTC4Prf/M/oIqYLGM88YtoGdwswjlOR8xQvUir/U0W
 mAKDxdmPrWQoywuszAE6aVEeOYABRY4B//SfpwgC4BfbMzX4SDW5V2hseLYX7dPeJJ5N
 kcT9LbhqC/EuX92QoH8FdV7QtqiNRDAd4XQdlfr2QU9/jidHOHJrim9RXQI+5Lt2MryY
 8NOlaSdnLqIu4vDvuXxpNCs+0jkPc0BLCIuOKg/wR2dIlaKtTda2+hyNqg7L6IxkzhIB
 MYeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747423222; x=1748028022;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ddhD84CLO8UsPfH8lMX9/97QqK3k1IyisBwGRruZbZI=;
 b=XydTUN+bzDNpqUySHruQLg4ijOy+QrwuM7QMxtjOENGi/aPf2/Q+2GgSPDnSNXD9RO
 W5ZGgu27TOxElLUd8i65mITIhF5KBo3qhcH82g7/QfCR4+HGckEzKo4HRQY9mD3MOoKy
 tvVGTqnb7c5z2hznIi7Mi2/tcDsnUAr/M7rAaDIQemvfc+zMAB09Bv0XPy3hbCygZ4Tt
 jp/drmi6XWgLIN/0mup5gUMfktLeCRk3phe6/Gd4wZcg5XaWlei92UHk3vMTTFvNeqRa
 e0y9u55qjxBKpuJiXx8bR6L9+nOv5e1cxvRSC1REDAKk81AGnV1KeUmaoy3aXzZMJhRl
 p6+w==
X-Gm-Message-State: AOJu0YxLCAbRMISPT4LOYeD2KHQKwWKq2sjgJfnIEDI6XjhlVyRb2J0u
 th07z73YZyYOzhZCW+saQbjO3ZruDZkzPegT915vpxkysFtKsd3rKzzOFst3W5Xq
X-Gm-Gg: ASbGncvRIAooEfL9DwkoY5bJbJuoqQ8rnuVQvaBuutqRBOlZWgh1cFziaa2Co/LDdbq
 i0qZvRMaHsYa4F3bBRvdhXI2Bqx3gKaofhqsgMjWa7Ce6Go9Zji11tewkyczFeSN+GOqXwdW15F
 KG5vnsKA61KqSjEwKalAg0yD/Hb/sNOG2TdwGkrQ2rn03j+oHZows2pRQGj2KsSX/pO5t37nOTv
 MOhOvUKCHjEq2vebDaHz2/PxR7ZEHdwjR3aoSmYWZfizsfLy1BQFaIfrHgSjbHdBvl/OmzMAzjU
 CYFx2pQqRHzkMpAfgQ8HNth04cDiJqhxikjYmjgZU29SHEcZPED1uFgEPRwgL8K+Cw==
X-Google-Smtp-Source: AGHT+IEvDCgXn1H7/KHYuNhGh7LW4kiqLRF4lKunklwd6CDVaFU/4+DMcQvigE9VkynI2AuXMxQCCg==
X-Received: by 2002:a5d:584c:0:b0:3a2:133:b1a2 with SMTP id
 ffacd0b85a97d-3a3511d54b3mr7977138f8f.13.1747423222402; 
 Fri, 16 May 2025 12:20:22 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-442f39ef8bbsm119133865e9.37.2025.05.16.12.20.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 May 2025 12:20:22 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [RESEND PATCH 3/3] commands/efi/tmp: Fix memory leak
Date: Fri, 16 May 2025 19:19:36 +0000
Message-ID: <20250516191950.2394-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wr1-x429.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkZyZWUgaGFuZGxlcyBwcm9i
YWJseSBiZWZvcmUgcmV0dXJuLgoKU2lnbmVkLW9mZi1ieTogS2hhbGlkIEFsaSA8a2hhbGlpZGNh
bGl5QGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jIHwgMiArKwog
MSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9j
b21tYW5kcy9lZmkvdHBtLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCmluZGV4IGNi
YWM2OTg2Ni4uY2IzOWI3YmJhIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3Rw
bS5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMKQEAgLTExMiw2ICsxMTIsNyBA
QCBncnViX3RwbV9oYW5kbGVfZmluZCAoZ3J1Yl9lZmlfaGFuZGxlX3QgKnRwbV9oYW5kbGUsCiAg
ICAgICBncnViX3RwbV92ZXJzaW9uID0gMTsKICAgICAgICpwcm90b2NvbF92ZXJzaW9uID0gMTsK
ICAgICAgIGdydWJfZHByaW50ZiAoInRwbSIsICJUUE0gaGFuZGxlIEZvdW5kLCB2ZXJzaW9uOiAx
XG4iKTsKKyAgICAgIGdydWJfZnJlZSAoaGFuZGxlcyk7CiAgICAgICByZXR1cm4gMTsKICAgICB9
CiAKQEAgLTEyNCw2ICsxMjUsNyBAQCBncnViX3RwbV9oYW5kbGVfZmluZCAoZ3J1Yl9lZmlfaGFu
ZGxlX3QgKnRwbV9oYW5kbGUsCiAgICAgICBncnViX3RwbV92ZXJzaW9uID0gMjsKICAgICAgICpw
cm90b2NvbF92ZXJzaW9uID0gMjsKICAgICAgIGdydWJfZHByaW50ZiAoInRwbSIsICJUUE0gaGFu
ZGxlIEZvdW5kLCB2ZXJzaW9uOiAyXG4iKTsKKyAgICAgIGdydWJfZnJlZSAoaGFuZGxlcyk7CiAg
ICAgICByZXR1cm4gMTsKICAgICB9CiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
