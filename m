Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34069CCD195
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:52:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hqe-0006G1-Le; Thu, 16 Oct 2025 02:52:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqX-0006EP-Me
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:24 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqV-0007EJ-0q
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:20 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4060b4b1200so306164f8f.3
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597537; x=1761202337; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AKduFBS3NZPoj1Ff7Opn9l5IKkHAOUXQZPAQ5CAAGYk=;
 b=TJmAXiLr4HpCJh0/702gLEJSxfRdvL8skNsk1BNfyUATC2iHp3+yXG2ibrKiAf15fk
 o2dlc7uov3ahW/ewBxbBs52EbAEp1RMhJynHzMKBFZvU40QfvY7hSkTggXlmJRnghhoI
 cNPNUcoiM0JZzIFsLGufJbaklRUM4HqScoRDnRe3RLqJxGCI9YKWBbrfkvMG+UpXWkEO
 /Agn48iJGHSStM16BKVgP0F4P/pNthvzL9QI1/gyEs9NQCMXaDjBFO0bgAmMMvfxNc26
 g2e1luAWdAVZD4bC6O3NvxPALhP6EpvZ64LZgwbNyK2fWXKWtNw7Vc0cHC+tSbA/a95U
 DoXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597537; x=1761202337;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=AKduFBS3NZPoj1Ff7Opn9l5IKkHAOUXQZPAQ5CAAGYk=;
 b=DkCwPKThFHptuad+3I2KACx5+gL8oPA2wS7tK6viiQa886Wd0F3V4+Hm2yLNG1u0oy
 dDjg2ud4Yz805Ma0H/xbVt0hBKATjBaPmJ1wHluHcHi7A6TFfHazvOUV+E1UQznKpvbe
 xzyJU1zzCiwJx9OcrTVYe46IHsWqBTE7JA9QkIdQo6MJEWBlO16nltW4gLmXzc86zlaH
 ewoUFV+pDQn3CSt+q90RWrvmrJrl1a57PWMKitCSorh4ChJjqkF242exHs/pFNChefyl
 INrcGXM7rvlJSe76LPUQ8skHYWypkBQkj4dd/DwSjDbGKhbEGv44d3f27idCLjckvXFD
 mjNA==
X-Gm-Message-State: AOJu0YxwRmmo6n0Zc5WgMLy8+wvSlfWidJ6EKpzTHhfHL1u3Kb5bJSpB
 gQX8DLguOUpA2lDum8Pz+hhcuruV/A8OW1tZ5Z7ccvy0kAmoLnfR2zNlCkVz1KXFFFxk9zIiw2Z
 8q15N
X-Gm-Gg: ASbGncvhqtsLY4mr0hNqYiTT94zF8EqDVINEjruERgZMgETFwbQxDHvZ47TKyi9LZPO
 a0KEK6HriU0OUF1Lhp9ysFE7GuwSI8avnfusonomzTSPkuZwjiFpl280LV/3z4wtUQTTl0DmcKB
 m9I9CIs7t9XPYCHUVQka1l1mvQKbLeoQK0nZNN/og5eD2HRR/VHKvLHxVhIhrPQgtvHbH3pxovK
 kOYXaZhaKALsXt9Oquby94PchHpJCeWLcRsBM2JzKPhM4/sEVSp7UHxt5QYSCVhXvNCv1k1ve1S
 GTZ6F8b4JiiBfm+orEV4/J8LGuOHEiaGsiISxm7GRl5qJX6EYGElfSNjM6e/m7AOqV4+5mTNvOC
 humA8ZEgt3RZ+zDGDDyap6zzlUq2Rf13NyKWhVRtIKoXX2Zx6uqNNdE+jTU/P72prVo08O8uBll
 naFO0HrbvzbEGnPslRjG9KM4aShZjeBVS4LywbeUKWnpLkRE+EP3axz/ZffPZ5webszxe8GrVOb
 8mN65w=
X-Google-Smtp-Source: AGHT+IEPGYcNf4QrbqwBFUXoYuHRKxTMXGfgZ/0FKpGz+xsEoXVT6T8grzLuPbZIlM5F0MB+FO0fkw==
X-Received: by 2002:a5d:5f90:0:b0:426:ff7c:86d3 with SMTP id
 ffacd0b85a97d-426ff7c88e2mr765650f8f.13.1760597536606; 
 Wed, 15 Oct 2025 23:52:16 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7992b065a5fsm21082899b3a.7.2025.10.15.23.52.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:16 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 05/12] util/grub-editenv: add fs_envblk write helper
Date: Thu, 16 Oct 2025 14:51:50 +0800
Message-ID: <20251016065157.370313-6-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42e.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBhZGRzIHRoZSBmdW5jdGlvbiBmc19lbnZibGtfd3JpdGUgdG8gdXBkYXRlIHRo
ZSByZXNlcnZlZAplbnZpcm9ubWVudCBibG9jayBvbiBkaXNrLiBUaGUgaGVscGVyIHRha2VzIGFu
IGluIG1lbW9yeSBlbnZibGsgYnVmZmVyCmFuZCB3cml0ZXMgaXQgYmFjayB0byB0aGUgZGV2aWNl
IGF0IHRoZSBsb2NhdGlvbiBkZWZpbmVkIGJ5IHRoZQpmc19lbnZibGsgc3BlY2lmaWNhdGlvbi4g
SXQgcGVyZm9ybXMgc2l6ZSBjaGVja3MgYW5kIHVzZXMgZmlsZSBzeW5jIHRvCmVuc3VyZSB0aGF0
IHRoZSB1cGRhdGVkIGRhdGEgaXMgZmx1c2hlZC4KClRoZSBoZWxwZXIgaXMgYWxzbyBhZGRlZCBp
bnRvIHRoZSBmc19lbnZibGsgb3BzIHRhYmxlLCB0b2dldGhlciB3aXRoIHRoZQpvcGVuIGhlbHBl
ciBmcm9tIHRoZSBwcmV2aW91cyBwYXRjaC4gV2l0aCB0aGlzIGNoYW5nZSB0aGUgYmFzaWMgaW5w
dXQKYW5kIG91dHB1dCBwYXRoIGZvciBhbiBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayBpcyBj
b21wbGV0ZS4gVGhlCmNob2ljZSBvZiB3aGljaCB2YXJpYWJsZXMgc2hvdWxkIGJlIHdyaXR0ZW4g
ZXh0ZXJuYWxseSB3aWxsIGJlIGhhbmRsZWQKYnkgbGF0ZXIgcGF0Y2hlcy4KClNpZ25lZC1vZmYt
Ynk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwgR29t
cGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5p
c2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+Ci0tLQogdXRpbC9ncnViLWVkaXRlbnYuYyB8IDM4ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMzcgaW5zZXJ0aW9ucygr
KSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGls
L2dydWItZWRpdGVudi5jCmluZGV4IGJhNzc3NjRlNy4uYzg4OTczY2Y4IDEwMDY0NAotLS0gYS91
dGlsL2dydWItZWRpdGVudi5jCisrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKQEAgLTEyOSw5ICsx
MjksMTEgQEAgc3RydWN0IGZzX2VudmJsa19zcGVjIHsKIHR5cGVkZWYgc3RydWN0IGZzX2VudmJs
a19zcGVjIGZzX2VudmJsa19zcGVjX3Q7CiAKIHN0YXRpYyBncnViX2VudmJsa190IGZzX2VudmJs
a19vcGVuIChncnViX2VudmJsa190IGVudmJsayk7CitzdGF0aWMgdm9pZCBmc19lbnZibGtfd3Jp
dGUgKGdydWJfZW52YmxrX3QgZW52YmxrKTsKIAogc3RydWN0IGZzX2VudmJsa19vcHMgewogICBn
cnViX2VudmJsa190ICgqb3BlbikgKGdydWJfZW52YmxrX3QpOworICB2b2lkICgqd3JpdGUpIChn
cnViX2VudmJsa190KTsKIH07CiB0eXBlZGVmIHN0cnVjdCBmc19lbnZibGtfb3BzIGZzX2VudmJs
a19vcHNfdDsKIApAQCAtMTQzLDcgKzE0NSw4IEBAIHN0cnVjdCBmc19lbnZibGsgewogdHlwZWRl
ZiBzdHJ1Y3QgZnNfZW52YmxrICpmc19lbnZibGtfdDsKIAogc3RhdGljIGZzX2VudmJsa19vcHNf
dCBmc19lbnZibGtfb3BzID0gewotICAub3BlbiA9IGZzX2VudmJsa19vcGVuCisgIC5vcGVuID0g
ZnNfZW52YmxrX29wZW4sCisgIC53cml0ZSA9IGZzX2VudmJsa193cml0ZQogfTsKIAogLyoKQEAg
LTM4Miw2ICszODUsMzkgQEAgd3JpdGVfZW52YmxrIChjb25zdCBjaGFyICpuYW1lLCBncnViX2Vu
dmJsa190IGVudmJsaykKICAgZmNsb3NlIChmcCk7CiB9CiAKK3N0YXRpYyB2b2lkCitmc19lbnZi
bGtfd3JpdGUgKGdydWJfZW52YmxrX3QgZW52YmxrKQoreworICBGSUxFICpmcDsKKyAgY29uc3Qg
Y2hhciAqZGV2aWNlOworICBvZmZfdCBvZmZzZXQ7CisgIHNpemVfdCBzaXplOworCisgIGlmIChl
bnZibGsgPT0gTlVMTCkKKyAgICByZXR1cm47CisKKyAgZGV2aWNlID0gZnNfZW52YmxrLT5kZXY7
CisgIG9mZnNldCA9IGZzX2VudmJsay0+c3BlYy0+b2Zmc2V0OworICBzaXplID0gZnNfZW52Ymxr
LT5zcGVjLT5zaXplOworCisgIGlmIChncnViX2VudmJsa19zaXplIChlbnZibGspID4gc2l6ZSkK
KyAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBzbWFs
bCIpKTsKKworICBmcCA9IGdydWJfdXRpbF9mb3BlbiAoZGV2aWNlLCAicitiIik7CisKKyAgaWYg
KGZwID09IE5VTEwpCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgb3BlbiBgJXMnOiAl
cyIpLCBkZXZpY2UsIHN0cmVycm9yIChlcnJubykpOworCisgIGlmIChmc2VlayAoZnAsIG9mZnNl
dCwgU0VFS19TRVQpIDwgMCkKKyAgICBncnViX3V0aWxfZXJyb3IgKF8oImNhbm5vdCBzZWVrIGAl
cyc6ICVzIiksIGRldmljZSwgc3RyZXJyb3IgKGVycm5vKSk7CisKKyAgaWYgKGZ3cml0ZSAoZ3J1
Yl9lbnZibGtfYnVmZmVyIChlbnZibGspLCAxLCBncnViX2VudmJsa19zaXplIChlbnZibGspLCBm
cCkgIT0gZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSkKKyAgICBncnViX3V0aWxfZXJyb3IgKF8o
ImNhbm5vdCB3cml0ZSB0byBgJXMnOiAlcyIpLCBkZXZpY2UsIHN0cmVycm9yIChlcnJubykpOwor
CisgIGdydWJfdXRpbF9maWxlX3N5bmMgKGZwKTsKKyAgZmNsb3NlIChmcCk7Cit9CisKIHN0YXRp
YyB2b2lkCiBzZXRfdmFyaWFibGVzIChjb25zdCBjaGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAq
YXJndltdKQogewotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
