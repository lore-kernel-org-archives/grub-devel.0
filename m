Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 60AE2D77898
	for <grub-devel@archiver.kernel.org>; Sat, 24 Jan 2026 02:07:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vjT3b-0008Rp-Cy; Fri, 23 Jan 2026 21:07:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vjT3Z-0008Q3-AI
 for grub-devel@gnu.org; Fri, 23 Jan 2026 21:07:21 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vjT3X-0003Mj-KT
 for grub-devel@gnu.org; Fri, 23 Jan 2026 21:07:21 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4801bc32725so21453335e9.0
 for <grub-devel@gnu.org>; Fri, 23 Jan 2026 18:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1769220437;
 x=1769825237; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=/KU9U4m0aYSpbEeU8qC0BoNQ67tqq1V8XeXeanzu204=;
 b=yjxqDRC8ExGxnZ0DQn4RnB31PrmSQNn8V3z0LGsrlHwNhxmQsCqPEZc0TEqaRLKWjx
 7QRBgRrbXdzSchaWVhBhSmmg/qWqW7a0nA9IhLjRCX8D5xM2/QzWtcMLnU9c/rdnwkwZ
 xVPdd09wqfFzQh3kXMgl6QcWYrvW4uX/KsjCFNbDKLgeevxAPx6ELbkCv2s7f8GBdobJ
 8m2iNTkGoQF6lk6CCL80xu5pMf7NQoKiIlGVP8TWRzoCPesLhY3OmybX6MIEik53nnNn
 CI0Y14zOrqdcduA2OP9qxnhifwrnwxTtERnn7V6zDMseiroT0wZbTj2XRKFUUHp5VU2V
 8pPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769220437; x=1769825237;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/KU9U4m0aYSpbEeU8qC0BoNQ67tqq1V8XeXeanzu204=;
 b=FnJx8FpBMwWSbZbg1IIk+fxTiheh/IOPje9rHcUAOrrOHlkQo45e8+jW8A65y/Jzk7
 WKvJ/5E8VeHZJLzany1xQiMfWo27ktKzaV3LyFZLUJe0xcrk62w+U5yXZegXqgqBey2g
 dLxyau1UIQHdqUgGfQP1fpqc34i8NSa7NjF0PMT9VQZXNMwffOwBBHar+PIpC4AxTpq3
 vHToyckqW5WS31d6PFvgcnpfKR+MX96u7kpUiyIlIvm9djk+etpfXs1nyQnOw/oSG1it
 stpdMhzsUcafztVirtv8bpLKyy88aGTJPaCd8Aw18D6O2IlgSwZQ8WOINTUByHZRUG9d
 81wA==
X-Gm-Message-State: AOJu0YyUkrFP1tbSZOcrGVcR26/92NI11r7vdLRge18x5FUHWqIle95R
 j39ogujrd/fOXYBFZQsWZ9pNTTDzWOBwXkMZhCZbauGLa6gjSTHzJONc2S9YUIIk0LTWSv5BVu+
 GaMA=
X-Gm-Gg: AZuq6aLqsZmrrJuRcM9kNYN2mWI4cC+kuRiIplDyCCtXInPS9PF6kVLeWPL7GCb8ctx
 UUszCyUSYrXKplPz53wwcl8URTRZNdTGciW/Hq/GJJhOVKKIxQkx3obwLy+U2dxdQkmbecahc8D
 46C0wvM0WlfKl9TaTc1j1Dfk97LCBZrb26+JXlsdrGeoQBxgOIR7oMur7ITTSbdlUasHwZt2kgX
 6Pd0J5g8KKE3YYN/Mh9a1+FMvENhYNYOqpuS5bCUq0UYZvHNIvidlssPuZn7OVZ+cfJSfjbfjoM
 xrGZyF12NpHZbfTYcf5ZgvFlH9N+A+EjoL7rKBmAiLvnjvMMt4o88+czJjUX+PefUSchi+jPWqK
 v6JKlaHYKg4ra5+AXTwOyhGNkljX9tdqN/9lp4TNiP2ZWM/FnKbC0MJSwS2FQufyBSmIebXJxet
 l2R8Gx4vYYaYK4KszmlOazwIESShV5P5nwAj3nGKAcz9rC4ZuTmH5OYD2htzfRFzgXdp2coh7G
X-Received: by 2002:a05:600c:1c03:b0:477:55ce:f3c2 with SMTP id
 5b1f17b1804b1-4804c959c37mr83809565e9.14.1769220437200; 
 Fri, 23 Jan 2026 18:07:17 -0800 (PST)
Received: from localhost.localdomain ([89.187.173.180])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-435b1f745c5sm11479553f8f.32.2026.01.23.18.07.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 23 Jan 2026 18:07:16 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] libgcrypt: Re-encode versioninfo.rc.in to UTF8 from latin-1
Date: Fri, 23 Jan 2026 20:06:46 -0600
Message-ID: <20260124020650.171002-1-development@efficientek.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=development@efficientek.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PP_MIME_FAKE_ASCII_TEXT=0.949, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============4360298527617621829=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4360298527617621829==
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Files that are not UTF8 encoded may be assumed to be so by some tools,
like git send-email. This can inturn cause confusion by tools further
down the line. To avoid this all GRUB test files should be UTF8
encoded.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
I've checked all text files in the source and this appears to be the only
one not UTF8 encoded.

Glenn
---
 grub-core/lib/libgcrypt/src/versioninfo.rc.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/lib/libgcrypt/src/versioninfo.rc.in b/grub-core/lib/libgcrypt/src/versioninfo.rc.in
index f87d0d0597e5..15d070e9ee4e 100644
--- a/grub-core/lib/libgcrypt/src/versioninfo.rc.in
+++ b/grub-core/lib/libgcrypt/src/versioninfo.rc.in
@@ -39,7 +39,7 @@ BEGIN
             VALUE "FileDescription", "Libgcrypt - The GNU Crypto Library\0"
             VALUE "FileVersion", "@LIBGCRYPT_LT_CURRENT@.@LIBGCRYPT_LT_AGE@.@LIBGCRYPT_LT_REVISION@.@BUILD_REVISION@\0"
             VALUE "InternalName", "libgcrypt\0"
-            VALUE "LegalCopyright", "Copyright © 2021 g10 Code GmbH\0"
+            VALUE "LegalCopyright", "Copyright Â© 2021 g10 Code GmbH\0"
             VALUE "LegalTrademarks", "\0"
             VALUE "OriginalFilename", "libgcrypt.dll\0"
             VALUE "PrivateBuild", "\0"
-- 
2.47.3



--===============4360298527617621829==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4360298527617621829==--
