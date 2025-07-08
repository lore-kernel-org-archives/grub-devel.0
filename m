Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86B70C8303C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 21:15:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZFJh-0008VT-4t; Tue, 08 Jul 2025 16:53:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZEWU-000387-AB
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:02:39 -0400
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZEWQ-0003oN-Va
 for grub-devel@gnu.org; Tue, 08 Jul 2025 16:02:36 -0400
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-ae223591067so801481466b.3
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 13:02:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752004953; x=1752609753; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=54aIiO9Bmq3n0RVzabhHKrkT7rRmW+F10kISn5qVW0w=;
 b=Y1W2tBHlUP7VZ/nZ2eOS/E8ls0D05xjS3CdTIxmuI1wjQ7SdwNzvY5xcpDlUpnG5NC
 B9WApHUkftPUAg40YBWwisis/cTKavDUOarDNG7bwtFn1AZ/d2/7yvMSO+25x6/stN7T
 sn/ww3bYVca3eb1lBYmibIEFuhBtClZg3jifE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752004953; x=1752609753;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=54aIiO9Bmq3n0RVzabhHKrkT7rRmW+F10kISn5qVW0w=;
 b=WSRHfTGAdrQLNnAtyyKCydXrtml06Kqo2tPD3wUxk5nKJ0seba/Jeaj+e/aNS4yUq2
 98iMa36XITTxGkrW9Km9yRSM02vWQxwXO9UZl0VgSXYTlbJufd2c5PGe8r163nZ1xlE/
 MGLP1phvl6/VSUsx1zeh2V05XgygBWq93lCXi9Fote2FeF7Vd4NtDlCcUWmdKJ25lK3h
 tvpGkvZzbbic5VLZhkPLK1np/1l6/KtrY7C5V9LjP1FI0dvWby8J58W6K3P25+AX/dJ8
 cVfT+nDhrv0hA8w7fqDDqUejPHeJWFStXPNtmMV+PbsxDuU29hLU7zQhOnzdOF54TNlL
 Y7pQ==
X-Gm-Message-State: AOJu0YwYVMIHi7VeJWY1L9VHpcsa4HPPt8w79LCO0V89mKayYwXWpNLE
 9MRnqdFs7GQnLZJ8arxk3WxHKwQWr6TJ6omYbEUxEujsDXG8PmfOPulQLgxuk16lH6KCbJlyt1C
 KvMY888XpCQ==
X-Gm-Gg: ASbGncsm3/0PyyE58Dwt0v9CpvOe8aYgsJellu0GA4Cflm+jI3I6oflwYhP+4U0ekFn
 pvKv3+XiAJ7+z2JTqLBAt4MnAOCtUmNSsiog8nPGok0qqPmwU8apT0KBbj9K1o5OpZOeYZBteo1
 uA2Cd9fsw5r4ebKnUejGlL5uEQdJA2NjQZirTl6nCUFGK0/FaY0yc9YM9ulSbbPeVqoHAqxlw3f
 C8vTaMOxife9L0p6MB3m3CzdBEMwSCfesrfMUvu1g6xwFvLvJgbXa24ggvhZZhi/kO1NjW9GDfL
 GgVMfqC+MKbU9V2SC5yO9ylPlwI2yWueItPnbUxrRdobCECWgi7z04nv3AeRXBZZUFuDYHLgeNb
 RXX7CEHF2mtvLwo6ChzV9KwFOKduQVw==
X-Google-Smtp-Source: AGHT+IEIF6Cs7tN0RY1XeR9X0+u1Wd1UN5qtq1BGaISxGp6tKmTlIY5Djvl6LHdmOOANDPmn6dO18A==
X-Received: by 2002:a05:6000:2308:b0:3a6:d93e:5282 with SMTP id
 ffacd0b85a97d-3b4964ee258mr12365400f8f.59.1751971430451; 
 Tue, 08 Jul 2025 03:43:50 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b470caa1a2sm12440085f8f.42.2025.07.08.03.43.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 03:43:50 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [RFC PATCH 1/5] kern/list: Add a grub_list_length function
Date: Tue,  8 Jul 2025 11:43:33 +0100
Message-ID: <20250708104340.20020-2-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250708104340.20020-1-frediano.ziglio@cloud.com>
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x62d.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q291bnRzIGVsZW1lbnRzIGluIGEgbGlzdC4KClNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xp
byA8ZnJlZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9saXN0LmMg
fCAxMiArKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9saXN0LmggICB8ICAyICsrCiAyIGZpbGVz
IGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9s
aXN0LmMgYi9ncnViLWNvcmUva2Vybi9saXN0LmMKaW5kZXggYTI1NmJiM2Y4Li4wOTc2MWIwZTUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2xpc3QuYworKysgYi9ncnViLWNvcmUva2Vybi9s
aXN0LmMKQEAgLTUzLDMgKzUzLDE1IEBAIGdydWJfbGlzdF9yZW1vdmUgKGdydWJfbGlzdF90IGl0
ZW0pCiAgIGl0ZW0tPm5leHQgPSAwOwogICBpdGVtLT5wcmV2ID0gMDsKIH0KKworZ3J1Yl9zaXpl
X3QKK2dydWJfbGlzdF9sZW5ndGggKGdydWJfbGlzdF90IGhlYWQpCit7CisgIGdydWJfbGlzdF90
IGl0ZW07CisgIGdydWJfc2l6ZV90IGxlbmd0aCA9IDA7CisKKyAgRk9SX0xJU1RfRUxFTUVOVFMg
KGl0ZW0sIGhlYWQpCisgICAgbGVuZ3RoKys7CisKKyAgcmV0dXJuIGxlbmd0aDsKK30KZGlmZiAt
LWdpdCBhL2luY2x1ZGUvZ3J1Yi9saXN0LmggYi9pbmNsdWRlL2dydWIvbGlzdC5oCmluZGV4IDIx
ZjRiNGI0NC4uMDk0ZWFmOWNkIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvbGlzdC5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi9saXN0LmgKQEAgLTIzLDYgKzIzLDcgQEAKICNpbmNsdWRlIDxncnViL3N5
bWJvbC5oPgogI2luY2x1ZGUgPGdydWIvZXJyLmg+CiAjaW5jbHVkZSA8Z3J1Yi9jb21waWxlci5o
PgorI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KIAogc3RydWN0IGdydWJfbGlzdAogewpAQCAtMzMs
NiArMzQsNyBAQCB0eXBlZGVmIHN0cnVjdCBncnViX2xpc3QgKmdydWJfbGlzdF90OwogCiB2b2lk
IEVYUE9SVF9GVU5DKGdydWJfbGlzdF9wdXNoKSAoZ3J1Yl9saXN0X3QgKmhlYWQsIGdydWJfbGlz
dF90IGl0ZW0pOwogdm9pZCBFWFBPUlRfRlVOQyhncnViX2xpc3RfcmVtb3ZlKSAoZ3J1Yl9saXN0
X3QgaXRlbSk7CitncnViX3NpemVfdCBFWFBPUlRfRlVOQyhncnViX2xpc3RfbGVuZ3RoKSAoZ3J1
Yl9saXN0X3QgaGVhZCk7CiAKICNkZWZpbmUgRk9SX0xJU1RfRUxFTUVOVFModmFyLCBsaXN0KSBm
b3IgKCh2YXIpID0gKGxpc3QpOyAodmFyKTsgKHZhcikgPSAodmFyKS0+bmV4dCkKICNkZWZpbmUg
Rk9SX0xJU1RfRUxFTUVOVFNfTkVYVCh2YXIsIGxpc3QpIGZvciAoKHZhcikgPSAodmFyKS0+bmV4
dDsgKHZhcik7ICh2YXIpID0gKHZhciktPm5leHQpCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
