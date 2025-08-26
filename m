Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D618C8303F
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 02:03:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqj1b-0006eX-7m; Mon, 25 Aug 2025 22:03:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj1M-0006XX-Ui
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:49 -0400
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uqj1E-0004M5-Sb
 for grub-devel@gnu.org; Mon, 25 Aug 2025 22:02:47 -0400
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-45b618e067eso9426265e9.1
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 19:02:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756173757; x=1756778557; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=aKUjhN7Of5dxgpguwuNxnzNSBiAlu1n5TPgxzvpEe70=;
 b=NSdqhFfwXo5wPK6OqpPNkUj2BXNDklA1xULFXvY2/hZxr7iVdH8kpcWRRP/+gnqw+2
 2h0MgZL6p7RlAB3Odbq/rbWhh2jIM/y/kF9l+kIxggsBojj6dwwSCLZhKDpaPXHyMH5k
 ZoGU+pnD7JKO3XJRxV99YR7AH2uLYufOiLjXIYEn+DEAGOQ0L5iKsBiC2sWiC7b5pcu0
 dNriK/Zpp7SsthARP/H28g7QjEuRwc0zeK2gJOX9yV10/KQcbZY+TBAJ0Xfnv4rnuB6f
 vsAcIyNGrbQmijKHDmuz4dcdDypC3v+f6ueRi8Sj8l4mqLFESf/z5bGmV50DhW6hivWz
 Tf6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756173757; x=1756778557;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aKUjhN7Of5dxgpguwuNxnzNSBiAlu1n5TPgxzvpEe70=;
 b=VSGbAV9MI41jPl01geeBbPF+zV2PKmsm2VvqOmOW00GmYigQEicHkqJfVJna3u3a+g
 dynfHw55OZ6i/IgKOD+SNSDd/7siI3LIzXpbrax/QZOiguHUbHGitdTt2XmqZLlWV2mH
 YNmUzDsoNszphtD6/zyNU57cwWpaI8EuNOd3HGZC0bd4T7PJuJ4MyH4RW0ZMFh4jVsYs
 z2L9G6RxP11dqrYPtQHMv0lsJCTBTOaGmseEKAfCMVHHfFILxCETmprvf25kYvBj+S2s
 U09q/pNnj0zNsGlYmNPoRoWzgakiFubtPZJxrN9pcxf+cGeYgkcpeRm0ZUSuFor6NOp/
 QYAw==
X-Gm-Message-State: AOJu0YwIurkGf8KmKURhB5Wk+OoUczbjeFvxv0/zCI8dATsR4MLpDNWP
 SSYTHwUR8TfEu8R2dMEqyf6K89LSAR3sUtDRYjaBL2KFFeEDQcMs0o0Ha7D2vD30phu/dXUgWLU
 ffvWd
X-Gm-Gg: ASbGncsk/tLqS4AjGp6G260XDpZLjzydoO6wICPdODSHE4xrrlhyLYQ7MRJehuH9Zui
 D33jw9AyBtpwZVR+DktMAU4GcAtE/DSRN+VtAS5SsTxwF13PM5EJxdUHy1sLTLbOEyxN3KFpZQB
 PKNRmJx/DjC8KqXD+apXO4rAjzF6v3o6GORwfIARJagcvzki13GbC1IhijsehZEqhtdVS8v53MC
 ZL9/ESCDiRld2BgW6FETvVcBi8NuWn8a2MYtAH/SJK+6pCnOp6WyXEes+HVM3X+vb3hOeEgc0IZ
 vDDpUh+vPmnHMk0JEDyc5/C6My/MwzUPjnyapBlP0enXqivdbUWtE1xn6vEXtjbDlskGzVMaAfa
 YRhEq4MclHI2wAxjzqASsOZz+sw99hRvrCOzlw6DK/cKd2nM10R0m
X-Google-Smtp-Source: AGHT+IG160sly8BWucI2NcuoM3ssz4BiE1UwiPAoGfnVFsUK+NK1ZjXt4ZQ9WTGoDDPREFdDZcoGMA==
X-Received: by 2002:a05:6000:288c:b0:3b7:8acf:1887 with SMTP id
 ffacd0b85a97d-3cb5bc777bfmr420909f8f.13.1756173756647; 
 Mon, 25 Aug 2025 19:02:36 -0700 (PDT)
Received: from localhost (111-240-141-138.dynamic-ip.hinet.net.
 [111.240.141.138]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3254aa71348sm8198624a91.29.2025.08.25.19.02.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 19:02:36 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 10/12] disk/luks2: Add Argon2 support
Date: Tue, 26 Aug 2025 10:01:56 +0800
Message-ID: <20250826020158.738-11-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250826020158.738-1-glin@suse.com>
References: <20250826020158.738-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=glin@suse.com; helo=mail-wm1-x32b.google.com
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

TGV2ZXJhZ2UgdGhlIG5ldyBncnViX2NyeXB0b19hcmdvbjIoKSBmdW5jdGlvbiB0byBhZGQgc3Vw
cG9ydCBmb3IgdGhlCkFyZ29uMmkgYW5kIEFyZ29uMmlkIEtERnMgaW4gTFVLUzIKClNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpUZXN0ZWQtQnk6IFdhbGRlbWFyIEJyb2Rr
b3JiIDx3YnhAb3BlbmFkay5vcmc+Ci0tLQogZ3J1Yi1jb3JlL2Rpc2svbHVrczIuYyB8IDQwICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAz
NiBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9k
aXNrL2x1a3MyLmMgYi9ncnViLWNvcmUvZGlzay9sdWtzMi5jCmluZGV4IGIxN2NkMjExNS4uYTM2
MDhlMjMzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9sdWtzMi5jCisrKyBiL2dydWItY29y
ZS9kaXNrL2x1a3MyLmMKQEAgLTM5LDYgKzM5LDcgQEAgR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYz
KyIpOwogZW51bSBncnViX2x1a3MyX2tkZl90eXBlCiB7CiAgIExVS1MyX0tERl9UWVBFX0FSR09O
MkksCisgIExVS1MyX0tERl9UWVBFX0FSR09OMklELAogICBMVUtTMl9LREZfVFlQRV9QQktERjIK
IH07CiB0eXBlZGVmIGVudW0gZ3J1Yl9sdWtzMl9rZGZfdHlwZSBncnViX2x1a3MyX2tkZl90eXBl
X3Q7CkBAIC0xNTksMTMgKzE2MCwyMSBAQCBsdWtzMl9wYXJzZV9rZXlzbG90IChncnViX2x1a3My
X2tleXNsb3RfdCAqb3V0LCBjb25zdCBncnViX2pzb25fdCAqa2V5c2xvdCkKICAgICAgIGdydWJf
anNvbl9nZXRzdHJpbmcgKCZ0eXBlLCAma2RmLCAidHlwZSIpIHx8CiAgICAgICBncnViX2pzb25f
Z2V0c3RyaW5nICgmb3V0LT5rZGYuc2FsdCwgJmtkZiwgInNhbHQiKSkKICAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiTWlzc2luZyBvciBpbnZhbGlkIEtERiIp
OwotICBlbHNlIGlmICghZ3J1Yl9zdHJjbXAgKHR5cGUsICJhcmdvbjJpIikgfHwgIWdydWJfc3Ry
Y21wICh0eXBlLCAiYXJnb24yaWQiKSkKKyAgZWxzZSBpZiAoIWdydWJfc3RyY21wICh0eXBlLCAi
YXJnb24yaSIpKQogICAgIHsKICAgICAgIG91dC0+a2RmLnR5cGUgPSBMVUtTMl9LREZfVFlQRV9B
UkdPTjJJOwogICAgICAgaWYgKGdydWJfanNvbl9nZXRpbnQ2NCAoJm91dC0+a2RmLnUuYXJnb24y
aS50aW1lLCAma2RmLCAidGltZSIpIHx8CiAJICBncnViX2pzb25fZ2V0aW50NjQgKCZvdXQtPmtk
Zi51LmFyZ29uMmkubWVtb3J5LCAma2RmLCAibWVtb3J5IikgfHwKIAkgIGdydWJfanNvbl9nZXRp
bnQ2NCAoJm91dC0+a2RmLnUuYXJnb24yaS5jcHVzLCAma2RmLCAiY3B1cyIpKQotCXJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJNaXNzaW5nIEFyZ29uMmkgcGFyYW1l
dGVycyIpOworCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJtaXNz
aW5nIEFyZ29uMmkgcGFyYW1ldGVycyIpOworICAgIH0KKyAgZWxzZSBpZiAoIWdydWJfc3RyY21w
ICh0eXBlLCAiYXJnb24yaWQiKSkKKyAgICB7CisgICAgICBvdXQtPmtkZi50eXBlID0gTFVLUzJf
S0RGX1RZUEVfQVJHT04ySUQ7CisgICAgICBpZiAoZ3J1Yl9qc29uX2dldGludDY0ICgmb3V0LT5r
ZGYudS5hcmdvbjJpLnRpbWUsICZrZGYsICJ0aW1lIikgfHwKKwkgIGdydWJfanNvbl9nZXRpbnQ2
NCAoJm91dC0+a2RmLnUuYXJnb24yaS5tZW1vcnksICZrZGYsICJtZW1vcnkiKSB8fAorCSAgZ3J1
Yl9qc29uX2dldGludDY0ICgmb3V0LT5rZGYudS5hcmdvbjJpLmNwdXMsICZrZGYsICJjcHVzIikp
CisJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgIm1pc3NpbmcgQXJn
b24yaWQgcGFyYW1ldGVycyIpOwogICAgIH0KICAgZWxzZSBpZiAoIWdydWJfc3RyY21wICh0eXBl
LCAicGJrZGYyIikpCiAgICAgewpAQCAtNDQ0LDYgKzQ1Myw4IEBAIGx1a3MyX2RlY3J5cHRfa2V5
IChncnViX3VpbnQ4X3QgKm91dF9rZXksCiAgIGdydWJfdWludDhfdCBzYWx0W0dSVUJfQ1JZUFRP
RElTS19NQVhfS0VZTEVOXTsKICAgZ3J1Yl91aW50OF90ICpzcGxpdF9rZXkgPSBOVUxMOwogICBp
ZHhfdCBzYWx0bGVuID0gc2l6ZW9mIChzYWx0KTsKKyAgaW50IHN1YmFsZ287CisgIHVuc2lnbmVk
IGxvbmcgcGFyYW1bNF07CiAgIGNoYXIgY2lwaGVyWzMyXSwgKnA7CiAgIGNvbnN0IGdjcnlfbWRf
c3BlY190ICpoYXNoOwogICBnY3J5X2Vycl9jb2RlX3QgZ2NyeV9yZXQ7CkBAIC00NjAsOCArNDcx
LDI5IEBAIGx1a3MyX2RlY3J5cHRfa2V5IChncnViX3VpbnQ4X3QgKm91dF9rZXksCiAgIHN3aXRj
aCAoay0+a2RmLnR5cGUpCiAgICAgewogICAgICAgY2FzZSBMVUtTMl9LREZfVFlQRV9BUkdPTjJJ
OgotCXJldCA9IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgIkFyZ29uMiBub3Qg
c3VwcG9ydGVkIik7Ci0JZ290byBlcnI7CisgICAgICBjYXNlIExVS1MyX0tERl9UWVBFX0FSR09O
MklEOgorCWlmIChrLT5rZGYudHlwZSA9PSBMVUtTMl9LREZfVFlQRV9BUkdPTjJJKQorCSAgc3Vi
YWxnbyA9IEdSVUJfR0NSWV9LREZfQVJHT04ySTsKKwllbHNlCisJICBzdWJhbGdvID0gR1JVQl9H
Q1JZX0tERl9BUkdPTjJJRDsKKworCXBhcmFtWzBdID0gay0+YXJlYS5rZXlfc2l6ZTsKKwlwYXJh
bVsxXSA9IGstPmtkZi51LmFyZ29uMmkudGltZTsKKwlwYXJhbVsyXSA9IGstPmtkZi51LmFyZ29u
MmkubWVtb3J5OworCXBhcmFtWzNdID0gay0+a2RmLnUuYXJnb24yaS5jcHVzOworCisJZ2NyeV9y
ZXQgPSBncnViX2NyeXB0b19hcmdvbjIgKHN1YmFsZ28sIHBhcmFtLCA0LAorCQkJCSAgICAgICBw
YXNzcGhyYXNlLCBwYXNzcGhyYXNlbGVuLAorCQkJCSAgICAgICBzYWx0LCBzYWx0bGVuLAorCQkJ
CSAgICAgICBOVUxMLCAwLCBOVUxMLCAwLAorCQkJCSAgICAgICBrLT5hcmVhLmtleV9zaXplLCBh
cmVhX2tleSk7CisJaWYgKGdjcnlfcmV0KQorCSAgeworCSAgICByZXQgPSBncnViX2NyeXB0b19n
Y3J5X2Vycm9yIChnY3J5X3JldCk7CisJICAgIGdvdG8gZXJyOworCSAgfQorCisJYnJlYWs7CiAg
ICAgICBjYXNlIExVS1MyX0tERl9UWVBFX1BCS0RGMjoKIAloYXNoID0gZ3J1Yl9jcnlwdG9fbG9v
a3VwX21kX2J5X25hbWUgKGstPmtkZi51LnBia2RmMi5oYXNoKTsKIAlpZiAoIWhhc2gpCi0tIAoy
LjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
