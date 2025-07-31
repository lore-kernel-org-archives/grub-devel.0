Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3DD4CC83F17
	for <grub-devel@archiver.kernel.org>; Thu, 31 Jul 2025 04:17:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhKh8-0004DO-Tj; Thu, 31 Jul 2025 00:15:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uhIta-0007Oz-7W
 for grub-devel@gnu.org; Wed, 30 Jul 2025 22:19:50 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uhItY-0007HV-Dx
 for grub-devel@gnu.org; Wed, 30 Jul 2025 22:19:49 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3b7834f2e72so231643f8f.2
 for <grub-devel@gnu.org>; Wed, 30 Jul 2025 19:19:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1753928387; x=1754533187; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MyzrN4gPrBQ4wun775XHIU9GzkUb2OjjYK/xZwnV7BI=;
 b=JhUO2IdWrDJvZN9Xd03b/KiYOMim3POMmM40NDBLAtkttKTwtE0iSnp5hHxf63zFTz
 XfbNQZ6xQk6qeSONnw7TknjimTWlfZMywO5/lJH5hWc0u8QbK5kPZ3YnpdK4IdE372do
 191i0X1zeL1KqxEaLVjEY6W9M4PiBVfVygggW4T5vjJYjINVGLK7d1zVU1yTir4qEWjF
 vcY/xhwM3y5kbDyZbxd+InmdxSSlh7c6Go0nVUunOT3zD6eJjKt0Tbcg+5FePgczQnkK
 Pqp0ZUCX7mNRcgWqfQ21D9p/v8UnQLTNKrE5JXzbeIMD0HN1wd9dgqWF0RomYkkuYXZK
 36eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753928387; x=1754533187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=MyzrN4gPrBQ4wun775XHIU9GzkUb2OjjYK/xZwnV7BI=;
 b=PC39c3Uw71x56KJjj6s3OK/0Cpjc9YzvS7uTgD9cotUSkroBeJ3XwsJ/Buj3MseLpK
 K2fFqaXv4wV9oc1B1jvY6lHDsARLPn/0SJZZVFW3KviMJHhwjqS8DPNlO/jgZUm3VLjz
 h+kmgmTfMFCEnNLlWMfscBZlx2vJMrfDvFaJlLOVhzsSCc9VuWpkju62X43wsuyZjGRX
 wZoZir/rjWUoFVapHQmR56Qn+/loFeXOGGDi/JwodSDbLM+O6WRYpAuFpxB3KzGtFBnr
 tRG7HsponYMgXbx6lSYnLY+J5OzyLWGxeygBfLptnPshbbxqZH8s7k9JEh4mUeg7+zSb
 8k8A==
X-Gm-Message-State: AOJu0YxrLij4caxnrOIEOgVTNNFpBTWd0VtZuU+2rjOrL15gQIEY66/X
 SLqzZirV1pbHyzgdS9CtvWdvSCYWvIqlv0FOgKZj9JY8MNKLR2AhZLmtaUzNJNcLSh2jalE7uaC
 omA+x
X-Gm-Gg: ASbGncvINBz2J4vX9NLTxu4d9zP8TmyCceY138poaSYBlNEVAa5WlB1p6z6h129hhk7
 uczaywplyZIOIeoSAluo1SRTnfq8xUOwnm0xg0OkpE+k/5hCTOUUHZYk7T4+mvoYkQMgP8rWN+M
 ocsKAk0Uvexp3okbqzt3RBm/OMNUSBDykWyqZqs+jK8S+g+ljZDE3nq9VwP4POuAeH5v67ylxEs
 EjdzEi+eP/4qwfX+s8t7swjUTVa6033TEps10R8oW9pMx9kIliv2igWWmfckdUQH5+XugU4AtIr
 gJXXqPvA2AZjOLIWsAU8DBmkApkADr4DuLokDfWaNrN0ApRAeCIh05Jb+8eNuH8bRbvvwP2Y0X3
 qKDGAfNvapkqi+vywXROHWRg1MBBVcMrI/mfpg3E6pPrIBU6OHg==
X-Google-Smtp-Source: AGHT+IEHKt1I0f/FjJiccNAQWDyGfuKmPaBNTov8IK+oMWClqho5sdJ7z/hdDZvUoyg0iR7B0vFrgg==
X-Received: by 2002:a05:6000:4212:b0:3a3:63d3:369a with SMTP id
 ffacd0b85a97d-3b794fc182dmr4677427f8f.25.1753928386798; 
 Wed, 30 Jul 2025 19:19:46 -0700 (PDT)
Received: from localhost (111-240-141-18.dynamic-ip.hinet.net.
 [111.240.141.18]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-76bcce6f91esm229043b3a.27.2025.07.30.19.19.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Jul 2025 19:19:46 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 5/7] disk/luks2: Add Argon2 support
Date: Thu, 31 Jul 2025 10:19:21 +0800
Message-ID: <20250731021923.23144-6-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250731021923.23144-1-glin@suse.com>
References: <20250731021923.23144-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 31 Jul 2025 00:14:58 -0400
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

TGV2ZXJhZ2UgdGhlIG5ldyBncnViX2NyeXB0b19hcmdvbjIoKSBmdW5jdGlvbiB0byBhZGQgc3Vw
cG9ydCBmb3IgdGhlCkFyZ29uMmkgYW5kIEFyZ29uMmlkIEtERnMgaW4gTFVLUzIKClNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x1a3My
LmMgfCAzOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLQogMSBmaWxlIGNo
YW5nZWQsIDM1IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2Rpc2svbHVrczIuYyBiL2dydWItY29yZS9kaXNrL2x1a3MyLmMKaW5kZXggYjE3Y2Qy
MTE1Li4xZmE2OGMzYTMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2x1a3MyLmMKKysrIGIv
Z3J1Yi1jb3JlL2Rpc2svbHVrczIuYwpAQCAtMzksNiArMzksNyBAQCBHUlVCX01PRF9MSUNFTlNF
ICgiR1BMdjMrIik7CiBlbnVtIGdydWJfbHVrczJfa2RmX3R5cGUKIHsKICAgTFVLUzJfS0RGX1RZ
UEVfQVJHT04ySSwKKyAgTFVLUzJfS0RGX1RZUEVfQVJHT04ySUQsCiAgIExVS1MyX0tERl9UWVBF
X1BCS0RGMgogfTsKIHR5cGVkZWYgZW51bSBncnViX2x1a3MyX2tkZl90eXBlIGdydWJfbHVrczJf
a2RmX3R5cGVfdDsKQEAgLTE1OSw3ICsxNjAsNyBAQCBsdWtzMl9wYXJzZV9rZXlzbG90IChncnVi
X2x1a3MyX2tleXNsb3RfdCAqb3V0LCBjb25zdCBncnViX2pzb25fdCAqa2V5c2xvdCkKICAgICAg
IGdydWJfanNvbl9nZXRzdHJpbmcgKCZ0eXBlLCAma2RmLCAidHlwZSIpIHx8CiAgICAgICBncnVi
X2pzb25fZ2V0c3RyaW5nICgmb3V0LT5rZGYuc2FsdCwgJmtkZiwgInNhbHQiKSkKICAgICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiTWlzc2luZyBvciBpbnZhbGlk
IEtERiIpOwotICBlbHNlIGlmICghZ3J1Yl9zdHJjbXAgKHR5cGUsICJhcmdvbjJpIikgfHwgIWdy
dWJfc3RyY21wICh0eXBlLCAiYXJnb24yaWQiKSkKKyAgZWxzZSBpZiAoIWdydWJfc3RyY21wICh0
eXBlLCAiYXJnb24yaSIpKQogICAgIHsKICAgICAgIG91dC0+a2RmLnR5cGUgPSBMVUtTMl9LREZf
VFlQRV9BUkdPTjJJOwogICAgICAgaWYgKGdydWJfanNvbl9nZXRpbnQ2NCAoJm91dC0+a2RmLnUu
YXJnb24yaS50aW1lLCAma2RmLCAidGltZSIpIHx8CkBAIC0xNjcsNiArMTY4LDE0IEBAIGx1a3My
X3BhcnNlX2tleXNsb3QgKGdydWJfbHVrczJfa2V5c2xvdF90ICpvdXQsIGNvbnN0IGdydWJfanNv
bl90ICprZXlzbG90KQogCSAgZ3J1Yl9qc29uX2dldGludDY0ICgmb3V0LT5rZGYudS5hcmdvbjJp
LmNwdXMsICZrZGYsICJjcHVzIikpCiAJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9B
UkdVTUVOVCwgIk1pc3NpbmcgQXJnb24yaSBwYXJhbWV0ZXJzIik7CiAgICAgfQorICBlbHNlIGlm
ICghZ3J1Yl9zdHJjbXAgKHR5cGUsICJhcmdvbjJpZCIpKQorICAgIHsKKyAgICAgIG91dC0+a2Rm
LnR5cGUgPSBMVUtTMl9LREZfVFlQRV9BUkdPTjJJRDsKKyAgICAgIGlmIChncnViX2pzb25fZ2V0
aW50NjQgKCZvdXQtPmtkZi51LmFyZ29uMmkudGltZSwgJmtkZiwgInRpbWUiKSB8fAorCSAgZ3J1
Yl9qc29uX2dldGludDY0ICgmb3V0LT5rZGYudS5hcmdvbjJpLm1lbW9yeSwgJmtkZiwgIm1lbW9y
eSIpIHx8CisJICBncnViX2pzb25fZ2V0aW50NjQgKCZvdXQtPmtkZi51LmFyZ29uMmkuY3B1cywg
JmtkZiwgImNwdXMiKSkKKwlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5U
LCAiTWlzc2luZyBBcmdvbjJpZCBwYXJhbWV0ZXJzIik7CisgICAgfQogICBlbHNlIGlmICghZ3J1
Yl9zdHJjbXAgKHR5cGUsICJwYmtkZjIiKSkKICAgICB7CiAgICAgICBvdXQtPmtkZi50eXBlID0g
TFVLUzJfS0RGX1RZUEVfUEJLREYyOwpAQCAtNDQ0LDYgKzQ1Myw4IEBAIGx1a3MyX2RlY3J5cHRf
a2V5IChncnViX3VpbnQ4X3QgKm91dF9rZXksCiAgIGdydWJfdWludDhfdCBzYWx0W0dSVUJfQ1JZ
UFRPRElTS19NQVhfS0VZTEVOXTsKICAgZ3J1Yl91aW50OF90ICpzcGxpdF9rZXkgPSBOVUxMOwog
ICBpZHhfdCBzYWx0bGVuID0gc2l6ZW9mIChzYWx0KTsKKyAgaW50IHN1YmFsZ287CisgIHVuc2ln
bmVkIGxvbmcgcGFyYW1bNF07CiAgIGNoYXIgY2lwaGVyWzMyXSwgKnA7CiAgIGNvbnN0IGdjcnlf
bWRfc3BlY190ICpoYXNoOwogICBnY3J5X2Vycl9jb2RlX3QgZ2NyeV9yZXQ7CkBAIC00NjAsOCAr
NDcxLDI5IEBAIGx1a3MyX2RlY3J5cHRfa2V5IChncnViX3VpbnQ4X3QgKm91dF9rZXksCiAgIHN3
aXRjaCAoay0+a2RmLnR5cGUpCiAgICAgewogICAgICAgY2FzZSBMVUtTMl9LREZfVFlQRV9BUkdP
TjJJOgotCXJldCA9IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgIkFyZ29uMiBu
b3Qgc3VwcG9ydGVkIik7Ci0JZ290byBlcnI7CisgICAgICBjYXNlIExVS1MyX0tERl9UWVBFX0FS
R09OMklEOgorCWlmIChrLT5rZGYudHlwZSA9PSBMVUtTMl9LREZfVFlQRV9BUkdPTjJJKQorCSAg
c3ViYWxnbyA9IEdSVUJfR0NSWV9LREZfQVJHT04ySTsKKwllbHNlCisJICBzdWJhbGdvID0gR1JV
Ql9HQ1JZX0tERl9BUkdPTjJJRDsKKworCXBhcmFtWzBdID0gay0+YXJlYS5rZXlfc2l6ZTsKKwlw
YXJhbVsxXSA9IGstPmtkZi51LmFyZ29uMmkudGltZTsKKwlwYXJhbVsyXSA9IGstPmtkZi51LmFy
Z29uMmkubWVtb3J5OworCXBhcmFtWzNdID0gay0+a2RmLnUuYXJnb24yaS5jcHVzOworCisJZ2Ny
eV9yZXQgPSBncnViX2NyeXB0b19hcmdvbjIgKHN1YmFsZ28sIHBhcmFtLCA0LAorCQkJCSAgICAg
ICBwYXNzcGhyYXNlLCBwYXNzcGhyYXNlbGVuLAorCQkJCSAgICAgICBzYWx0LCBzYWx0bGVuLAor
CQkJCSAgICAgICBOVUxMLCAwLCBOVUxMLCAwLAorCQkJCSAgICAgICBrLT5hcmVhLmtleV9zaXpl
LCBhcmVhX2tleSk7CisJaWYgKGdjcnlfcmV0KQorCSAgeworCSAgICByZXQgPSBncnViX2NyeXB0
b19nY3J5X2Vycm9yIChnY3J5X3JldCk7CisJICAgIGdvdG8gZXJyOworCSAgfQorCisJYnJlYWs7
CiAgICAgICBjYXNlIExVS1MyX0tERl9UWVBFX1BCS0RGMjoKIAloYXNoID0gZ3J1Yl9jcnlwdG9f
bG9va3VwX21kX2J5X25hbWUgKGstPmtkZi51LnBia2RmMi5oYXNoKTsKIAlpZiAoIWhhc2gpCi0t
IAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
