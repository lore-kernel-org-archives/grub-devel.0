Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 67B9BCCA470
	for <grub-devel@archiver.kernel.org>; Fri,  3 Oct 2025 03:24:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4WNj-00039H-IV; Thu, 02 Oct 2025 23:22:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4WNd-00037u-DX
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:22:51 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4WNQ-0008Pe-OP
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:22:47 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3f1aff41e7eso1451783f8f.0
 for <grub-devel@gnu.org>; Thu, 02 Oct 2025 20:22:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759461747; x=1760066547; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=a/Ymrivk+9o6cT/YPy5dvWnsMhDRvpZlLAU+P9LnYks=;
 b=A0S+hr8P2weUvzigEEhF59wFz8hvmQdCldVgYV9lJ1LEPHrQYD8X1SeLbAD0g4obif
 g+hYOyENHOerTBNl2MuxnP3RJ8o/6/kG2UV6ArtNXsNMzSYtaVPpqYdj5tCOq2yZSO/7
 OTT4plR2L5Hk+BUDmF61BwKjZNdJHMcN6RbtBZbdR9iGTSm+P+mCsJe4SCGlROIcLuDk
 3Su9jAXaawXO3GZUAh+tDeqQBbR5NtjCoUy4dkReIbBY6/K1V2jfsDlKw3DLUOAVrURD
 w5x1S1Bg3Hf3puYfUUV06cS6nhr/Uintq65H9b991T3QIrC5PobsMy3qdH19oVlsAggq
 nB5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759461747; x=1760066547;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=a/Ymrivk+9o6cT/YPy5dvWnsMhDRvpZlLAU+P9LnYks=;
 b=oftw0RTsBzsQhPbzq+0A/T/Q7v9cBNfYV1iUOIy2KPB2YpbH7VuEkaoGLiwpOEze80
 wysvca2zVstyuLu/i3N29D9WZBSV6lLQ1799ENoy1/Rx9ofx/gCv4GfEL6e7zpvE2CHb
 IJYksqdDlseSnCnMWr8pfhAgLIOKwKJwRMstVK7lLC4NrVMyAIvDuEIptuldITD9xF9/
 hRklgQqFNz4LHHIhtlW5LkD5GhvJz30aQ5xR0sF7S3D8qSztNZD6Y+Sk0QxdONRwQHhL
 l/g1J+UxJIK8nBMnMKyDCP7CGh+Dt4zPhnsU8OKiNoXAsOeVgdi14XYbtUAudf6rgT59
 7MUw==
X-Gm-Message-State: AOJu0Yx1/QCAuc+sbeDLaGmwOtY81ZAGH+1z1rT8yZkqQ9N7SPgyVn3H
 C2OgoPwB2tTxYybccZiSwsFAKaSLf9XUPzx2wxSVcVNDcuh4qDM3l1qy1fjGoVubDm1crTFCFlf
 94w8u
X-Gm-Gg: ASbGnct90fF549McldVneqvbvCAEXQDWHje5c96r42TYoY2FzpeEF5m0t738pKoJAYc
 8rntPypADC/aeaYzI/5a6ylzDjRYmWLIk+AbJCXXhaYthpH/CXWdqgg0XYanZ9RE8xDOzs/U8li
 l1n2pHLEsakGlMIUcKMH6GyFMKJ2IlX5M1rvAzybEbbtXLi13AfdApnZfU2bIDVTkZWGs+LPVEX
 I5SE90Q73rVe4O/njHnJxtN7T1/3lhleb/0b+tCW+CZQg6MLR7738hZZDk9SSfGEUM6ae+kQIuz
 u4aP+S4k5sRj1UPzmxaykLpsnD1hBYgLt87pcm45nMNIiIAVPiqSuJYOW+pN8Qqy/2U2I6LnvAS
 5gIPLqCQ6X2Ea6ey/JN+2ZrxD5kivKQEWJzn87Cqd0kCrDS/Xb4R+0ZqzpMA2ejv6OiUzEilh09
 NK
X-Google-Smtp-Source: AGHT+IHIfH4kK6d3KcDOxdoqiatcEQvTyAfPAOL4dHa6RaHl/D29dnsTcE/XoUrmmBhOGsphzh6hBA==
X-Received: by 2002:a05:6000:2082:b0:3e9:a1cb:ea93 with SMTP id
 ffacd0b85a97d-4256714d71dmr828456f8f.21.1759461746906; 
 Thu, 02 Oct 2025 20:22:26 -0700 (PDT)
Received: from localhost (111-240-142-105.dynamic-ip.hinet.net.
 [111.240.142.105]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-339a6ff0d4esm6483154a91.17.2025.10.02.20.22.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 Oct 2025 20:22:26 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 5/7] tss2: Implement grub_tcg2_cap_pcr() for EMU
Date: Fri,  3 Oct 2025 11:22:06 +0800
Message-ID: <20251003032208.16672-6-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251003032208.16672-1-glin@suse.com>
References: <20251003032208.16672-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=glin@suse.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2luY2UgdGhlcmUgaXMgbm8gc3lzdGVtIGZpcm13YXJlIGZvciBncnViLWVtdSwgdGhlIFRQTTJf
UENSX0V2ZW50CmNvbW1hbmQgYmVjb21lcyB0aGUgb25seSBjaG9pY2UgdG8gaW1wbGVtZW50IGdy
dWJfdGNnMl9jYXBfcGNyKCkuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2
aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1
Yi1jb3JlL2xpYi90c3MyL3RjZzJfZW11LmMgfCAyMCArKysrKysrKysrKysrKysrKysrKwogMSBm
aWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGli
L3RzczIvdGNnMl9lbXUuYyBiL2dydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jCmluZGV4IGNh
YjkzMGQyYi4uMzcxMzE5MGFjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL3RzczIvdGNnMl9l
bXUuYworKysgYi9ncnViLWNvcmUvbGliL3RzczIvdGNnMl9lbXUuYwpAQCAtMjIsNiArMjIsNyBA
QAogCiAjaW5jbHVkZSA8dHNzMl9idWZmZXIuaD4KICNpbmNsdWRlIDx0c3MyX3N0cnVjdHMuaD4K
KyNpbmNsdWRlIDx0cG0yX2NtZC5oPgogI2luY2x1ZGUgPHRjZzIuaD4KIAogZ3J1Yl9lcnJfdApA
QCAtNDcsMyArNDgsMjIgQEAgZ3J1Yl90Y2cyX3N1Ym1pdF9jb21tYW5kIChncnViX3NpemVfdCBp
bnB1dF9zaXplLCBncnViX3VpbnQ4X3QgKmlucHV0LAogCiAgIHJldHVybiBHUlVCX0VSUl9OT05F
OwogfQorCitncnViX2Vycl90CitncnViX3RjZzJfY2FwX3BjciAoZ3J1Yl91aW50OF90IHBjcikK
K3sKKyAgVFBNU19BVVRIX0NPTU1BTkRfdCBhdXRoQ21kID0geworICAgIC5zZXNzaW9uSGFuZGxl
ID0gVFBNX1JTX1BXLAorICB9OworICBUUE0yQl9FVkVOVF90IGRhdGEgPSB7CisgICAgLnNpemUg
PSA0LAorICB9OworICBUUE1fUkNfdCByYzsKKworICAvKiBTdWJtaXQgYW4gRVZfU0VQQVJBVE9S
IGV2ZW50LCBpLmUuIGFuIGV2ZW50IHdpdGggNCB6ZXJvLWJ5dGVzICovCisgIHJjID0gZ3J1Yl90
cG0yX3Bjcl9ldmVudCAocGNyLCAmYXV0aENtZCwgJmRhdGEsIE5VTEwsIE5VTEwpOworICBpZiAo
cmMgIT0gVFBNX1JDX1NVQ0NFU1MpCisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9ERVZJQ0UsIE5fKCJjYW5ub3QgY2FwIFBDUiAldSIpLCBwY3IpOworCisgIHJldHVybiBHUlVC
X0VSUl9OT05FOworfQotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
