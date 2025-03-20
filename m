Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25181C28B30
	for <grub-devel@archiver.kernel.org>; Thu, 20 Mar 2025 22:55:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvOnA-0003Cy-Qy; Thu, 20 Mar 2025 18:55:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvOn0-0003BT-V0
 for grub-devel@gnu.org; Thu, 20 Mar 2025 18:55:05 -0400
Received: from mail-il1-x12a.google.com ([2607:f8b0:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvOmt-0007wX-PS
 for grub-devel@gnu.org; Thu, 20 Mar 2025 18:55:02 -0400
Received: by mail-il1-x12a.google.com with SMTP id
 e9e14a558f8ab-3d45503af24so12097995ab.2
 for <grub-devel@gnu.org>; Thu, 20 Mar 2025 15:54:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742511290; x=1743116090; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=IoDmIa+d/PWrYW8ferE8d+Cn6ZDtjiwXmE4/7Cwh7fE=;
 b=To+cI9MrPaST5rAiAJNx8uzXAPUh/5IrazG4lG8KCrbH7ZXxkKKPcIt5FQmlbElo1U
 lzFQQNMZ+2OAHsI03YeqVA3r8PBsZKvcww0InFKhxiNzw0iTCssQdBU7lYPv+NcxbXJf
 1omZ/tpl9YnsSnfx+2IxDH/Z4KTqEsXioMH9nueHnkSRAhg9+ZAL2JWpBY2DdSmb4ppg
 EHOAI33hFbSqdhKpZb3rGCoOuw2b1mzXgLdtkosOzMrNIqtywQ15rVR6xrLWU4CZEQ2O
 uXAaXjdg86ZnfbBFo20l5sbTovbEbG4yZnjNzaYevL0Ha04b6QxfeS4IneOA+6AFUOWX
 apbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742511290; x=1743116090;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=IoDmIa+d/PWrYW8ferE8d+Cn6ZDtjiwXmE4/7Cwh7fE=;
 b=jXQhgioO6AO9y1oBHNj2kbNSDvyVz6O+zBhiOQyCqoMSDB1la+UbFQk58pKiGGIBzT
 1wg3zaDSS0jn2ibgGAm2Rh74X2bVCXhQFBi4WJGagGHpk4Q2tLEeZXuImF/JOpR7eg0E
 LPRuLeRXdNtYOwRVMWSQSWYcr4MXdEB0Ccz2zAidho5IFE0SI7gjbhsCp511SDE9mGWv
 ALDtVzvTvUBW1ufsuar+Rn2020chLx0NX2FWi09RWoZ6TU+c6ft6vX2fMrfYqBkQy71Z
 lGg26N/ewiEV92rFvqh7WuqWZL+BD3nbHxX6H/YHWY2T+7B2s1TLohY20X4Tggj+uufY
 mFxQ==
X-Gm-Message-State: AOJu0YwrHB+38qLRhK9bVEsOcZQUivxA9yP463T3DB+HIyuH7W+cwiu+
 vBmmbp4r5Yhr5LUvp1MGBb4aACPpy3J1k+aSBxLGUozn7oCbd6gERAs0u3VR
X-Gm-Gg: ASbGncsN0+MX3huqn1j6SfOsipCyNN3a1rvMuxOW/xugrHimRaprKh2NW8G44DDuhzq
 1oyyJEvmEm1jFZoAkKJsRmy98lyBWPiRvb7UTT2cR731u5m9YakXd4hMjv/1mhjQ/uPeiKB8TWQ
 WT8lK8MXyyT6nXr6sHZRQuDMmu6UJnQBcEa7rqE+Ld8Tbn3Lc1toNjja8bF3BSlBE4pMGFkFhkG
 VsuIhV9OWfnuTn6bU9cOJLgEolAtPiTT98PrbUIv03oi4f85qeiD1mYk9sWfXv80au6mKYx0hsJ
 gcyE8jW1RFgMWgW1KkIPrfF4HI6O8jlaKYWxCBE8BRT9fwELV3rQX/fQ/qjabTDnp+mq9rKb7MA
 4PFj7xT46x+xaqCrNi4WnHIJsFoCSmQyKoq/JFT4Iek8i
X-Google-Smtp-Source: AGHT+IGdwMkB3tDQu7cIUtAm8jihQsfTQlmrxqDSQ68+mPNd+U/c2R4iITnbpPtsBeuEWlaIYHnncQ==
X-Received: by 2002:a05:6e02:1d8d:b0:3d3:f7ed:c907 with SMTP id
 e9e14a558f8ab-3d59617c59bmr14954755ab.15.1742511290359; 
 Thu, 20 Mar 2025 15:54:50 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4f2cbe82e2dsm141564173.81.2025.03.20.15.54.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Mar 2025 15:54:49 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: b@horn.uk, dkiper@net-space.pl, phcoder@gmail.com, mlewando@redhat.com,
 andreas.klauer@metamorpher.de, eric.valette@gmail.com, fzielcke@z-51.de,
 mate.kukri@canonical.com, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2] fs/ntfs: Check at->attr_cur after calling next_attribute()
Date: Thu, 20 Mar 2025 17:54:20 -0500
Message-Id: <20250320225420.4740-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12a;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12a.google.com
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
IT0gTlVMTCBpbnNpZGUKZmluZF9hdHRyLgoKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9y
Zy9idWdzLz82Njg1NQoKQ28tYXV0aG9yZWQtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpDby1hdXRo
b3JlZC1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+ClNpZ25lZC1vZmYt
Ynk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9m
cy9udGZzLmMgfCAzICsrLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9udGZzLmMgYi9ncnViLWNvcmUvZnMv
bnRmcy5jCmluZGV4IDk2MDgzM2EzNC4uYTI5ZTEwNDAxIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
ZnMvbnRmcy5jCisrKyBiL2dydWItY29yZS9mcy9udGZzLmMKQEAgLTM4Nyw3ICszODcsOCBAQCBm
aW5kX2F0dHIgKHN0cnVjdCBncnViX250ZnNfYXR0ciAqYXQsIGdydWJfdWludDhfdCBhdHRyKQog
ICAgIH0KICAgYXQtPmF0dHJfY3VyID0gYXQtPmF0dHJfbnh0OwogICBtZnRfZW5kID0gYXQtPm1m
dC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdSVUJfTlRGU19CTEtfU0hSKTsK
LSAgd2hpbGUgKGF0LT5hdHRyX2N1ciA8IG1mdF9lbmQgJiYgKmF0LT5hdHRyX2N1ciAhPSAweEZG
KQorICB3aGlsZSAoYXQtPmF0dHJfY3VyICE9IE5VTEwgJiYgYXQtPmF0dHJfY3VyIDwgbWZ0X2Vu
ZAorICAgICAgICAgJiYgKmF0LT5hdHRyX2N1ciAhPSAweEZGKQogICAgIHsKICAgICAgIGF0LT5h
dHRyX254dCA9IG5leHRfYXR0cmlidXRlIChhdC0+YXR0cl9jdXIsIGF0LT5lbmQpOwogICAgICAg
aWYgKCphdC0+YXR0cl9jdXIgPT0gR1JVQl9OVEZTX0FUX0FUVFJJQlVURV9MSVNUKQotLSAKMi4z
OS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
