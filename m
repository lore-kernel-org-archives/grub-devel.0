Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95330E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 20:13:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUAWE-0007SZ-TX; Sat, 04 Jan 2025 15:13:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAWD-0007RF-Oj
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:13:09 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAWC-00057W-9K
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:13:09 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-43634b570c1so94739835e9.0
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 12:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736021587; x=1736626387; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=7TCjNJll3voMwijPXq99NPp5C2NMLomqj0JBoEHHQWU=;
 b=b5t0EIbLKewugRO1jOJO6Zl2+zYp3gl5FuRIlqlBgRF2ykSz0vfWPENd1qlDUeo3vs
 7XODVH523imItIGwWF1RWo+rKEA1qIiNb6AvSjklGGaNdl0khpBYxK91x2hPOy0QuO4V
 QjkzsjFWgKcUtGxKgjIL+gA2NlfZGA3PeCMOVQuRF3XnfZEhMgjr7c9eCAhSKZvrCW25
 9JWWiWCjp/8HQCqU9XHNu3h1F6rvnnAaUV7vsLFPVBVNddHOJ+EH4yUzkcxJlFf071CB
 87xhRltWW2UsEg1HfEn1SxcZVnhJOcimOFI537foSGjb/hsLBHXKYyrUhx/xf3ma6OFz
 6x9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736021587; x=1736626387;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7TCjNJll3voMwijPXq99NPp5C2NMLomqj0JBoEHHQWU=;
 b=C+9++4ySaxliehGZbS7HcmzbYEc8o3sJTBkx6nNsu59WvUDi62fO4odf7xl8xvWduw
 wp93Ht86W584zQbdulPCInsbilzAgRWMu4Kc9fWcj1OhstuEoCpnQpNlpOebmCbGbRZ1
 arWk/gbeStWWDf7q9GR0EM3OZVeJ6MYgW77gNPgqvMDsneO1YMNhIvKC7EKMjoqKXiHh
 SciZn7Qaas4K/dcEf/whqz9fTspwcuHpyA0R+uJhOOiPpJcRuwbzwf5fyAXFc6siGPh9
 KmYh2I05a911lPUtn6SHJ1bia1Q+29qZUfy6q9WerlKtmHM/CNMCqyW74uan7oJjwsHg
 yw8w==
X-Forwarded-Encrypted: i=1;
 AJvYcCXjLRkzDITRNy0os5E5d1rmsw/11gml8KzlXsBS/IqHyXAHeIE0BT9T6e47aDw/Q5qETnMdwACeMawz@gnu.org
X-Gm-Message-State: AOJu0YybAjdS1FhRDWLZtTEYjYh3tmBCp5FPyT5YFtPBVVq0GjJvNSfi
 LHJs0kJ+G4MrADJs3zdAYcqbxCEAsv8IzqXL7g8+tgEhwTAd1fu351q94lGF7ckc6k11l4wvh/l
 e/i6i8agXI+gGPeS0mxEWokuJgtdZdtxrEsA=
X-Gm-Gg: ASbGncvYMiGfgX0fNZTPMubtcuBoxE2G9J3hQmUiNBhWqfpGrBB9bk56y1UZk3Mz8Ax
 gLywonkGTCXNLikwK8z7RqpvAo8T/jyv67TZg0xlAswHOBQJJlI6NslC/ChCgBwD4Cz1m
X-Google-Smtp-Source: AGHT+IF2a7cdB6D/cQpNiejFBZP6wmPbhoY5WDxS4zQwPbEcH2a4LVWLnsXXSS3bxBGGZwBEZn3qVR6zS01hBf9IARw=
X-Received: by 2002:a05:600c:1d25:b0:434:fdf3:2c26 with SMTP id
 5b1f17b1804b1-43668646362mr449049495e9.19.1736021586636; Sat, 04 Jan 2025
 12:13:06 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 4 Jan 2025 15:12:55 -0500
Message-ID: <CAOCpoWcWOZ07wW63bfxEEuFHCRN6cVTDpS6BBo8DatVwDYfC3A@mail.gmail.com>
Subject: [PATCH 5/6 v13] lvm: add informational messages in error cases of
 ignored features
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x335.google.com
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

U2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVuZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPgot
LS0KIGdydWItY29yZS9kaXNrL2x2bS5jIHwgMTYgKysrKysrKysrKysrKysrLQogMSBmaWxlIGNo
YW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvZGlzay9sdm0uYyBiL2dydWItY29yZS9kaXNrL2x2bS5jCmluZGV4IDljOTM4Njc1MS4u
YWJiNWIxMmFlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9sdm0uYworKysgYi9ncnViLWNv
cmUvZGlzay9sdm0uYwpAQCAtODE4LDYgKzgxOCwxNCBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJf
ZGlza190IGRpc2ssCgogICAgICAgICAgICAgICBjaGFyICpwMiwgKnAzOwogICAgICAgICAgICAg
ICBncnViX3NpemVfdCBzejsKKyNpZmRlZiBHUlVCX1VUSUwKKyAgICAgICAgICAgICAgcDIgPSBn
cnViX3N0cmNociAocCwgJyInKTsKKyAgICAgICAgICAgICAgaWYgKHAyKQorICAgICAgICAgICAg
KnAyID0gJ1wwJzsKKyAgICAgICAgICAgICAgZ3J1Yl91dGlsX2luZm8gKCJJZ25vcmluZyBleHRy
YSBtZXRhZGF0YSB0eXBlICclcycgZm9yCiVzIiwgcCwgbHYtPm5hbWUpOworICAgICAgICAgICAg
ICBpZiAocDIpCisgICAgICAgICAgICAqcDIgPSciJzsKKyNlbmRpZgoKICAgICAgICAgICAgICAg
aWdub3JlZF9mZWF0dXJlID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAoKmlnbm9yZWRfZmVhdHVyZSkp
OwogICAgICAgICAgICAgICBpZiAoIWlnbm9yZWRfZmVhdHVyZSkKQEAgLTg5OCw3ICs5MDYsNyBA
QCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAgICAgICAgICAgICAgIGNoYXIg
KnAyOwogICAgICAgICAgICAgICBwMiA9IGdydWJfc3RyY2hyIChwLCAnIicpOwogICAgICAgICAg
ICAgICBpZiAocDIpCi0gICAgICAgICAgICAqcDIgPSAwOworICAgICAgICAgICAgKnAyID0gJ1ww
JzsKICAgICAgICAgICAgICAgZ3J1Yl91dGlsX2luZm8gKCJ1bmtub3duIExWTSB0eXBlICVzIiwg
cCk7CiAgICAgICAgICAgICAgIGlmIChwMikKICAgICAgICAgICAgICpwMiA9JyInOwpAQCAtOTkw
LDYgKzk5OCwxMiBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAgICAgICAg
ICAgICBpZ25vcmVkX2ZlYXR1cmUtPmx2ID0gTlVMTDsKICAgICAgICAgICB9CiAgICAgICAgICAg
fQorICAgICAgICAgIGVsc2UKKyAgICAgICAgICB7CisjaWZkZWYgR1JVQl9VVElMCisgICAgICAg
ICAgICAgIGdydWJfdXRpbF9pbmZvICgiQ291bGRuJ3QgZmluZCBMVk0gcGFydCBvZiBpZ25vcmVk
CmZlYXR1cmUgb24gJXMiLCBpZ25vcmVkX2ZlYXR1cmUtPm9yaWdpbik7CisjZW5kaWYKKyAgICAg
ICAgICB9CiAgICAgICB9CiAgICAgICB9CgotLSAKMi4zOS41CgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
