Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3915CCD1BF
	for <grub-devel@archiver.kernel.org>; Sat, 25 Oct 2025 15:54:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCgab-0006eM-RP; Sat, 25 Oct 2025 11:53:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgaY-0006ct-TN
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:53:55 -0400
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgaW-00016i-AU
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:53:54 -0400
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-87c1f607e72so36104746d6.0
 for <grub-devel@gnu.org>; Sat, 25 Oct 2025 08:53:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761407630; x=1762012430; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=1VzJ87nRjAQJAWecvrZz7luKghJuwn7UudAedpFPu+M=;
 b=Rgf70gix6LsMh7pViptSZi+2KQYTcL0zzBTTRK/2At7elxvKqiK/S6X8L87y887Fyd
 FlX5VAYbfbjViN7sLd3Z+NG6UTJ8Go/KSakoLDMzbj0cCvIIiZbIx1XuVQ8dZHXbkKXU
 X9OEwZYZyFOe2t7LGtjCju+rsfvsjkM0RKUZY8fnOKWPMpb5Bxq1VKqvjYEinijCC8qg
 re+4pWq3aHJL7fe6ZEID60uMy5qy/pXWnACyak08PNsnvGuwOYd405qr0gL1mrDoZPab
 VohtjAmYYtZVsfBJTN2P/UYsRP+xqIrO6HG2tiFTuxEPeRYfnsX/ALWkXHW3wU1MmEuU
 To8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761407630; x=1762012430;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=1VzJ87nRjAQJAWecvrZz7luKghJuwn7UudAedpFPu+M=;
 b=Jgfkk50OnM7MleLgDH7wPhSQrfbP4hApNuSxbK6BGkZK3hyIvG0zMfurQWaihszf3O
 hHu0A+FIPycHgoMCXAbVRvXU4fY9N6Xj4h2HRQ23VX3TLhdXWF12MZ3ig8VVSSriDs84
 7Lt71kmgYr5YrjTF4odg65F7qbTxsdFryglpUXzIZXn+6/T7kmknF5TM+3RNfj8SKFta
 FTcHXoNjSFC7/iFQX/0H78RXG4r5/MAAC9Mj+YcoqRekQCC2sLGXg/KRpj/IxKw+8tkg
 pBFuWN20bFopEZ8yI45acGZcGxLMpVHXMuYTQaLgWjBRlZ10B1DiVelubvWfMK7dC1Pb
 SZ0g==
X-Gm-Message-State: AOJu0YwVK6sv6ENUy9rZxWWy0tyNXw8hyLlxa30zSCQSq7cIraEprK8p
 f6wVgz8QKpIv2dcBc9caZ3DIS1QAQW++bhHTdOpweoeYoA2XQiMqwNer0/yVKeF9
X-Gm-Gg: ASbGncss6aHKpnJteUmM+Xn2rUM1xgPu5/fxlSsa5RKbGM5REVXM6mQ/yKOle4m8l/R
 jT+gdF+gaPpTPCGdiHbC698nIlVNElsdqA6bG0B52IJWpe76SD+q3dM0mPOwaPywhfNOYX3C31n
 9oqzzizPbLgQqsSo/FWWFueDmjT+8swtYBHQym5dZOGMQSNWT8K2B+UEae+TeIfoixjeHWax/lN
 TZN9TaSwDvWLUUUIPbT48E0BO7vWjjD7SBp6CxJgXsLwO0sfuWj/1TUSiciErXWq6Uu06AcDsmv
 +LdZJ5tn6mBq9cokgtbYnq4FlnRjHrHN2CJkCerX3L3QIWzP7NhgKcEC+Xq5XYg/idTHVxkAZ9q
 AxjGKqSJ+vm8qmB5x/GMYnyYdBtrRBKmRBEiPfHocvOotY9xgIDPCrUc8UAoVWG8GxHCyBIaHq9
 B29yqwYuZmLo1UMkjVxo1cM0OhYX+7+nW6+8EqeN/a/6RqlTAlX1fE1OLx8NZbFK8tA3ehvRdoZ
 aTEfJUnvbRsP95byHhD5ElOUVI4/Ag=
X-Google-Smtp-Source: AGHT+IFRbgHrEf2E5cJps1eXZj7qx2jw8t2+unEQogTNDgGGJjVppP66lA9k/gBbQS4XGDCqI0jKbQ==
X-Received: by 2002:ad4:5fc5:0:b0:87d:fc0c:a62a with SMTP id
 6a1803df08f44-87fb40c053fmr92435886d6.18.1761407629719; 
 Sat, 25 Oct 2025 08:53:49 -0700 (PDT)
Received: from andrew-HP-EliteBook-845-G8-Notebook-PC.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-87fc48f7323sm15796926d6.29.2025.10.25.08.53.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 25 Oct 2025 08:53:48 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/4] Dist Archive and Clang Build Fixes
Date: Sat, 25 Oct 2025 10:53:36 -0500
Message-ID: <20251025155340.578883-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf33.google.com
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

QWRkIHNldmVyYWwgYWRkaXRpb25hbCBmaWxlcyB0byB0aGUgZGlzdCBhcmNoaXZlOgpNQUlOVEFJ
TkVSUwpTRUNVUklUWQp6c3RkIHRlc3Qgc3VwcG9ydCBmaWxlcwp0cG0ya2V5LmFzbiBmaWxlClRo
ZXNlIG5vdyBzaG93IHVwIGluIHRoZSBkaXN0IGFyY2hpdmUgc3VjaCBhcyBjcmVhdGVkCndpdGgg
Im1ha2UgZGlzdC1nemlwIi4KCkNvcnJlY3QgYnVpbGQgZXJyb3Igd2l0aCBDbGFuZyB0YXJnZXR0
aW5nIEVGSS4gVGhpcyB3YXMKY2F1c2VkIGJ5IENsYW5nIGZsYWdnaW5nIGEgbWlzc2luZyBpbml0
aWFsaXplciBmb3IKInZlbmRvcl9kZWZpbmVkX2RhdGEiIHdoaWNoIGlzIGEgemVybyBsZW5ndGgg
YXJyYXkuIEFkZAphIGNvbmRpdGlvbmFsIGNvbXBpbGUgcHJhZ21hIHRvIGFsbG93IENsYW5nIHRv
IGJ1aWxkIHRoaXMuClRvIHJlcHJvZHVjZSB0aGUgaXNzdWU6Ci4vY29uZmlndXJlIEJVSUxEX0ND
PWNsYW5nIEhPU1RfQ0M9Y2xhbmcgVEFSR0VUX0NDPWNsYW5nIENDPWNsYW5nCm1ha2UKPG9ic2Vy
dmUgZXJyb3I+CgpBbmRyZXcgSGFtaWx0b24gKDQpOgogIGJ1aWxkOiBJbmNsdWRlIE1BSU5UQUlO
RVJTIGFuZCBTRUNVUklUWSBmaWxlcyBpbiBkaXN0IGFyY2hpdmUKICBidWlsZDogSW5jbHVkZSBu
ZXcgenN0ZCB0ZXN0IHN1cHBvcnQgZmlsZXMgaW4gZGlzdCBhcmNoaXZlCiAgYnVpbGQ6IEFkZCB0
cG0yYXNuIGZpbGUgZm9yIHJlZmVyZW5jZSB0byBkaXN0IGFyY2hpdmUKICBsb2FkZXIvZWZpL2xp
bnV4OiBGaXggQ29tcGlsZSBFcnJvciBXaXRoIENsYW5nCgogY29uZi9NYWtlZmlsZS5leHRyYS1k
aXN0ICAgICB8IDUgKysrKysKIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCA4ICsrKysr
KysrCiAyIGZpbGVzIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKykKCi0tIAoyLjQzLjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
