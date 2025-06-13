Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 31839C71135
	for <grub-devel@archiver.kernel.org>; Fri, 13 Jun 2025 07:03:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPyRL-0004SB-9z; Fri, 13 Jun 2025 03:03:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uPyRG-0004RV-P6
 for grub-devel@gnu.org; Fri, 13 Jun 2025 03:02:59 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uPyRA-0000XN-6e
 for grub-devel@gnu.org; Fri, 13 Jun 2025 03:02:57 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3a522224582so1004131f8f.3
 for <grub-devel@gnu.org>; Fri, 13 Jun 2025 00:02:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1749798170; x=1750402970; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=oErKwZAV/+hC7MKB9DXIMoULNUdV/pHpL33wrMbg0ew=;
 b=ZTo0e/LM8x5m80b3SvENGOCtwNHoFDkFbyVs/tkPQsRCEZflsXSxTSdHzMSIubAnUA
 rbhA9HVz/FT+Yd2FU8edTl7OX1SxhHGokK//xrEC6UJcrk7JIXJSxZuWBNXwiXOySGJ6
 TitteVxQfZqhpJYHsZwJ1wJaJY2SmlLLraucoqAdneRfLs6N1gJp6KtSBJGZ0kpSA+Df
 vdaSuNuVhIo/0Pyh827NAAuJTYImWo7d1rQefN+TVLg4hUIHA7QPTS1YluerYAupjym7
 fEsCAbZtrUfFpvqBGbk7FZ6ZAe4CfreJxOiwsbeOvncVcGaiLblpiq88VlquuLLBiiqX
 WwbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749798170; x=1750402970;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=oErKwZAV/+hC7MKB9DXIMoULNUdV/pHpL33wrMbg0ew=;
 b=deLZk0A8PFypQSlT0Z2jvW41/u88JQoXu7C0T01ix+p32+hE03lYE6j/IlRZVYPGRH
 afTtZxykTadj5pwp/w9yKpkh3HMivhO3mNT7jv1X2a7EwQvcsk7nWsKgfA89P8obcU+b
 HNCRT+0YVlN1ELYUv1s7ubGT49Hn+vbA0BQSaUNbe9hmcP+SUH40HrP/8aKrVGL7wLJG
 CqWVf4sMJEz7IEEHdPvVgWObqC+ctzWeTguD9EwdM+yAcggTgsnX+i+HpOlutTmZWq8g
 i/Dq4TtVUftdAt4igS8/cpIRsrhOyvKG+apAL94RZrlmRKsd+aQErJTUJHTTRYO+LK4K
 w3dg==
X-Gm-Message-State: AOJu0YwvCrK7vDvySUOursCmBkPyLrdMEY020u6eFvQErNjo6XuXEHrj
 0X91vu/L+cIv3mNmQF0/AozUziROu5wJ8arM2sgV2U7SgMN6amTtF5JtouNv8yZY8y7UpeqopVt
 nSDuj
X-Gm-Gg: ASbGncvXU4IDTHy5cGzrCCCPrKyPt/iTV0GEAj8TO5eLuemrDUE6WwLnxSdEa7PB/rN
 rUEU2XRkurPKfTYtZIVKIwCOe8sYjOq1/Z9crDqVJNcoy8sDN3VfLBnRB0PgEHwiAm1HsNTs1dX
 GBqoqLDYGHK+862OVwTJ5kEdY1WIgH7hLAx1+JhsxYxqpoDQYNxKugrJ8QG3DlKacrL0Ngeuazn
 DiJsUHoLkYpG7hniaEd7WtY3MUnrnAnvL0qRq22QLWf/+bZ5qkzDlXRSbcPQWnDE6ELrBSfy4/v
 8WRDjYsvhqd72OVrYsgFWLeaVpEpH5n54820ELhWcm2WziznaLEGATLc1E0SC/Bl+3Nz1kObt4l
 vrCLkEw+kO+kqzrAi
X-Google-Smtp-Source: AGHT+IEOCEFk7cdDegLJuZES9Kam5todD50cRBQHI9Rl8rwslF389IKcDKx8jNv4maVO0OwL8jvywA==
X-Received: by 2002:a05:6000:24c7:b0:3a5:26eb:b4af with SMTP id
 ffacd0b85a97d-3a5686fc03dmr1605450f8f.18.1749798170508; 
 Fri, 13 Jun 2025 00:02:50 -0700 (PDT)
Received: from localhost (111-240-133-220.dynamic-ip.hinet.net.
 [111.240.133.220]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-74890006059sm921558b3a.55.2025.06.13.00.02.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Jun 2025 00:02:50 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 2/3] tpm2_key_protector: Dump the PCR bank for key unsealing
Date: Fri, 13 Jun 2025 15:02:34 +0800
Message-ID: <20250613070235.25749-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250613070235.25749-1-glin@suse.com>
References: <20250613070235.25749-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=glin@suse.com; helo=mail-wr1-x429.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQgc3RvcmVzIHRoZSBQQ1Igc2VsZWN0aW9uIGluIHRoZSBw
YXJhbWV0ZXJzCmZvciAnVFBNMl9Qb2xpY3lQQ1InIGFuZCBpdCBhbHJlYWR5IGNvbnRhaW5zIHRo
ZSBzZWxlY3RlZCBQQ1IgYmFuay4KQ3VycmVudGx5LCAidHBtMl9rZXlfcHJvdGVjdG9yIiBkdW1w
ZWQgdGhlIFBDUiBiYW5rIHNwZWNpZmllZCBieSB0aGUKJy0tYmFuaycgb3B0aW9uLCBhbmQgaXQg
bWF5IG5vdCBiZSB0aGUgUENSIGJhbmsgZm9yIGtleSB1bnNlYWxpbmcuCgpUbyBkdW1wIHRoZSBy
ZWFsIFBDUiBiYW5rIGZvciBrZXkgdW5zZWFsaW5nLCB0aGlzIGNvbW1pdCByZWNvcmRzIHRoZSBQ
Q1IKYmFuayB1c2VkIGJ5ICdUUE0yX1BvbGljeVBDUicgYW5kIGR1bXBzIFBDUiB2YWx1ZXMgZnJv
bSB0aGF0IGJhbmsgd2hlbgpuZWNlc3NhcnkuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJt
LmNvbT4KUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJt
LmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5j
IHwgMTEgKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDIgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3Rl
Y3Rvci9tb2R1bGUuYyBiL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9k
dWxlLmMKaW5kZXggODU3ZjM3NTNmLi4wMDQzZDhiZDcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9j
b21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwpAQCAtMTYyLDYgKzE2Miw4IEBAIHN0YXRp
YyB0cG0yX3Byb3RlY3Rvcl9jb250ZXh0X3QgdHBtMl9wcm90ZWN0b3JfY3R4ID0gezB9OwogCiBz
dGF0aWMgZ3J1Yl9jb21tYW5kX3QgdHBtMl9kdW1wX3Bjcl9jbWQ7CiAKK3N0YXRpYyBUUE1fQUxH
X0lEX3QgdHBtMl9kdW1wX2Jhbms7CisKIHN0YXRpYyBncnViX2Vycl90CiB0cG0yX3Byb3RlY3Rv
cl9zcmtfcmVhZF9maWxlIChjb25zdCBjaGFyICpmaWxlcGF0aCwgdm9pZCAqKmJ1ZmZlciwgZ3J1
Yl9zaXplX3QgKmJ1ZmZlcl9zaXplKQogewpAQCAtNjU0LDYgKzY1Niw5IEBAIHRwbTJfcHJvdGVj
dG9yX3BvbGljeXBjciAoVFBNSV9TSF9BVVRIX1NFU1NJT05fdCBzZXNzaW9uLCBzdHJ1Y3QgZ3J1
Yl90cG0yX2J1ZmZlCiAgIGlmIChjbWRfYnVmLT5lcnJvciAhPSAwKQogICAgIHJldHVybiBncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJmYWlsZWQgdG8gdW5tYXJzaGFsIGNvbW1h
bmRQb2xpY3kgZm9yIFRQTTJfUG9saWN5UENSIik7CiAKKyAgLyogUmVjb3JkIHRoZSBjaG9zZW4g
UENSIGJhbmsgKi8KKyAgdHBtMl9kdW1wX2JhbmsgPSBwY3Jfc2VsLnBjclNlbGVjdGlvbnNbMF0u
aGFzaDsKKwogICByYyA9IGdydWJfdHBtMl9wb2xpY3lwY3IgKHNlc3Npb24sIE5VTEwsICZwY3Jf
ZGlnZXN0LCAmcGNyX3NlbCwgTlVMTCk7CiAgIGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKICAg
ICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgImZhaWxlZCB0byBzdWJt
aXQgUENSIHBvbGljeSAoVFBNMl9Qb2xpY3lQQ1I6IDB4JXgpIiwgcmMpOwpAQCAtMTA5MSw3ICsx
MDk2LDcgQEAgdHBtMl9wcm90ZWN0b3Jfa2V5X2Zyb21fYnVmZmVyIChjb25zdCB0cG0yX3Byb3Rl
Y3Rvcl9jb250ZXh0X3QgKmN0eCwKICAgaWYgKGR1bXBfcGNyID09IHRydWUpCiAgICAgewogICAg
ICAgZ3J1Yl9wcmludGYgKCJQQ1IgTWlzbWF0Y2ghIENoZWNrIGZpcm13YXJlIGFuZCBib290bG9h
ZGVyIGJlZm9yZSB0eXBpbmcgcGFzc3BocmFzZSFcbiIpOwotICAgICAgdHBtMl9wcm90ZWN0b3Jf
ZHVtcF9wY3IgKGN0eC0+YmFuayk7CisgICAgICB0cG0yX3Byb3RlY3Rvcl9kdW1wX3BjciAodHBt
Ml9kdW1wX2JhbmspOwogICAgIH0KIAogIGV4aXQyOgpAQCAtMTE1MSw3ICsxMTU2LDcgQEAgdHBt
Ml9wcm90ZWN0b3JfbG9hZF9wZXJzaXN0ZW50IChjb25zdCB0cG0yX3Byb3RlY3Rvcl9jb250ZXh0
X3QgKmN0eCwgVFBNX0hBTkRMRV8KICAgaWYgKGR1bXBfcGNyID09IHRydWUpCiAgICAgewogICAg
ICAgZ3J1Yl9wcmludGYgKCJQQ1IgTWlzbWF0Y2ghIENoZWNrIGZpcm13YXJlIGFuZCBib290bG9h
ZGVyIGJlZm9yZSB0eXBpbmcgcGFzc3BocmFzZSFcbiIpOwotICAgICAgdHBtMl9wcm90ZWN0b3Jf
ZHVtcF9wY3IgKGN0eC0+YmFuayk7CisgICAgICB0cG0yX3Byb3RlY3Rvcl9kdW1wX3BjciAodHBt
Ml9kdW1wX2JhbmspOwogICAgIH0KIAogIGV4aXQ6CkBAIC0xMjczLDYgKzEyNzgsOCBAQCB0cG0y
X3Byb3RlY3Rvcl9jaGVja19hcmdzICh0cG0yX3Byb3RlY3Rvcl9jb250ZXh0X3QgKmN0eCkKICAg
aWYgKGN0eC0+YmFuayA9PSBUUE1fQUxHX0VSUk9SKQogICAgIGN0eC0+YmFuayA9IFRQTV9BTEdf
U0hBMjU2OwogCisgIHRwbTJfZHVtcF9iYW5rID0gY3R4LT5iYW5rOworCiAgIGlmIChjdHgtPnBj
cl9jb3VudCA9PSAwKQogICAgIHsKICAgICAgIGN0eC0+cGNyc1swXSA9IDc7Ci0tIAoyLjQzLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
