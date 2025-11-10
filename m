Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42690CCF9F8
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:06:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIIDc-0002qz-3k; Sun, 09 Nov 2025 22:05:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIDX-0002jH-EA
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:05:19 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIDV-0006Tp-K1
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:05:19 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-b4736e043f9so352482566b.0
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762743915;
 x=1763348715; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ILvvQJX3cZP8iYVOFMn+hcxPWy/u8A8VWcS0+82Bpec=;
 b=ahG5g8j7J4hrm+ly32mmwZU16OS2ypWFwTazIZaiHC2wp0LCvUZ+rsvoeWhJBGerd4
 X/30GOijpE0Qcz9Jd0Wd5uoqnKnk81fjSX8000Dn4FvQfxY2jO4QR4Dnn98WWyfOiRTD
 T4fUd0y08pOOf0N/DPC19X1PnXRwrHR2dKvbguhxcOjrQn28qSPFJsUJ8epKhSrPFhe4
 pKbUnfdsz4oJ6UpHY5EOMcwzYoKiQ3C+ZtID+yGPRo5/PU1k+MOO7T8tq1B1wz3iAT32
 uY8LDNhZZHT5ZgSg8DzH6KHtqlgpPmD9on8UF3A/NsgG3dwA8n4Yx7EEEhTRrNNAnlTE
 luxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762743915; x=1763348715;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=ILvvQJX3cZP8iYVOFMn+hcxPWy/u8A8VWcS0+82Bpec=;
 b=KXisc0lgi0WkN5+F9s7wj1GP3dBY3eNfW1Jix+Q+qgAeQvpyBnxQqiqPJE7RCDxGfd
 eGGWrp68aJ2AhhFaRjOPhSBGaXgnyypbxYgXXvBZAJ8YpMUrveMVPeiEVakEJZMy/e1c
 qSay22XORteHGLVJIOwIqasEshsZWGhvFyN91VcKws+nHD3ApJBgXocA+qDQ6WDVbehO
 cfw1KsWjafKpdryuCOKLIdDvUuNjkFfOgKrLw3JuDBFi7dkKu9kleoL7S3BU2Jgv38gJ
 BDzSJOEhmw+djSpAoXxdOrsG/pYFMlfBIpPM93JlkdyFyD+Eb60SpCBFkPKl1mEwcqyJ
 fpKA==
X-Gm-Message-State: AOJu0YxewGkOUj00nSgR4pOVM7R4RiWqZB6vujnRYaflFssFjLyJTkhr
 AfNKAU2KfxXA4GE5MNzBsFm70Ijv9dZbl1apEVeHDzwJhdnL7ZZDj+uNnLORfM8pO/eR7SejrXN
 +8vI=
X-Gm-Gg: ASbGncsQzJ/MxnAFl3HBldoBu09fwF+OSVnEZruia/lLG9h+igmbVKkSb2DKL+FOJXU
 8+hAloijtt0MTiOGqQtQq8gxUWnw8y8QHGGeoNoxbcXDbR93IbW16HjGDP8Aqtgy9P3gMVoXP9V
 yJ0T07Eeg5woBw23J9PtqC6OOrVYlB/Knbyu/3vNe48WvTpQZIqBQKJtAjdVflsRFdiEDg6lqXV
 aqEID6AOqliF8Y1+/7Hn8KbXIi1CcqPOO0FBEDivbQr5jHr79HKrYBnuALb31jYiFcuDP2axqEq
 fnPTknbdrYbFkcqQ0U80t55cz5EAp8hPjMZxHVLlXNs0vS5/YEF74b9aK713k0XZG/ojqXIM1O7
 1j2P+VcVOhJAlMY8LfNElOrqnBD3XgmYIuG8R7nhSwCIKGa5MIdD+1+o/xUUm+xMyVmePoiica9
 YYlPbuh6AdrLTiCKxNMtLESZIZ06q4jI3CvvU=
X-Google-Smtp-Source: AGHT+IF/8Rx87tpPq5IXfMS0uF5tnx0E43tVTSiS2rUKvcBO4St1wY/MxWq8W26V1pVRiaWqC9ufsQ==
X-Received: by 2002:a17:907:1b0f:b0:b54:981c:405c with SMTP id
 a640c23a62f3a-b72e056598bmr674845466b.65.1762743915302; 
 Sun, 09 Nov 2025 19:05:15 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bf723172sm950764766b.32.2025.11.09.19.05.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:05:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] INSTALL: Fix a grammatical error
Date: Sun,  9 Nov 2025 21:04:47 -0600
Message-Id: <20251110030448.3826278-2-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20251110030448.3826278-1-development@efficientek.com>
References: <20251110030448.3826278-1-development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=development@efficientek.com; helo=mail-ej1-x631.google.com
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

QWxzbywgYWRkIG1vcmUgZG9jdW1lbnRhdGlvbiBtZW50aW9uaW5nIHRoYXQgdGhlIHRlc3RzIHJl
cXVpcmUgYQoic3BlY2lhbGx5IGNyYWZ0ZWQgZW52aXJvbm1lbnQiIHRvIHJ1bi4gSnVzdCBydW5u
aW5nIGFzIHJvb3QgaXMgbm90CmVub3VnaC4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJu
IDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogSU5TVEFMTCB8IDggKysrKy0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvSU5TVEFMTCBiL0lOU1RBTEwKaW5kZXggMmI0MGNjNTkyMjdiLi5hM2JiMWUzNjViMzYg
MTAwNjQ0Ci0tLSBhL0lOU1RBTEwKKysrIGIvSU5TVEFMTApAQCAtMTM4LDggKzEzOCw4IEBAIFRo
ZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6CiAKICAgMi4gVHlwZSBg
Li9ib290c3RyYXAnLgogCi0gICAgIFRoZSBhdXRvZ2VuLnNoIChjYWxsZWQgYnkgYm9vdHN0cmFw
KSB1c2VzIHB5dGhvbi4gQnkgZGVmYXVsdCBhdXRvZGV0ZWN0Ci0gICAgIGl0LCBidXQgaXQgY2Fu
IGJlIG92ZXJyaWRkZW4gYnkgc2V0dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxlLgorICAgICBUaGUg
YXV0b2dlbi5zaCAoY2FsbGVkIGJ5IGJvb3RzdHJhcCkgdXNlcyBweXRob24uIEJ5IGRlZmF1bHQg
aXQgaXMKKyAgICAgYXV0b2RldGVjdGVkLCBidXQgaXQgY2FuIGJlIG92ZXJyaWRkZW4gYnkgc2V0
dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxlLgogCiAgIDMuIFR5cGUgYC4vY29uZmlndXJlJyB0byBj
b25maWd1cmUgdGhlIHBhY2thZ2UgZm9yIHlvdXIgc3lzdGVtLgogICAgICBJZiB5b3UncmUgdXNp
bmcgYGNzaCcgb24gYW4gb2xkIHZlcnNpb24gb2YgU3lzdGVtIFYsIHlvdSBtaWdodApAQCAtMTUy
LDggKzE1Miw4IEBAIFRoZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6
CiAgIDQuIFR5cGUgYG1ha2UnIHRvIGNvbXBpbGUgdGhlIHBhY2thZ2UuCiAKICAgNS4gT3B0aW9u
YWxseSwgdHlwZSBgbWFrZSBjaGVjaycgdG8gcnVuIGFueSBzZWxmLXRlc3RzIHRoYXQgY29tZSB3
aXRoCi0gICAgIHRoZSBwYWNrYWdlLiBOb3RlIHRoYXQgbWFueSBvZiB0aGUgdGVzdHMgcmVxdWly
ZSByb290IHByaXZpbGVnZXMgaW4KLSAgICAgb3JkZXIgdG8gcnVuLgorICAgICB0aGUgcGFja2Fn
ZS4gTm90ZSB0aGF0IG1hbnkgb2YgdGhlIHRlc3RzIHJlcXVpcmUgcm9vdCBwcml2aWxlZ2VzIGFu
ZAorICAgICBhIHNwZWNpYWxseSBjcmFmdGVkIGVudmlyb25tZW50IGluIG9yZGVyIHRvIHJ1bi4K
IAogICA2LiBUeXBlIGBtYWtlIGluc3RhbGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBh
bnkgZGF0YSBmaWxlcyBhbmQKICAgICAgZG9jdW1lbnRhdGlvbi4KLS0gCjIuMzQuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
