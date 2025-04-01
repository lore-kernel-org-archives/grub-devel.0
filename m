Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4EB90C36014
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 10:27:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzYpj-0005GQ-Sv; Tue, 01 Apr 2025 06:27:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzYph-0005FD-Nz
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:27:01 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzYpf-0002IR-EN
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:27:01 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 0DCEF3FE4C
 for <grub-devel@gnu.org>; Tue,  1 Apr 2025 10:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1743503212;
 bh=ufH+HLdzNNYZoPzO13zQIICQcFRT7nf5nO5RvO+H3IA=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=mO3K6obULqfgJhQ4qfQh4sw6EzA0aTzZJR8vOuQnaWG904RoU1cM/C/AlGV/tV21k
 6TwJktIuF/pyB/qoew+lzP1m9v9sUWW7vaobe7b69jXu6wh725qci+28fD/Mp55rDA
 i+aePfG3mHNqYldeDRVRAE1wqtRKI6jYKrM3EuUlS/oKz3QMI2sfs5Nz9tFvK/ii/G
 swTby7R3gILi3oOA4eq8K98pyA7iqhPzmJflESme5ip8mfNDQNOVai+il3RwxdCfZT
 7L1mdXw00Qn8ry6lJKon6LpHR0TUrQK7p4ZAk8Dst6069kEo5nz/SLpTJbi2JXGOnc
 IAfI+DG8zVRgg==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-3912fc9861cso2166489f8f.1
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 03:26:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743503210; x=1744108010;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ufH+HLdzNNYZoPzO13zQIICQcFRT7nf5nO5RvO+H3IA=;
 b=nBFTu8EyKVNpUiBB2oeVVCGCil0nZCYM+wygxLatt2yjo6SNQa8Lr+2Jls6NNJxuUJ
 I69WVqBQVU38Pg7IPc3mF07GDoP8c+sJm/PMNcAVgoPBvsRjgZaUmLt2NHRlSnJmU+M9
 AtEsfbpX22qg6Hkxt5vlRdokajwgZlwwm3yRsRFGQfiTVsU8Mash76+waSLceKuExUhM
 0vjXgZ7f0SE99pvp/2JmGlGiRFzVXMGlAlMrxiwqrnMiebdF5YRBWGeONnBhLPVnRwo0
 tPqJ2j4+paPFuVXWy7mtkLgwS6iXMtEn86t0HgW6ndKTcGw950qBzlYxHCSsAnCSqToB
 BjMg==
X-Gm-Message-State: AOJu0YyJGH2Uo0CPkewi8nnjg+dHQ3G9aAFNvRUlOr+80rBC6ZXqrtdg
 rVHCnd2HyRs7D58Df8keJvHF2u6zg7DAYfLG4uJEyht55An/gyDW4HZsIESsJtSw3koDCi1IJW/
 uzA125DPIE1mZR2EHDkMymK9bg3izY+YGQolZxUAtk0MTWALDOjHM+KOnBIYfXB2Sj2BUqReh
X-Gm-Gg: ASbGncuoCHkogBwV5x7vozg9oypYXdMPqO6d+5+NCRyUbJ0mXfUrrbm8z91NMSFhWRo
 WMwQFQK3UjWPKCMlApI6BudtwlzJ5SBNdqhjWEECRq0ZatHy7S25GhKNKTwQABWB4Kfc/d1LE3E
 fNpR7zEWpu0iO+6JKFxMMjMT0hLLWb+6u9nxSHFAAm+iWSyK0D7cPwVgJudRm3ZULR5SMLaTF46
 GT1O26MYszCY/nkwXHSQHkOu6LZRMiiKwiLyWIe402kC+0LI77ZK4Msp6/j0pcVjq0eA6qkqs7X
 C5R/deMRlte7hDBPH/SnsMgijV1rSFc0YEtZO2OSLUtSvhqPH40v/F0cETzGa5RtBdc47QVKxyP
 UlHQygPJ4E14fTFolSLNNAUg=
X-Received: by 2002:adf:9d83:0:b0:391:39bd:a361 with SMTP id
 ffacd0b85a97d-39c120dd6edmr7917433f8f.18.1743503210428; 
 Tue, 01 Apr 2025 03:26:50 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFJgAI0mVjGkQbaegnr2Lqgc1GMJeY70MpKmP1T2zd2h3rUlmVhM730vvwp9Z4JbTj6yf0zIw==
X-Received: by 2002:adf:9d83:0:b0:391:39bd:a361 with SMTP id
 ffacd0b85a97d-39c120dd6edmr7917414f8f.18.1743503209921; 
 Tue, 01 Apr 2025 03:26:49 -0700 (PDT)
Received: from lungo.pbs.mkukri.xyz
 (3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.2.4.0.0.0.b.8.1.0.b.8.0.1.0.0.2.ip6.arpa.
 [2001:8b0:18b0:42::3]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c1845e66esm7766464f8f.18.2025.04.01.03.26.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Apr 2025 03:26:49 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 3/5] efi/sb: Add API for retrieving shim loader image
 handles
Date: Tue,  1 Apr 2025 11:26:43 +0100
Message-Id: <20250401102645.126390-4-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250401102645.126390-1-mate.kukri@canonical.com>
References: <20250401102645.126390-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.198,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

Tm90IHJldXNpbmcgdGhlc2UgaGFuZGxlcyB3aWxsIHJlc3VsdCBpbiBpbWFnZSBtZWFzdXJlbWVu
dHMgc2hvd2luZyB1cAp0d2ljZSBpbiB0aGUgZXZlbnQgbG9nLgoKU2lnbmVkLW9mZi1ieTogTWF0
ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2Vm
aS9zYi5jIHwgMTYgKysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL2VmaS9zYi5oICAgfCAg
NCArKysrCiAyIGZpbGVzIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9lZmkvc2IuYyBiL2dydWItY29yZS9rZXJuL2VmaS9zYi5jCmluZGV4IDM0
YmEzMjNlZS4uNmM0ZGQ1Zjg1IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwor
KysgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYwpAQCAtMzYsNiArMzYsOCBAQCBzdGF0aWMgZ3J1
Yl9ndWlkX3Qgc2hpbV9sb2FkZXJfZ3VpZCA9IEdSVUJfRUZJX1NISU1fSU1BR0VfTE9BREVSX0dV
SUQ7CiBzdGF0aWMgZ3J1Yl9lZmlfbG9hZGVyX3QgKnNoaW1fbG9hZGVyID0gTlVMTDsKIHN0YXRp
YyBncnViX2VmaV9zaGltX2xvY2tfcHJvdG9jb2xfdCAqc2hpbV9sb2NrID0gTlVMTDsKIAorc3Rh
dGljIGdydWJfZWZpX2hhbmRsZV90IGxhc3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxlOworCiAvKgog
ICogRGV0ZXJtaW5lIHdoZXRoZXIgd2UncmUgaW4gc2VjdXJlIGJvb3QgbW9kZS4KICAqCkBAIC0x
ODEsMTAgKzE4MywxNiBAQCBzaGltX2xvY2tfdmVyaWZpZXJfd3JpdGUgKHZvaWQgKmNvbnRleHQg
X19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLCB2b2lkICpidWYsIGdydQogCiAgIGlmIChzaGltX2xv
YWRlcikKICAgICB7CisgICAgICBpZiAobGFzdF92ZXJpZmllZF9pbWFnZV9oYW5kbGUpCisgICAg
ICAgIHsKKyAgICAgICAgICBzaGltX2xvYWRlci0+dW5sb2FkX2ltYWdlIChsYXN0X3ZlcmlmaWVk
X2ltYWdlX2hhbmRsZSk7CisgICAgICAgICAgbGFzdF92ZXJpZmllZF9pbWFnZV9oYW5kbGUgPSBO
VUxMOworICAgICAgICB9CiAKICAgICAgIGlmIChzaGltX2xvYWRlci0+bG9hZF9pbWFnZSAoZmFs
c2UsIGdydWJfZWZpX2ltYWdlX2hhbmRsZSwgTlVMTCwgYnVmLCBzaXplLCAmaW1hZ2VfaGFuZGxl
KSAhPSBHUlVCX0VGSV9TVUNDRVNTKQogICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX1NJR05BVFVSRSwgTl8oImJhZCBzaGltIHNpZ25hdHVyZSIpKTsKIAorICAgICAgbGFz
dF92ZXJpZmllZF9pbWFnZV9oYW5kbGUgPSBpbWFnZV9oYW5kbGU7CiAgICAgICByZXR1cm4gR1JV
Ql9FUlJfTk9ORTsKICAgICB9CiAgIGlmIChzaGltX2xvY2spCkBAIC0yNDIsMyArMjUwLDExIEBA
IGdydWJfaXNfdXNpbmdfbGVnYWN5X3NoaW1fbG9ja19wcm90b2NvbCAodm9pZCkKIHsKICAgcmV0
dXJuICFzaGltX2xvYWRlciAmJiBzaGltX2xvY2s7CiB9CisKK2dydWJfZWZpX2hhbmRsZV90Citn
cnViX2VmaV9nZXRfbGFzdF92ZXJpZmllZF9pbWFnZV9oYW5kbGUgKHZvaWQpCit7CisgIGdydWJf
ZWZpX2hhbmRsZV90IHRtcCA9IGxhc3RfdmVyaWZpZWRfaW1hZ2VfaGFuZGxlOworICBsYXN0X3Zl
cmlmaWVkX2ltYWdlX2hhbmRsZSA9IE5VTEw7CisgIHJldHVybiB0bXA7Cit9CmRpZmYgLS1naXQg
YS9pbmNsdWRlL2dydWIvZWZpL3NiLmggYi9pbmNsdWRlL2dydWIvZWZpL3NiLmgKaW5kZXggNGNh
ZTg4Mzc2Li4xNDkwMDVjZWQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvc2IuaAorKysg
Yi9pbmNsdWRlL2dydWIvZWZpL3NiLmgKQEAgLTIxLDYgKzIxLDcgQEAKIAogI2luY2x1ZGUgPGdy
dWIvdHlwZXMuaD4KICNpbmNsdWRlIDxncnViL2RsLmg+CisjaW5jbHVkZSA8Z3J1Yi9lZmkvYXBp
Lmg+CiAKICNkZWZpbmUgR1JVQl9FRklfU0VDVVJFQk9PVF9NT0RFX1VOU0VUCQkwCiAjZGVmaW5l
IEdSVUJfRUZJX1NFQ1VSRUJPT1RfTU9ERV9VTktOT1dOCTEKQEAgLTM0LDYgKzM1LDkgQEAgRVhQ
T1JUX0ZVTkMgKGdydWJfZWZpX2dldF9zZWN1cmVib290KSAodm9pZCk7CiBleHRlcm4gYm9vbAog
RVhQT1JUX0ZVTkMgKGdydWJfaXNfdXNpbmdfbGVnYWN5X3NoaW1fbG9ja19wcm90b2NvbCkgKHZv
aWQpOwogCitleHRlcm4gZ3J1Yl9lZmlfaGFuZGxlX3QKK0VYUE9SVF9GVU5DIChncnViX2VmaV9n
ZXRfbGFzdF92ZXJpZmllZF9pbWFnZV9oYW5kbGUpICh2b2lkKTsKKwogZXh0ZXJuIHZvaWQKIGdy
dWJfc2hpbV9sb2NrX3ZlcmlmaWVyX3NldHVwICh2b2lkKTsKICNlbHNlCi0tIAoyLjM5LjUKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
