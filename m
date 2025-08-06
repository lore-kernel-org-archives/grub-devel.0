Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12DCDC87FCB
	for <grub-devel@archiver.kernel.org>; Wed,  6 Aug 2025 07:18:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ujYOg-0001AP-4k; Wed, 06 Aug 2025 03:17:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYOA-000110-JK
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:16:44 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYO8-0001a4-UA
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:16:42 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3b78d13bf10so5797980f8f.1
 for <grub-devel@gnu.org>; Wed, 06 Aug 2025 00:16:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1754464599; x=1755069399; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GZ/r2fZpSgFcjCBBP9bGetCcUBHc3f/BX+QMCRDizi8=;
 b=OS2nR3vPSYDsrboIymCj3cL0ACREMv0cwqvDe9U78HbiJtBL7fFNatb5eIBKmap5Mk
 0OO4zM99hgbYVpZJmxG/CPEw0kE7ECMVjFlYLTf4rr46Y+u6R2Au/v8vrFF1JdQzer81
 0VH/4j7NQmHGiqTusO6brLiYiLpiuJUuwN3rq7ea+cz753KZWrr/0Fzcuqbs0qCM/1sn
 GwaFJBzcozOYAlbdvf6J4tAk1L2xm/Wk5D6kr9eQixjIJKeWrD7iWf4CYiZBvirFJe8U
 hP5akUswVpogHp8ryFtQTe1bgQ/2J0j/xJ0anfY8I5ee8YfrxJqHXqV9vkuKaYbCrjMe
 ilrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754464599; x=1755069399;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GZ/r2fZpSgFcjCBBP9bGetCcUBHc3f/BX+QMCRDizi8=;
 b=mLENIHZezXE//tQj+3gpg2uaRHZX6Xmyzs2QHLiignStHqeC19g2B+vHwxdSfVq4du
 z/LJornhe4UucFfnxg0d08OmrcqPnqkx7OTPR6UMUvorvJfGLNJg85l9naLK0mrl4ZXg
 KqHmRnNHqlYgZapfAZyOR9pyNAXNUzmLkXe2Xrbq/wyyjVmxzyey9DnNeMg1LwAu+QOY
 3QZhSBnVqMm12QGe/uTB3rxcuCf20AjKpSXUsBa8m+ms/gcHuhpyQ55ENmSlYuFnZZgP
 /nvhrJsNTDxOp304JDoYokH5Dplq+juztqLPRuFgZa+wukQdV3iP5rmKMlsSrPZ8/CJA
 4DBA==
X-Gm-Message-State: AOJu0YxGBJllXHruyU8h2YRKvQsZ0tLufKeamnp/5Iq46QFkY9S+Sws0
 IMv0A6AiLp+YUri/lvsqlqepG5RY2M4kLU58N6IKIxxCVaoCa5DNDhtTklKdiEInF6/MRJpIUPu
 fuk9k
X-Gm-Gg: ASbGncuwPdXB/KksYAF/C680AoPgPSa0zGuq/3v3TboawtvpSgr9s/mP/G3gHweTmy6
 v8fiQRCnRuno7UHRVzsfGSqCHTStZ+7ggJs8mnj1swKI8T4FqOQK9mC3SLA6bTFSa0XjaX05CMb
 NUidmFMDi9hTgMWbX0Q9XXnPpq/iMkcvKTtOvKfKhRElt36WLxcJ5m/MeVXTvOBscirq7ww39pZ
 683chKph67VRINgw+Gm8E+Z8AP6rdRmF8DN34TaemWRiNfPd21Ilt4/JFYR5ZydmHVBvfU8g2GC
 lhVA+uUXV7ZjvK+89Hxly9jZv+HqEgVkoxodn8UIeeRL25PeiZe6ISABIi9YLCaNey7tepisLLV
 birmkktctrpfd+tJVPsNPQ3ININIHfoKLYAHoLJ6kp9XLCOIdMXNCEQK3+sZ1
X-Google-Smtp-Source: AGHT+IF81quX0Rnok2lnBVUJckQUbj97W2OGag9dA9As+ofraac4Rm82fZlqwX1CBB9oaWoTwK967g==
X-Received: by 2002:a5d:5888:0:b0:3a5:2599:4178 with SMTP id
 ffacd0b85a97d-3b8f4162164mr1366043f8f.19.1754464599111; 
 Wed, 06 Aug 2025 00:16:39 -0700 (PDT)
Received: from localhost (111-240-130-25.dynamic-ip.hinet.net.
 [111.240.130.25]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-241e89768fcsm151269635ad.82.2025.08.06.00.16.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 06 Aug 2025 00:16:38 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 2/9] crypto: Update crypto.h for libgcrypt KDF functions
Date: Wed,  6 Aug 2025 15:16:23 +0800
Message-ID: <20250806071630.23984-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250806071630.23984-1-glin@suse.com>
References: <20250806071630.23984-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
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
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIHRoZSBmb2xsb3dpbmcgaXRlbXMgdG8gY3J5cHRvLmgKLSBtb3JlIEdQRyBlcnJvciB0eXBl
cwotIF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyIGZvciBBcmdvbjIKLSBLREYgYWxnb3Jp
dGhtIElEcyBmb3IgQXJnb24yCi0gcHJvdG90eXBlcyBvZiAnX2djcnlfa2RmXyonIGZ1bmN0aW9u
cwoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogaW5jbHVkZS9n
cnViL2NyeXB0by5oIHwgNDAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDQwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9pbmNsdWRl
L2dydWIvY3J5cHRvLmggYi9pbmNsdWRlL2dydWIvY3J5cHRvLmgKaW5kZXggYjBkN2FkZDFkLi5k
MzIzZjAwY2UgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9jcnlwdG8uaAorKysgYi9pbmNsdWRl
L2dydWIvY3J5cHRvLmgKQEAgLTM0LDYgKzM0LDcgQEAgdHlwZWRlZiBlbnVtCiAgICAgR1BHX0VS
Ul9CQURfTVBJLAogICAgIEdQR19FUlJfQkFEX1NFQ0tFWSwKICAgICBHUEdfRVJSX0JBRF9TSUdO
QVRVUkUsCisgICAgR1BHX0VSUl9DQU5DRUxFRCwKICAgICBHUEdfRVJSX0NJUEhFUl9BTEdPLAog
ICAgIEdQR19FUlJfQ09ORkxJQ1QsCiAgICAgR1BHX0VSUl9ERUNSWVBUX0ZBSUxFRCwKQEAgLTQ4
LDYgKzQ5LDcgQEAgdHlwZWRlZiBlbnVtCiAgICAgR1BHX0VSUl9JTlZfT1AsCiAgICAgR1BHX0VS
Ul9JTlZfU0VYUCwKICAgICBHUEdfRVJSX0lOVl9WQUxVRSwKKyAgICBHUEdfRVJSX01BQ19BTEdP
LAogICAgIEdQR19FUlJfTUlTU0lOR19WQUxVRSwKICAgICBHUEdfRVJSX05PX0VOQ1JZUFRJT05f
U0NIRU1FLAogICAgIEdQR19FUlJfTk9fT0JKLApAQCAtNTksNyArNjEsOSBAQCB0eXBlZGVmIGVu
dW0KICAgICBHUEdfRVJSX1BVQktFWV9BTEdPLAogICAgIEdQR19FUlJfU0VMRlRFU1RfRkFJTEVE
LAogICAgIEdQR19FUlJfVE9PX1NIT1JULAorICAgIEdQR19FUlJfVU5LTk9XTl9BTEdPUklUSE0s
CiAgICAgR1BHX0VSUl9VTlNVUFBPUlRFRCwKKyAgICBHUEdfRVJSX1VOU1VQUE9SVEVEX0FMR09S
SVRITSwKICAgICBHUEdfRVJSX1dFQUtfS0VZLAogICAgIEdQR19FUlJfV1JPTkdfS0VZX1VTQUdF
LAogICAgIEdQR19FUlJfV1JPTkdfUFVCS0VZX0FMR08sCkBAIC01MTIsNiArNTE2LDcgQEAgZXh0
ZXJuIGdjcnlfbWRfc3BlY190IF9nY3J5X2RpZ2VzdF9zcGVjX3NoYTE7CiBleHRlcm4gZ2NyeV9t
ZF9zcGVjX3QgX2djcnlfZGlnZXN0X3NwZWNfc2hhMjU2OwogZXh0ZXJuIGdjcnlfbWRfc3BlY190
IF9nY3J5X2RpZ2VzdF9zcGVjX3NoYTUxMjsKIGV4dGVybiBnY3J5X21kX3NwZWNfdCBfZ2NyeV9k
aWdlc3Rfc3BlY19jcmMzMjsKK2V4dGVybiBnY3J5X21kX3NwZWNfdCBfZ2NyeV9kaWdlc3Rfc3Bl
Y19ibGFrZTJiXzUxMjsKIGV4dGVybiBnY3J5X2NpcGhlcl9zcGVjX3QgX2djcnlfY2lwaGVyX3Nw
ZWNfYWVzOwogI2RlZmluZSBHUlVCX01EX01ENSAoKGNvbnN0IGdjcnlfbWRfc3BlY190ICopICZf
Z2NyeV9kaWdlc3Rfc3BlY19tZDUpCiAjZGVmaW5lIEdSVUJfTURfU0hBMSAoKGNvbnN0IGdjcnlf
bWRfc3BlY190ICopICZfZ2NyeV9kaWdlc3Rfc3BlY19zaGExKQpAQCAtNTIwLDYgKzUyNSw0MSBA
QCBleHRlcm4gZ2NyeV9jaXBoZXJfc3BlY190IF9nY3J5X2NpcGhlcl9zcGVjX2FlczsKICNkZWZp
bmUgR1JVQl9NRF9DUkMzMiAoKGNvbnN0IGdjcnlfbWRfc3BlY190ICopICZfZ2NyeV9kaWdlc3Rf
c3BlY19jcmMzMikKICNkZWZpbmUgR1JVQl9DSVBIRVJfQUVTICgoY29uc3QgZ2NyeV9jaXBoZXJf
c3BlY190ICopICZfZ2NyeV9jaXBoZXJfc3BlY19hZXMpCiAKKy8qIEFsZ29yaXRobSBJRHMgZm9y
IHRoZSBLREZzLiAgKi8KK2VudW0gZ3J1Yl9nY3J5X2tkZl9hbGdvcworICB7CisgICAgR1JVQl9H
Q1JZX0tERl9OT05FID0gMCwKKyAgICBHUlVCX0dDUllfS0RGX0FSR09OMiA9IDY0LAorICB9Owor
CitlbnVtIGdydWJfZ2NyeV9rZGZfc3ViYWxnb19hcmdvbjIKKyAgeworICAgIEdSVUJfR0NSWV9L
REZfQVJHT04yRCAgPSAwLAorICAgIEdSVUJfR0NSWV9LREZfQVJHT04ySSAgPSAxLAorICAgIEdS
VUJfR0NSWV9LREZfQVJHT04ySUQgPSAyCisgIH07CisKK3R5cGVkZWYgc3RydWN0IGdjcnlfa2Rm
X2hhbmRsZSAqZ2NyeV9rZGZfaGRfdDsKK3N0cnVjdCBnY3J5X2tkZl9oYW5kbGU7CitzdHJ1Y3Qg
Z2NyeV9rZGZfdGhyZWFkX29wczsKKworZ3BnX2Vycl9jb2RlX3QKK19nY3J5X2tkZl9vcGVuIChn
Y3J5X2tkZl9oZF90ICpoZCwgaW50IGFsZ28sIGludCBzdWJhbGdvLAorICAgICAgICAgICAgICAg
IGNvbnN0IHVuc2lnbmVkIGxvbmcgKnBhcmFtLCB1bnNpZ25lZCBpbnQgcGFyYW1sZW4sCisgICAg
ICAgICAgICAgICAgY29uc3Qgdm9pZCAqaW5wdXQsIGdydWJfc2l6ZV90IGlucHV0bGVuLAorICAg
ICAgICAgICAgICAgIGNvbnN0IHZvaWQgKnNhbHQsIGdydWJfc2l6ZV90IHNhbHRsZW4sCisgICAg
ICAgICAgICAgICAgY29uc3Qgdm9pZCAqa2V5LCBncnViX3NpemVfdCBrZXlsZW4sCisgICAgICAg
ICAgICAgICAgY29uc3Qgdm9pZCAqYWQsIGdydWJfc2l6ZV90IGFkbGVuKTsKKworZ3BnX2Vycl9j
b2RlX3QKK19nY3J5X2tkZl9jb21wdXRlIChnY3J5X2tkZl9oZF90IGgsIGNvbnN0IHN0cnVjdCBn
Y3J5X2tkZl90aHJlYWRfb3BzICpvcHMpOworCitncGdfZXJyX2NvZGVfdAorX2djcnlfa2RmX2Zp
bmFsIChnY3J5X2tkZl9oZF90IGgsIGdydWJfc2l6ZV90IHJlc3VsdGxlbiwgdm9pZCAqcmVzdWx0
KTsKKwordm9pZAorX2djcnlfa2RmX2Nsb3NlIChnY3J5X2tkZl9oZF90IGgpOworCiAvKiBJbXBs
ZW1lbnQgUEtDUyM1IFBCS0RGMiBhcyBwZXIgUkZDIDI4OTguICBUaGUgUFJGIHRvIHVzZSBpcyBI
TUFDIHZhcmlhbnQKICAgIG9mIGRpZ2VzdCBzdXBwbGllZCBieSBNRC4gIElucHV0cyBhcmUgdGhl
IHBhc3N3b3JkIFAgb2YgbGVuZ3RoIFBMRU4sCiAgICB0aGUgc2FsdCBTIG9mIGxlbmd0aCBTTEVO
LCB0aGUgaXRlcmF0aW9uIGNvdW50ZXIgQyAoPiAwKSwgYW5kIHRoZQotLSAKMi40My4wCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
