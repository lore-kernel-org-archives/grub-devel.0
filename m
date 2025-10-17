Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42071CCD195
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:03:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gLk-0005XP-Fd; Fri, 17 Oct 2025 05:02:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLh-0005WQ-Sv
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:10 -0400
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLT-0007Z3-Jm
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:09 -0400
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4711f156326so3003155e9.1
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:01:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691710; x=1761296510; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xU84LnuI7KOzOgqv1deDtb1rQ+/B/qr92EH8UTt6eOk=;
 b=g3fsAIWyOKfNbebifhjLHs8DJ/grhyUkPB87QzP8F22FO47VbBIHU9imlO2zM80foa
 xSspEzUyN4xZdhl7f5juJLuxXrLPOqr88jtTcoLwDgaPfbm1pgyOeILefdBo0ropMvae
 DnGeZJNjt+Xymi0Yp9UM5QSGWrzSPKeX1mOukYYmeXV3kHgjAJQv7T6PCMZVQKB7zfLa
 MpAiJ0L6fGJuh47U7wIRmas/VqwZGPbLH2mKAmB1fDNUAVTXqgdEawXa3yi94lanF8UF
 FMO3QNJF5fTDbLAQNyUnDc9WOesz+3ux3QgeMl272+Uet+Zpyq7Ah1WU8MhuPWvkNA0F
 PgpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691710; x=1761296510;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xU84LnuI7KOzOgqv1deDtb1rQ+/B/qr92EH8UTt6eOk=;
 b=Htyt/Mu6R2rbvyseu+goZ5Yy8L3CTQx2VGbvd+bRlHXezmCG8ZRProcO1OX1a+2Eyt
 xCXWi5b1ye1UXbZJ2gTdXYsEZRgZLedEtNMYsqIjWB40TB2K2qlrBv+wb3WDqUifTnKc
 5Jn52oxU8yrnFyMFnW1RaxD5xBiEQSlA5cRXhK8y9KSgYZAMflID8g6Tm/lv4wlca3CD
 aXN6Lhlkq9UIdXuws/Uet8xcrGSPiTJ4Ya7Yper+LXkKFLjid0681f9f4p2tCKLV6nI3
 2BUhuFYc0hcxL/3d+K8lCl6ws0OM7buH/QC8gnC0ErxiIXOgBUANoQ+6S/BG8mpzKb/B
 bYbg==
X-Gm-Message-State: AOJu0Yy0E7QgZJG+Bcs/93Ck0aqSxj7J9DqBZk4Qjg4fKZEkKra68YSy
 YxGeWMZkQzIaafEZXmhckEipBiwsIjkLCWGtzMWJiLX9BOR/taYdnGUSaWw8xTrj9RnquC/2QO3
 S55Cl
X-Gm-Gg: ASbGncvnwgy+YP2F4zci499zlIBj+F8GKeJ2bgls67DhXVO6GPuDLN6ThPiDwnEoKyE
 r23PLi/wOzODWmHrFVwSziFWcI6NU1MtWWfhNSjDH+c+v0xTZe80OO72M2OP083D6bmAMy2YsR3
 FpMj+cv1YjSdV9hlfEa0crIGOlJeoQLpcol7iVgxrZL54yJPnDv+Oyvkth4LDCtT5QHT2YG88Nk
 wwEbbIZxVMVTCqmPL4HbOg23vAq6lfLRLZ9Z8ZItf4ci0L1gk5m74MbU8Jm5bNCoGRzmQ/NbYaw
 KZnXZDwlnwkKhBFIFfCxrEuxKlXixFWCgfw0kOhQ2I8fIeZ7TFxakJl8/Jz3EIxKNNBJvmF8NoQ
 wIqX0m7eOM6MLlSl5PTcIqwj/tVXzq9WllKd5bvl7lD83OuawKoOEn2RX6l/nN4qvRCz7TR70l8
 DLHGw2khnSCWsqPb+uUfPJPEd8HTOuUnlZaEZcYgqZG87YvaV4AYVPx9c6zCM/WSkyAV4++990e
 lwxBuw=
X-Google-Smtp-Source: AGHT+IFpteuKhJM6gv+BwFvjyqtBvDhWcZ9uhzXz2P0+0u9UwChLlkws0vciQqhzjaR0eiDhD2jOvg==
X-Received: by 2002:a05:6000:2512:b0:3ee:15b4:174c with SMTP id
 ffacd0b85a97d-42704d497famr2361213f8f.3.1760691710402; 
 Fri, 17 Oct 2025 02:01:50 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7992b73334asm25017848b3a.21.2025.10.17.02.01.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:01:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 01/12] misc: add z length modifier support
Date: Fri, 17 Oct 2025 17:01:32 +0800
Message-ID: <20251017090143.326215-2-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIHN1cHBvcnQgZm9yIHRoZSAneicgbGVuZ3RoIG1vZGlmaWVyIGluIHRoZSBwcmludGYgY29k
ZS4gVGhpcyBhbGxvd3MKcHJpbnRpbmcgb2Ygc2l6ZV90IGFuZCBzc2l6ZV90IHZhbHVlcyB1c2lu
ZyAlenUsICV6ZCBhbmQgcmVsYXRlZApmb3JtYXRzLiBUaGUgcGFyc2VyIG1hcHMgJ3onIHRvIHRo
ZSBjb3JyZWN0IGludGVnZXIgd2lkdGggYmFzZWQgb24Kc2l6ZW9mIChzaXplX3QpLgoKU2lnbmVk
LW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogTmVh
bCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9taXNjLmMgfCAyMCAr
KysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9taXNjLmMK
aW5kZXggMmI3OTIyMzkzLi5mZjYxNGFkZDUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL21p
c2MuYworKysgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKQEAgLTI2LDYgKzI2LDcgQEAKICNpbmNs
dWRlIDxncnViL2kxOG4uaD4KICNpbmNsdWRlIDxncnViL3R5cGVzLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9jaGFyc2V0Lmg+CisjaW5jbHVkZSA8c3RkZGVmLmg+CiAKIHVuaW9uIHByaW50Zl9hcmcKIHsK
QEAgLTczOSw2ICs3NDAsOSBAQCBwYXJzZV9wcmludGZfYXJnX2ZtdCAoY29uc3QgY2hhciAqZm10
MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAogICBDT01QSUxFX1RJTUVfQVNTRVJUIChzaXpl
b2YgKGxvbmcpIDw9IHNpemVvZiAobG9uZyBsb25nKSk7CiAgIENPTVBJTEVfVElNRV9BU1NFUlQg
KHNpemVvZiAobG9uZyBsb25nKSA9PSBzaXplb2YgKHZvaWQgKikKIAkJICAgICAgIHx8IHNpemVv
ZiAoaW50KSA9PSBzaXplb2YgKHZvaWQgKikpOworICBDT01QSUxFX1RJTUVfQVNTRVJUIChzaXpl
b2YgKHNpemVfdCkgPT0gc2l6ZW9mICh1bnNpZ25lZCkKKwkJICAgICAgIHx8IHNpemVvZiAoc2l6
ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcpCisJCSAgICAgICB8fCBzaXplb2YgKHNpemVf
dCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nIGxvbmcpKTsKIAogICBmbXQgPSBmbXQwOwogICB3
aGlsZSAoKGMgPSAqZm10KyspICE9IDApCkBAIC03NzMsMTEgKzc3NywxNyBAQCBwYXJzZV9wcmlu
dGZfYXJnX2ZtdCAoY29uc3QgY2hhciAqZm10MCwgc3RydWN0IHByaW50Zl9hcmdzICphcmdzLAog
CWZtdCsrOwogCiAgICAgICBjID0gKmZtdCsrOworICAgICAgaWYgKGMgPT0gJ3onKQorCXsKKwkg
IGMgPSAqZm10Kys7CisJICBnb3RvIGRvX2NvdW50OworCX0KICAgICAgIGlmIChjID09ICdsJykK
IAljID0gKmZtdCsrOwogICAgICAgaWYgKGMgPT0gJ2wnKQogCWMgPSAqZm10Kys7CiAKKyBkb19j
b3VudDoKICAgICAgIHN3aXRjaCAoYykKIAl7CiAJY2FzZSAncCc6CkBAIC04NzQsNiArODg0LDE0
IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFyICpmbXQwLCBzdHJ1Y3QgcHJpbnRm
X2FyZ3MgKmFyZ3MsCiAJICBjb250aW51ZTsKIAl9CiAKKyAgICAgIGlmIChjID09ICd6JykKKwl7
CisJICBjID0gKmZtdCsrOworCSAgaWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2ln
bmVkIGxvbmcpKQorCSAgICBsb25nZm10ID0gMTsKKwkgIGVsc2UgaWYgKHNpemVvZiAoc2l6ZV90
KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcgbG9uZykpCisJICAgIGxvbmdmbXQgPSAyOworCX0K
ICAgICAgIGlmIChjID09ICdsJykKIAl7CiAJICBjID0gKmZtdCsrOwpAQCAtMTA1MCw2ICsxMDY4
LDggQEAgZ3J1Yl92c25wcmludGZfcmVhbCAoY2hhciAqc3RyLCBncnViX3NpemVfdCBtYXhfbGVu
LCBjb25zdCBjaGFyICpmbXQwLAogCX0KIAogICAgICAgYyA9ICpmbXQrKzsKKyAgICAgIGlmIChj
ID09ICd6JykKKwljID0gKmZtdCsrOwogICAgICAgaWYgKGMgPT0gJ2wnKQogCWMgPSAqZm10Kys7
CiAgICAgICBpZiAoYyA9PSAnbCcpCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
