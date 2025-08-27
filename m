Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F280CA0FF2
	for <grub-devel@archiver.kernel.org>; Wed, 27 Aug 2025 02:12:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ur5dF-000604-3c; Tue, 26 Aug 2025 22:11:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur5dD-0005wH-1V
 for grub-devel@gnu.org; Tue, 26 Aug 2025 22:11:23 -0400
Received: from mail-il1-x130.google.com ([2607:f8b0:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur5d9-00016Y-5n
 for grub-devel@gnu.org; Tue, 26 Aug 2025 22:11:21 -0400
Received: by mail-il1-x130.google.com with SMTP id
 e9e14a558f8ab-3e721083e99so27822145ab.3
 for <grub-devel@gnu.org>; Tue, 26 Aug 2025 19:11:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756260675; x=1756865475; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Ar6R1toC0uNeISUOgMdxkglaIIF3AD+dRb41B8AFLzc=;
 b=e3dtJ7n+iO/aWWd7Vf9tc76XjzRwMThc5yv4XxvWy/K7R7gp2JhsiDCTR36UOd5vlm
 9cjWZ0lSnM6iYMaLEP12YVtIwrC9K9Txjoxbnj33w4u68sY3FUMVOYtS/LaN4MuclnPG
 BbpP5n/apyKs0H93UZbe8j99ULKN6xKc5M0tyDhSZ9vk0s+9dS7r1/exHmoAszRqDNWH
 zQGJqyPzE+oUutPrawdZTxCb4ZReUcx84dVF2M6kg3hmjYrZfGz0fhuLCQ1bWaZQo0wl
 Fi+uFT4W2yjsNaKH7Wi6T9kcrBVWbevnTcd0qUEIw0irb3QhTBT4EMw5n145hPIUQak+
 GWig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756260675; x=1756865475;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Ar6R1toC0uNeISUOgMdxkglaIIF3AD+dRb41B8AFLzc=;
 b=j+zHbmPudt+jo7fHBNUpCZr6lg1vrGAbpRY7QRdFnQqhPAlnVA5EmxpcO5/3+VT2C3
 HkMBjvSwwIwXh75o7jXJwOA6wXkrggjuKUJsZa833Wa9ZmZgfu7alaUviSEOAj7lio+D
 4xksU2TMCl1kvX2c3QYy2b8a5PEciJWy+9x8ItfzHEAl18/ea8MONd1TGwAaGFWh3pka
 sOgpst2b+Z0QHnyQVM9QIwJaL8+D64ejQR9b1DIqHsPQsH/ka3EIr1vdMHI4Cq4tEfwL
 acrH2g3Xku7fp6bgrWxzfnMvUaf1Ppre7YWl+HZ3en2MhOlaAn9tetrN2jn76YlBDeM5
 QDLQ==
X-Gm-Message-State: AOJu0YwxoetBcyg5yuz0O53jc3cIOYLcqkrKEvzt61H/crKIlg7ZKhnA
 3gCjaj2ZRp+UiOwJONqjlZWzdG4HPQwLBq0imIE2i58xHu17Zl83JW2FK2TcpetQ
X-Gm-Gg: ASbGncv/O50qDfz/OND4as2+bo4vuWpcSJGWKpZ1RkmXybqfK1tL1SbT+t58j9IyiY1
 oh6HJG9uFNedb83VGCCe66C9Ad39EGJwvdD2GI4/ccAr1+vaW9b7sOiCBkiLSm0rtzhgsnL7Jg5
 OF7yIcIgOWg0QVLWW827LZNwL2uJOdWrMolXZp5fspxpp3SzM7Kbs+TSehmCegpbSX6zV/eVb6S
 yJPkY8x38C7F3wss302cysWFyP3p8c8+zxj8Gne/RSSM6r+AijjM8zzcXCIlWgKE5KFoZUyaWjT
 HFoUu64n5tGJCw/TCGdkRbGlHGVcNrfQ50qiLmXns4ImMAxDSCenDkcdvXut9/yZQcHb6AK8D6Q
 +3ekdct2j2EETcmOVx7RH4G/w5T5GbQ5ig+okmP1boVURyeuakkI4b7b1TqKejn4n8rsVHSDYv7
 Y/emrz6DX3VQ==
X-Google-Smtp-Source: AGHT+IERC0dIkOV/X+4c6ikqEWwZqAjaGodF3QXC3fNzTxUPaZ3+M6m6EVjOMGvNzb9kXE9/4MbryQ==
X-Received: by 2002:a05:6e02:378a:b0:3ef:c192:867d with SMTP id
 e9e14a558f8ab-3efc19288a0mr27412015ab.6.1756260674779; 
 Tue, 26 Aug 2025 19:11:14 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4932cf38sm78927235ab.0.2025.08.26.19.11.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 26 Aug 2025 19:11:14 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, masayuki.moriyama@miraclelinux.com,
 andrea.biardi@viavisolutions.com, phcoder@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v5 0/2] Support dates outside of 1901..2038 range
Date: Tue, 26 Aug 2025 21:11:08 -0500
Message-Id: <20250827021110.39065-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::130;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x130.google.com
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

U3VwcG9ydCBkYXRlcyBvdXRzaWRlIG9mIDE5MDEuLjIwMzguCkFkZCB0ZXN0cyBmb3IgZGF0ZXMg
b3V0c2lkZSB0aGlzIHJhbmdlLgpWYXN0IG1ham9yaXR5IG9mIHRoZSB3b3JrIHdhcyBkb25lIGJ5
IFZsYWRpbWlyIFNlcmJpbmVua28KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVn
cy8/NjM4OTQKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NjMwMQoKVjQg
LT4gVjU6CmRhdGV0aW1lLmMgLyBoOgogUmVuYW1lIHZhcmlhYmxlcyAiaXNfYmlzZXh0aWxlIiB0
byAiYmlzZXh0aWxlIi4KIENoYW5nZSBzb21lIGJvb2xlYW4gYXNzaWdubWVudHMgdG8gdXNlIHRl
cm5hcnkgb3BlcmF0b3IuCiBDb21wYXJlIGJvb2xlYW5zIHRvIHRydWUgaW5zdGVhZCBvZiBjaGVj
a2luZyAiaWYoYm9vbGVhbikiLgpkYXRlX3VuaXRfdGVzdC5jOgogQWRkIGFkZGl0aW9uYWwgY29t
bWVudGFyeSB0byB0aGUgdGVzdHMgYXJyYXkgZm9yIG1lYW5pbmcgb2YgbnVtYmVycy4KIFJld29y
ayB0ZXN0IHJhbmdlcyB0byBjb3ZlciBmcm9tIHllYXJzIDAwMDEgdG8gOTk5OSBhbmQgYWRkIHNw
ZWNpZmljCiBtaW4vbWF4IHRlc3RzIGZvciBtaW4gMDAwMSBkYXRlIGFuZCBtYXggOTk5OSBkYXRl
LgoKVjMgLT4gVjQ6IEFkZCBhZGRpdGlvbmFsIGNvbW1lbnRhcnkgZm9yIGEgZmV3IG1hZ2ljIG51
bWJlcnMKIGFuZCBmaXggc29tZSBjb2Rpbmcgc3RhbmRhcmQgaXNzdWVzLgoKVjIgLT4gVjM6IEFk
ZGVkIGFkZGl0aW9uYWwgY29tbWVudGFyeSB0byBkYXRldGltZS5jIHRvIGRlc2NyaWJlCiB0aGUg
b3JpZ2luIG9mIHNvbWUgb2YgdGhlIG51bWJlcnMgdXNlZCBpbiBjYWxjdWxhdGlvbnMuCgpBbmRy
ZXcgSGFtaWx0b24gKDIpOgogIGRhdGV0aW1lOiBTdXBwb3J0IGRhdGVzIG91dHNpZGUgb2YgMTkw
MS4uMjAzOCByYW5nZQogIGRhdGVfdW5pdF90ZXN0OiB0ZXN0IGRhdGVzIG91dHNpZGUgb2YgMzIt
Yml0IHVuaXggcmFuZ2UKCiBncnViLWNvcmUvbGliL2RhdGV0aW1lLmMgfCA2NSArKysrKysrKysr
KysrKysrKysrKysrKysrKystLS0tLS0tCiBpbmNsdWRlL2dydWIvZGF0ZXRpbWUuaCAgfCAyOCAr
KysrKysrKysrLS0tLS0KIHRlc3RzL2RhdGVfdW5pdF90ZXN0LmMgICB8IDc1ICsrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0KIDMgZmlsZXMgY2hhbmdlZCwgMTM5IGluc2Vy
dGlvbnMoKyksIDI5IGRlbGV0aW9ucygtKQoKLS0gCjIuMzkuNQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
