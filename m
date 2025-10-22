Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04C1FCCD1BB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:30:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNfN-0004kx-QF; Tue, 21 Oct 2025 21:29:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNfM-0004kW-7f
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:28 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNfE-0001gU-VK
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:27 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3f99ac9acc4so1689138f8f.3
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 18:29:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1761096559; x=1761701359; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wyfizNPgNzGbaGDn0xLMbnprndf/XOJBv9KWBq8N3Vc=;
 b=GzGtBZsBGeDWn19Zww5aX27HD9WRHyhwJ2Mp77/wj8bR9dSZx7ijlTRi2HC7DronkT
 iM5u3syYOQjwSMmcgrZANqEFtTF7NslY9b61iTKBA7Z9+zDuXxLr6VXddQ3vl+xhcmYs
 vhXQRstcsr6+cwkQFhxb5XciKwhjvJixFZ7GsC5IKDgrlHqTFAgdDNjYWFVs4Gm0iIdL
 Kwb8BIAzgYAJMa/NJe2II/K7/K4rXIdPuXcvLQQ4vHFagC5IRBLOqKU1tI1kouKtMD5L
 e6P0XF6b1/ER111haqng/gMf2HXsgGdecYDsO7hG2oAvkahFxOyuXVW3Kz7MCAPLrWmD
 ymaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761096559; x=1761701359;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=wyfizNPgNzGbaGDn0xLMbnprndf/XOJBv9KWBq8N3Vc=;
 b=YFq/kFhubZ/jvjYjIBA9/ru10o2OgqNF58AU9y1wcmubHDk7EL6fzKZfWwvyv1TyjQ
 OKcgOdnf1F4PjCPF8QkyavUxeORJ+gRUQZyF2StszGsrf9fyGkaaHcf933zVjrupGEFY
 q8bjJhSx5FaZa7MXPJvex/JkYcN3Lni57CgtsMYIRnmrvtHxsKJ0gpbm0ux9zQ9dWxvY
 vBhY8hBr+SZcMvh/KIEJHiDUH13SReTdmsSwxy+33690pnyUDsSENgnzPv3I24kaLdaT
 Bxvz2n0EBsmwfYN+BRN6deD61XPNTkm5pc3I1kGrob5vLEixuSuc7aDn2IZhaJWw0XqV
 8CXw==
X-Gm-Message-State: AOJu0YzY69nsTJU6VqttJjIKDnbr8R307iyoUNrOgq+oRL2yOECtpsKe
 rDLf6PgbD8vMFviU45cNbsPi9V1N9UbwpE+R4IbI1xXHhz7KVDBcQrKjz+g9dBA3Hs+m0zpS/lg
 FP5im
X-Gm-Gg: ASbGnctgo5R67cjfLJ9c4vNZu2MwspsxsbuziaheJoWwUUdfW9MilIlrsbiouTXxTk2
 jMPjtABYD9M9WMve743OPGVAMh02pW/9vB220ERmTJo/uGkgYwmAvO1UzJXxbtqFVb787D75Fgd
 DMyi7Jf+eH6+uPvrscrXbzreU9J2TGHXnKS8JPIFK7kndtKDxTTCDtHJCcQrrPZN3i68VJDUNNm
 0uCpXPPzPdOA1n7qk7xXPF9xTVfExx/hEAXylwj6UdZlmt0w3aMDNg7Fz1PWoh6cVEv2sLfwC0H
 Si4DdPVDV0H2b5Ln7m1zfTkSFUhGh40WG6PTvAuQwihwMd6mDKkieuuNC+28aBCmrvk25bHlBhQ
 m/s6K5aSGBKJi077bza6CD9znDK7ZBsSAjs4VG62NdcyASeR4RKambE+6Bdo6QFVem0J8TYoiwg
 WxzFyxI28ahwBWpjI+XcdE68dAteHjgN4T8Wlw+D2tLnC5Nd0O
X-Google-Smtp-Source: AGHT+IHYY3gBoVW3vDkOxjj2mtcQvxJFKmCQy2uSugv3thn0PscpZNdZdb0fVuaMf5PToxl84DUxiQ==
X-Received: by 2002:a05:6000:240c:b0:426:ee84:25a1 with SMTP id
 ffacd0b85a97d-42704daed04mr14358546f8f.38.1761096559043; 
 Tue, 21 Oct 2025 18:29:19 -0700 (PDT)
Received: from localhost (111-240-153-41.dynamic-ip.hinet.net.
 [111.240.153.41]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-2930975631dsm1930725ad.20.2025.10.21.18.29.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Oct 2025 18:29:18 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 05/10] libgcrypt: Copy sha512 x86_64 assembly files
Date: Wed, 22 Oct 2025 09:28:55 +0800
Message-ID: <20251022012900.15861-6-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251022012900.15861-1-glin@suse.com>
References: <20251022012900.15861-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29weSB0aGUgc2VsZWN0ZWQgeDg2XzY0IGFzc2VtYmx5IGZpbGVzIHRvIHN1cHBvcnQgaGFyZHdh
cmUKYWNjZWxlcmF0aW9uIGZvciBzaGE1MTIuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogYXV0b2dlbi5zaCB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2F1dG9nZW4uc2ggYi9hdXRvZ2VuLnNo
CmluZGV4IDBlM2MyM2Y2NS4uN2ZmOTBjYjkzIDEwMDc1NQotLS0gYS9hdXRvZ2VuLnNoCisrKyBi
L2F1dG9nZW4uc2gKQEAgLTUyLDcgKzUyLDcgQEAgZm9yIHggaW4gbXBpLWFzbS1kZWZzLmggbXBp
aC1hZGQxLmMgbXBpaC1zdWIxLmMgbXBpaC1tdWwxLmMgbXBpaC1tdWwyLmMgbXBpaC1tdWwKICAg
ICBjcCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL21waS9nZW5lcmljLyIkeCIgZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvIiR4IgogZG9uZQogCi1mb3IgeCBpbiBzaGEyNTYt
c3NzZTMtYW1kNjQuUyBzaGEyNTYtYXZ4LWFtZDY0LlMgc2hhMjU2LWF2eDItYm1pMi1hbWQ2NC5T
IHNoYTI1Ni1pbnRlbC1zaGFleHQuYzsgZG8KK2ZvciB4IGluIHNoYTI1Ni1zc3NlMy1hbWQ2NC5T
IHNoYTI1Ni1hdngtYW1kNjQuUyBzaGEyNTYtYXZ4Mi1ibWkyLWFtZDY0LlMgc2hhMjU2LWludGVs
LXNoYWV4dC5jIHNoYTUxMi1zc3NlMy1hbWQ2NC5TIHNoYTUxMi1hdngtYW1kNjQuUyBzaGE1MTIt
YXZ4Mi1ibWkyLWFtZDY0LlMgc2hhNTEyLWF2eDUxMi1hbWQ2NC5TOyBkbwogICAgIGlmIFsgLWgg
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvIiR4IiBdIHx8IFsgLWYgZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvIiR4IiBdOyB0aGVuCiAJcm0gZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvIiR4IgogICAgIGZpCi0tIAoyLjUxLjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
