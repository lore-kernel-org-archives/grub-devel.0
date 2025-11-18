Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 877C8CEACEF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 00:03:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL9Ai-00079Q-Cc; Mon, 17 Nov 2025 19:02:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL9Ag-00078w-Pv
 for grub-devel@gnu.org; Mon, 17 Nov 2025 19:02:10 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL9Af-000878-CY
 for grub-devel@gnu.org; Mon, 17 Nov 2025 19:02:10 -0500
Received: by mail-qt1-x835.google.com with SMTP id
 d75a77b69052e-4ee0ce50b95so20233931cf.0
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 16:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763424128;
 x=1764028928; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tHB6VF4+eI52yUBC3RAoAPuqh+vRWrllc4feOcjD2wA=;
 b=n3M7nM0n1eFiDPyZYZ2gVJkAzjS9ZQ4RMq6w0aRIUVD+HtaroLlqyZOZ7YXKM7zOI+
 TteUDR9IQz2yWP6pAYCLXg5fyNPnHmt4CgnYqI4IZ/60lTP7QzIcAJLtQRbk5J0oyyTy
 Gm87+SRN2RWwvoDrHF0fW8DmsHahCLzTV1pn/7a6qOvbeeOsUpFyj8+PwpUTGTrXHtyS
 B9eAQViFp6JXIniKqPhsBDFxDeX4sYJRjVxOthVfeVZUC5/U0/TP0DaT8MXqfEOCAN6z
 oVW+glWvp+GddKg7Ev3bEJdqKutkn8crc7U5zdKklR9NkJMRAnsT+QqYQ1WguPmffr5x
 G4ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763424128; x=1764028928;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=tHB6VF4+eI52yUBC3RAoAPuqh+vRWrllc4feOcjD2wA=;
 b=ApnmIRVxRUAXpGqmeOYCdu39hkD95qBNQUplkIjmrH2U0gfnijGNjLCYhoj4/EYB+m
 o7tt5siqpy5Xy+nBrYWqWaxKQQJpyHRVFIwdoIPEg/bOStlnBib5luF1iOD/0/EpVLJJ
 2RSHv/geO93NBwAqw4NIZtoo6M+XArfAbUmHDB67yNFESL9oHp1cU5oQjfnBPvIvv173
 1MCJmnCitEVT2JWJqBiK7ZIZpF5ERntkIfWVpD405TwCUO9bDBaRdo25Ny87R5K4BF8Q
 gcFITqjFkizyCtrCFKqIp4PkdSwiJNQa/X0licwl3gtyfNi6VN6CqKsBA6CKk+Zccgl/
 vLuA==
X-Gm-Message-State: AOJu0YwOBHxI5/oTyoOgLPUNAg+pRO10kADLjBoee4AjpGxtZo70DNKu
 Mj9ECs19HNBiHcylwRge7qDkrO7RU42yUMrIppLHVqht/kmV1a++Ka1CxMQrUywkMuK4B3cWte8
 fqA8=
X-Gm-Gg: ASbGncu3cnYEopA4ofvHr+hdydr7Mty1RMvuf2Zvms1rqhjywCpexQJDy0uf4QljTyq
 idTw9UDJ8l6Cri9dPe9EibY8rixKloY3yDWr+fR1E1kjiC409eMYMVBvtFuVxVWxNVj5bHqnmyQ
 TnbiAC7f+QrkQjXZBv13rHLDB573Yc/aC5ekr4bkFZo4t1Ld7Yc22N9AkkSZ5wpp77/GflqWQfo
 61mdeuoK0SFf/Hpdctnbjwglp4tKizkAy0veEGoN4t85yFEks9DcYXNtFZk0ox1cpaqJBazS/5w
 5FE3lhr5CGklPOHFX/NJVXyu+phlESbmESiQrwzYZYvrGZHMQtoWCWpiPzQJOSOXDTizvt58k0S
 c0x0EPHE3YYjKa5Q6dGgcG1R19PjJeUlmcvJT/WjY2eZIx+5yUQBKRvqdky7qCLweYY6J4934gn
 QONmGhbwmYhgwhc6hMeQEOmusp
X-Google-Smtp-Source: AGHT+IEU1T+DDDO9PXetBSvM9d1mz9qJMacVQBGRlUQpWdW5bnfkP4yIQ4sU81o2KAf/QIzWKh7b0A==
X-Received: by 2002:a05:622a:1a90:b0:4ed:e23c:9f45 with SMTP id
 d75a77b69052e-4ee3086e199mr16843191cf.22.1763424127895; 
 Mon, 17 Nov 2025 16:02:07 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ee275abad5sm21446191cf.14.2025.11.17.16.02.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Nov 2025 16:02:07 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/5] misc: Fix spelling mistakes
Date: Mon, 17 Nov 2025 18:01:40 -0600
Message-Id: <61919e4d9f0c261b7a888ea51b5206ffcebb02e5.1763423880.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763423880.git.development@efficientek.com>
References: <cover.1763423880.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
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

U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiB1dGlsL2dydWItbWtyZXNjdWUuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3Jlc2N1
ZS5jIGIvdXRpbC9ncnViLW1rcmVzY3VlLmMKaW5kZXggNmRjNzFhOGExNjI4Li5hZDQ3ZTQ4MDhh
ZTUgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5jCisrKyBiL3V0aWwvZ3J1Yi1ta3Jl
c2N1ZS5jCkBAIC00NjksNyArNDY5LDcgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkK
ICAgYXJncF9hcmd2WzBdID0gYXJndlswXTsKICAgYXJncF9hcmdjID0gMTsKIAotICAvKiBhcmdw
IGRvZXNuJ3QgYWxsb3cgdXMgdG8gY2F0Y2ggdW5rbndvbiBhcmd1bWVudHMsCisgIC8qIGFyZ3Ag
ZG9lc24ndCBhbGxvdyB1cyB0byBjYXRjaCB1bmtub3duIGFyZ3VtZW50cywKICAgICAgc28gY2F0
Y2ggdGhlbSBiZWZvcmUgcGFzc2luZyB0byBhcmdwCiAgICAqLwogICB7Ci0tIAoyLjM0LjEKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
