Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FA4AC369AB
	for <grub-devel@archiver.kernel.org>; Mon, 21 Apr 2025 15:57:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u6tVC-0008Bx-52; Mon, 21 Apr 2025 11:56:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adrianox@gmail.com>)
 id 1u6t8R-0002WY-9X
 for grub-devel@gnu.org; Mon, 21 Apr 2025 11:32:39 -0400
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adrianox@gmail.com>)
 id 1u6t8P-0004hQ-De
 for grub-devel@gnu.org; Mon, 21 Apr 2025 11:32:38 -0400
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3012a0c8496so3043731a91.2
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 08:32:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745249555; x=1745854355; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4t1Os4AjFO8l3H9c1o6rCrXvQG0W4NzaqxLDGo+WbxE=;
 b=U9XuHPBosSVNTjT2/A7rViA7tdA6DKs8eIkvVexEYDtPBv5acROi32yRk7M19A2QBx
 m8w2lVgG6sNPkHYkhjyLIzrCimvwykvLS4UPdLYLxX0O0tIhBZTRenv5H/gmRttdVAnN
 M4T8wkNDdw413dAtlUzMdTBOm0XN/ZIgDJV6Q8Ax/1BpUSDTQwZBO2VsvHvoj3Yf4ktp
 oD6AA9IZVpuikukKGEvOnhQEOzJFzK5E7YECsPWwIDQOURoupuxDB6OJC5/xDuHiDk8L
 bCQWn4yS4c7cXCAfmONyei8sE6bSwoXvfnCcxT0D+KACvwRPW2w9Ibzrfwoen72o017x
 ak/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745249555; x=1745854355;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=4t1Os4AjFO8l3H9c1o6rCrXvQG0W4NzaqxLDGo+WbxE=;
 b=XI+y1WkqcKNY0mFNMd7Dxb4macBavc9qP40SKxt4OfjL+6ghOd3jCvX2uhterSUTNr
 S9PUtbMQobLnenAKacclbee0dL+dt5R082kVsIHcwYo6h7TyDy+VaPalAmgDIou/hfuI
 TnCotKYfjNrw490xz2/LCWPO+ZtuUqR7BjHrxuJVxqIyBDgUefCpLA9HvlgalJWqpQ9V
 XUcRYlaYAoLdop9fzUr4joS9lCiCnRPoV4ea0POIwnAMej3Zea0MGat3AwgmKL3e4GPu
 qVi3mNZlLXEfUli6wpjbLc4EYE+Aic78jULLDNRsCTcLulbxVaiPxNoHqvaYDvdsdK3o
 UBKg==
X-Gm-Message-State: AOJu0Yyovbl/xXmTTsAT8R0Fiy2c/I9sXjyL1MvBjAJYoS9qzCu0caLG
 yQDfKugSIZpyGA48hQgfh0Pro8+Pf4Ky1HdTJuB1t4m/OqFZ9zz3j0BdRg==
X-Gm-Gg: ASbGncteN50mzIu8P38fFrbjEJBws/7Q11Nd6A4DM/iYPfSrMC9EPE5/ADWx1Xeg3el
 w4uaQtxCsX/o5lKAYlGCbHL0SlUwEs9jDb5UQDZl9NmjIxKMKTVfXULFYh/tzyjlWoL+Ex7rPVe
 pBQg24IWlLubWGkF+hMhSn1odM4gUCXMMoggHkT1yJgmovNmItstptHR6/sHlP6Is4Va4M4Lss8
 +FzczgC0k7Ao0Nf5bZwm82VIHuLYl4UWuTiUPMsJQUW+YvUC5pn2McwMFjOt9FsJFeALe8Hdlh/
 v+mLZ1l5L5qjblZtoukugCm2wGyqI0C9BwxI/eVXc1pJFQ3eeQ==
X-Google-Smtp-Source: AGHT+IG6LNF8/UyfOBnJuWe55s5eKABXgaVhdvOvS01m7zgBQdbH6hM9DfsWI2tiWEOnZ2/RYduQAg==
X-Received: by 2002:a17:90a:d44d:b0:2ee:b6c5:1def with SMTP id
 98e67ed59e1d1-3087bb50c7cmr18395755a91.8.1745249555166; 
 Mon, 21 Apr 2025 08:32:35 -0700 (PDT)
Received: from adriano.. ([190.215.87.40]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3087e224a06sm6715835a91.46.2025.04.21.08.32.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Apr 2025 08:32:34 -0700 (PDT)
From: Adriano Cordova <adrianox@gmail.com>
X-Google-Original-From: Adriano Cordova <adriano.cordova@canonical.com>
To: grub-devel@gnu.org
Cc: Adriano Cordova <adriano.cordova@canonical.com>
Subject: [PATCH 2/2] kern/efi/mm.c: use GRUB_MM_ADD_REGION_IN_RANGE on risc-v
Date: Mon, 21 Apr 2025 11:33:10 -0400
Message-ID: <20250421153310.1639775-3-adriano.cordova@canonical.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20250421153310.1639775-1-adriano.cordova@canonical.com>
References: <20250421153310.1639775-1-adriano.cordova@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=adrianox@gmail.com; helo=mail-pj1-x102a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Apr 2025 11:56:07 -0400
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

RGVmYXVsdCB0byB1c2luZyBHUlVCX01NX0FERF9SRUdJT05fSU5fUkFOR0Ugb24gcmlzYy12LiBU
aGlzCmlzIGJlY2F1c2UgdGhlIGN1cnJlbnQgZ3J1YiByaXNjLXYgRUxGIGxvYWRlciBkb2VzIG5v
dCBzdXBwb3J0CnNvbWUgb2YgdGhlIHJlbG9jYXRpb25zIHByb2R1Y2VkIGJ5IC1tY21vZGVsPWxh
cmdlIChlLmcuIHdoZW4KY29tcGlsZWQgd2l0aCAtbWNtb2RlbD1sYXJnZSBncnViLW1raW1hZ2Ug
cmV0dXJucyAnZXJyb3I6CnJlbG9jYXRpb24gMHgyYiBpcyBub3QgaW1wbGVtZW50ZWQgeWV0Licp
LCBzbyBpdCBoYXMgdG8gYmUKY29tcGlsZWQgd2l0aCAtbWNtb2RlbD1tZWRhbnksIHdoaWNoIG9u
bHkgd29ya3MgaWYgdGhlIGdydWIgY29kZQpmaXRzIGluIDJHaUIuCgpTaWduZWQtb2ZmLWJ5OiBB
ZHJpYW5vIENvcmRvdmEgPGFkcmlhbm8uY29yZG92YUBjYW5vbmljYWwuY29tPgotLS0KIGdydWIt
Y29yZS9rZXJuL2VmaS9tbS5jIHwgNCArKysrCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMgYi9ncnViLWNvcmUva2Vy
bi9lZmkvbW0uYwppbmRleCA0N2NkMjk3YTUuLjdkYzIyNzRhMSAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2tlcm4vZWZpL21tLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMKQEAgLTY3Nyw2
ICs2NzcsMTAgQEAgZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnMgKGdydWJfc2l6ZV90IHJlcXVpcmVk
X2J5dGVzLCB1bnNpZ25lZCBpbnQgZmxhZ3MpCiAgICAgIGZyb20gc21hbGxlciByZWdpb25zLiAg
Ki8KICAgc29ydF9tZW1vcnlfbWFwIChmaWx0ZXJlZF9tZW1vcnlfbWFwLCBkZXNjX3NpemUsIGZp
bHRlcmVkX21lbW9yeV9tYXBfZW5kKTsKIAorI2lmIGRlZmluZWQgKF9fcmlzY3YpCisgIGZsYWdz
IHw9IEdSVUJfTU1fQUREX1JFR0lPTl9JTl9SQU5HRTsKKyNlbmRpZgorCiAgIC8qIEFsbG9jYXRl
IG1lbW9yeSByZWdpb25zIGZvciBHUlVCJ3MgbWVtb3J5IG1hbmFnZW1lbnQuICAqLwogICBlcnIg
PSBhZGRfbWVtb3J5X3JlZ2lvbnMgKGZpbHRlcmVkX21lbW9yeV9tYXAsIGRlc2Nfc2l6ZSwKIAkJ
CSAgICBmaWx0ZXJlZF9tZW1vcnlfbWFwX2VuZCwKLS0gCjIuNDguMQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
