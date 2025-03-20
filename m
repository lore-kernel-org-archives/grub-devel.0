Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 80EE5C28B30
	for <grub-devel@archiver.kernel.org>; Thu, 20 Mar 2025 23:28:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvPJA-00049t-BD; Thu, 20 Mar 2025 19:28:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvPJ7-00049H-LL
 for grub-devel@gnu.org; Thu, 20 Mar 2025 19:28:13 -0400
Received: from mail-io1-xd2f.google.com ([2607:f8b0:4864:20::d2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvPJ5-0001wa-Th
 for grub-devel@gnu.org; Thu, 20 Mar 2025 19:28:13 -0400
Received: by mail-io1-xd2f.google.com with SMTP id
 ca18e2360f4ac-85b4277d03fso50690939f.1
 for <grub-devel@gnu.org>; Thu, 20 Mar 2025 16:28:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742513289; x=1743118089; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=BdzbgQsWwmrMWx+soWttfqF4xkZnqwcE9fvJ0LClSYU=;
 b=LKvlRpRcpjlCrYHsj/lkeI6EfaXS8FfHyZzQ858EWGl1Ko73+fcL8ijIu3p+b/Ng3Z
 Lq/3zm6WZeWIakT6P/gg52Yz3dsJKrvKAO0QKk+QtGopv3dOK7Up6jRbAH7YMl2O2IXr
 veiLI0HzM93n+uZst3io6sfOIlnGOM18Q2jCYUYSbbhJ+YJSYEb3BIO6MC0xxsBpCIVk
 n8oYm0vk590erjyapTcavJVuf2MFh+ZhBhxkb96aDBntuiNak/69Yn0uiPqm5jkATnV6
 e4Cfxj5N/2JPLmCHJrA+dYzcXusddye6ssa39MTvlLoy8iWK++JDpsbIC2VW0g7Y1G14
 kP+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742513289; x=1743118089;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=BdzbgQsWwmrMWx+soWttfqF4xkZnqwcE9fvJ0LClSYU=;
 b=GlheRJfjn2JNccNY0jUZjJ99n4h35UtGR+GhdtgYL604cdgPNiLAAWdC4QsAS7LKZ7
 Q0lY+fRDI2hIcfOQ6wlYVjNz3q1AL+6shz4U2BCGIwCACeRKQCmxL5YlK3jSXCussPXG
 k9bIgAJLLqSDyclP1WXC5itFbhsy+ngCJhGni3iMXjBnlleW3ff65/gWrDLjFW6B5QJp
 G274EG3qIc2SSwjidqxNatsgYtr3G0sfm/7AKZT57dZUPOBDdIF5crojzefMYeDf7W2R
 1Ip0c3hASpthBRFiNoUApO/hGVqBkc4p8dMrzj/5hIpAoq8SZrqO91XshtlekoF6Yn3x
 j2Ow==
X-Gm-Message-State: AOJu0YzrAHbGYDjtL8iuo8ULJ6fZIE6PT29OswmIMTSDVmaEVOeSoyYf
 Ci06mGE+ctlPx4l2WlWjBJCVhhDvQ8hJ0KAetvUbfAheAbV2Y8KMlHvE+FyG
X-Gm-Gg: ASbGncsIkcSfK6MyRMVktqeE9brqtbmwYxTlLXpFCpWKmP3mc+KnAsHUxuB8tZ30+6J
 lv9EYUw6Sq+nNfSQepZMPWOkIYAn5BEwVxdiNLMQMWWOEG8c3O94XcV8Q7LRrt8+FnEgi+u/WBN
 3NIv+EFrg3RRl8Y8aHAjTU+F+Dc0RPZWDrx4h7P0j1vfhk5LuPJBaVYw9OUtRA6LNorMeswimYj
 HDhb+KAoNbbOw1ATKddWxNZ8L5IMMYL/7d9683x7PQLdYfW/rbH+92Ra7JEYr83z9/M3mTT0/Cy
 u3Lf66Pgp4sBrYIMZttXqyUPT/hOo0Uf7Q327jhp8DqYo4t0Km4rewFEgeDK4XetxFYyP7YWoWj
 KrlLZDwiQwrtgg5razq5Xxa/sqOSp4Ea1JTWZMbvNEzyf
X-Google-Smtp-Source: AGHT+IFFKkNBI3FzttJSNn59d+MV1u95ITnL/hmq9Jh6xa/MJ8+rfnWsi6j1QRRO1t1126C8wK+Axw==
X-Received: by 2002:a05:6602:4145:b0:85b:37eb:f466 with SMTP id
 ca18e2360f4ac-85e2ca19f85mr122270939f.1.1742513289617; 
 Thu, 20 Mar 2025 16:28:09 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4f2cbdd0325sm156291173.46.2025.03.20.16.28.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Mar 2025 16:28:09 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: b@horn.uk, dkiper@net-space.pl, phcoder@gmail.com, mlewando@redhat.com,
 andreas.klauer@metamorpher.de, eric.valette@gmail.com, fzielcke@z-51.de,
 mate.kukri@canonical.com, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3] fs/ntfs: Correct NULL Deref / Possible Infinite Loop
Date: Thu, 20 Mar 2025 18:28:00 -0500
Message-Id: <20250320232800.4395-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2f;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2f.google.com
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

QSByZWdyZXNzaW9uIHdhcyBpbnRyb2R1Y2VkIHJlY2VudGx5IGFzIGEgcGFydCBvZiB0aGUgc2Vy
aWVzIG9mCmZpbGVzeXN0ZW0gcmVsYXRlZCBwYXRjaGVzIHRvIGFkZHJlc3Mgc29tZSBDVkVzIGZv
dW5kIGluIEdSVUIuCgpUaGlzIGlzc3VlIG1heSBjYXVzZSBlaXRoZXIgYW4gaW5maW5pdGUgbG9v
cCBhdCBzdGFydHVwIHdoZW4KYWNjZXNzaW5nIGNlcnRhaW4gdmFsaWQgTlRGUyBmaWxlIHN5c3Rl
bXMsIG9yIG1heSBjYXVzZSBhIGNyYXNoCmR1ZSB0byBhIE5VTEwgcG9pbnRlciBkZWZlcmVuY2Ug
b24gc3lzdGVtcyB3aGVyZSAiTlVMTCIgYWRkcmVzcwppcyBpbnZhbGlkIChzdWNoIGFzIG1heSBo
YXBwZW4gd2hlbiBjYWxsaW5nIGdydWItbW91bnQgZnJvbQp0aGUgb3BlcmF0aW5nIHN5c3RlbSBs
ZXZlbCkuCgpDb3JyZWN0IHRoaXMgaXNzdWUgYnkgY2hlY2tpbmcgdGhhdCBhdC0+YXR0cl9jdXIg
aXMgd2l0aGluIGJvdW5kcwppbnNpZGUgZmluZF9hdHRyLgoKRml4ZXM6IGh0dHBzOi8vc2F2YW5u
YWguZ251Lm9yZy9idWdzLz82Njg1NQoKQ28tYXV0aG9yZWQtYnk6IEIgSG9ybiA8YkBob3JuLnVr
PgpDby1hdXRob3JlZC1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+ClNp
Z25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KVjIg
LT4gVjM6IENoYW5nZWQgTlVMTCBjaGVjayB0byA+PSBhdC0+bWZ0LT5idWYKCiBncnViLWNvcmUv
ZnMvbnRmcy5jIHwgMyArKy0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvbnRmcy5jIGIvZ3J1Yi1jb3JlL2Zz
L250ZnMuYwppbmRleCA5NjA4MzNhMzQuLjc2N2I5M2MyMSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2ZzL250ZnMuYworKysgYi9ncnViLWNvcmUvZnMvbnRmcy5jCkBAIC0zODcsNyArMzg3LDggQEAg
ZmluZF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgYXR0cikK
ICAgICB9CiAgIGF0LT5hdHRyX2N1ciA9IGF0LT5hdHRyX254dDsKICAgbWZ0X2VuZCA9IGF0LT5t
ZnQtPmJ1ZiArIChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxLX1NIUik7
Ci0gIHdoaWxlIChhdC0+YXR0cl9jdXIgPCBtZnRfZW5kICYmICphdC0+YXR0cl9jdXIgIT0gMHhG
RikKKyAgd2hpbGUgKGF0LT5hdHRyX2N1ciA+PSBhdC0+bWZ0LT5idWYgJiYgYXQtPmF0dHJfY3Vy
IDwgbWZ0X2VuZAorICAgICAgICAgJiYgKmF0LT5hdHRyX2N1ciAhPSAweEZGKQogICAgIHsKICAg
ICAgIGF0LT5hdHRyX254dCA9IG5leHRfYXR0cmlidXRlIChhdC0+YXR0cl9jdXIsIGF0LT5lbmQp
OwogICAgICAgaWYgKCphdC0+YXR0cl9jdXIgPT0gR1JVQl9OVEZTX0FUX0FUVFJJQlVURV9MSVNU
KQotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
