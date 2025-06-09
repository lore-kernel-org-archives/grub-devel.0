Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3378C5B552
	for <grub-devel@archiver.kernel.org>; Mon,  9 Jun 2025 07:46:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOXDH-0003Am-C4; Mon, 09 Jun 2025 03:46:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uOXDE-0003AW-38
 for grub-devel@gnu.org; Mon, 09 Jun 2025 03:46:32 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uOXDC-0007FZ-BM
 for grub-devel@gnu.org; Mon, 09 Jun 2025 03:46:31 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-451d54214adso33221805e9.3
 for <grub-devel@gnu.org>; Mon, 09 Jun 2025 00:46:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1749455189; x=1750059989; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=u1z1vKFxgukB0WNuX2D1cVF/syytiIOKxoYXRCiyXaQ=;
 b=R01ExBY21SDXOP4DisqWlhKZzzGZyrcIvs9zrfNcfF9k/VKlWnFSyYKEGyw3+mJ7ci
 C72f2tEpU3weJ12jYxCQTYk2HNTkgEPfbZKo3o3gFC9t0iKudm0If+i86GTmetDReDYj
 G0xnZay7BMlpghPBy7KkC3yeNXz9vAFUISIo2eSYoOMtUbqNvEVxbx2y5VByKq5941fb
 a7q9wP4cKyRdy2VGB99VOx0vGjrc6tOYiGEd7oahA/ZXmCAt3zXjUdYn5dRduLnIXSL7
 TCMk+FVQt/C92m5foLNK0JwZEj5U5kjGKc3Y+X3yr4TpE0TpbfnGxcbGpfND2SVy67w7
 4Ulg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749455189; x=1750059989;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=u1z1vKFxgukB0WNuX2D1cVF/syytiIOKxoYXRCiyXaQ=;
 b=HFZRXav+QV52AidwIbvcgSS9n3rB4BRIS8ShaA1oSleDsdkBj7J08UM1h1mDHirN2P
 hMczpvM7wIuvB01SDbyVWbJJ6uQzjsbJN5I859ne9B2OFM5UqvoEoK43ZoqgCyFqPiIi
 H8D0YlqZ2iGBW/LLM8OCormPEZAlDCpE7ZrX/qQGPEK+VtJm8QEbyBaszGS5r8i3mHPN
 WLUNVEaSCs2nE1YMKNXSWBYrFHjXnnEUP534JQ0kNUV2WtSprU17p0ZLW6egEh83VmBm
 KmFb5AYMZGuN6J3aiuTiPnu8ohTNcAtPXFxsfF90pwvFxZmatsppOjmcYSrs4LSzLy0x
 Ig6Q==
X-Gm-Message-State: AOJu0YzNEh395mkd4mUEJXjekfRl7mZ9t0P08kupsu/uX8EUkYd8jphK
 iwRGvoDadAU/7a9xqgk0gNZ1t87j6kahc2Ke16ui5gz3eNnckP28vHhRbHiVXXbr0TDYGHo69RL
 kEuIL
X-Gm-Gg: ASbGncvFtruNVUvnPG6E1zqnfFJfWZV7xx2pxQOL+dCnJPpvjNwbkn5KLslTL38WgeD
 aWfJ1OKrz2KlGAUGGbTWsHr+hEpNVc5dD6z3klqlCtOIhtCl9cpkwqh8wlALV+43dKIZk6kvYBp
 lzuzHTesryGQgTILkidrNh8s7lgMa/CtBpxgWj3VUtmGbNnysm92pt/sXshRaee5s3mW4clxAdP
 6SnXqPG2+g3fRLTs9w+Yvc2tYA5BaS7tQgcFzXYsHfgeO2on76UL0zZROeW6FfkkhoPpxR65G85
 4Qcqw14looc/AuLdPMsCvsrpYH4HJua8Hj9+35HS2tbWeJBg3gJWBpNSYKg/Hc6+VtVyVn/8KNs
 8S45qSg==
X-Google-Smtp-Source: AGHT+IEm2LLz+gIzFscuvq2xp2/bIEGkGbC7w+eJ0vD9WX0GRcuHbGjhd2vdso2qo0O3CKAmSbdIvg==
X-Received: by 2002:a05:6000:288b:b0:3a3:652d:1638 with SMTP id
 ffacd0b85a97d-3a531cf3966mr9102562f8f.48.1749455188737; 
 Mon, 09 Jun 2025 00:46:28 -0700 (PDT)
Received: from localhost (111-240-133-122.dynamic-ip.hinet.net.
 [111.240.133.122]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-2360340f922sm48961415ad.194.2025.06.09.00.46.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Jun 2025 00:46:28 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 2/3] tpm2_key_protector: Dump the PCR bank for key unsealing
Date: Mon,  9 Jun 2025 15:46:19 +0800
Message-ID: <20250609074620.10129-3-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250609074620.10129-1-glin@suse.com>
References: <20250609074620.10129-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=glin@suse.com; helo=mail-wm1-x32f.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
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
bkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21v
ZHVsZS5jIHwgMTEgKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyks
IDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5
X3Byb3RlY3Rvci9tb2R1bGUuYyBiL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0
b3IvbW9kdWxlLmMKaW5kZXggODU3ZjM3NTNmLi4wMDQzZDhiZDcgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKKysrIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwpAQCAtMTYyLDYgKzE2Miw4IEBA
IHN0YXRpYyB0cG0yX3Byb3RlY3Rvcl9jb250ZXh0X3QgdHBtMl9wcm90ZWN0b3JfY3R4ID0gezB9
OwogCiBzdGF0aWMgZ3J1Yl9jb21tYW5kX3QgdHBtMl9kdW1wX3Bjcl9jbWQ7CiAKK3N0YXRpYyBU
UE1fQUxHX0lEX3QgdHBtMl9kdW1wX2Jhbms7CisKIHN0YXRpYyBncnViX2Vycl90CiB0cG0yX3By
b3RlY3Rvcl9zcmtfcmVhZF9maWxlIChjb25zdCBjaGFyICpmaWxlcGF0aCwgdm9pZCAqKmJ1ZmZl
ciwgZ3J1Yl9zaXplX3QgKmJ1ZmZlcl9zaXplKQogewpAQCAtNjU0LDYgKzY1Niw5IEBAIHRwbTJf
cHJvdGVjdG9yX3BvbGljeXBjciAoVFBNSV9TSF9BVVRIX1NFU1NJT05fdCBzZXNzaW9uLCBzdHJ1
Y3QgZ3J1Yl90cG0yX2J1ZmZlCiAgIGlmIChjbWRfYnVmLT5lcnJvciAhPSAwKQogICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJmYWlsZWQgdG8gdW5tYXJzaGFs
IGNvbW1hbmRQb2xpY3kgZm9yIFRQTTJfUG9saWN5UENSIik7CiAKKyAgLyogUmVjb3JkIHRoZSBj
aG9zZW4gUENSIGJhbmsgKi8KKyAgdHBtMl9kdW1wX2JhbmsgPSBwY3Jfc2VsLnBjclNlbGVjdGlv
bnNbMF0uaGFzaDsKKwogICByYyA9IGdydWJfdHBtMl9wb2xpY3lwY3IgKHNlc3Npb24sIE5VTEws
ICZwY3JfZGlnZXN0LCAmcGNyX3NlbCwgTlVMTCk7CiAgIGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VT
UykKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgImZhaWxlZCB0
byBzdWJtaXQgUENSIHBvbGljeSAoVFBNMl9Qb2xpY3lQQ1I6IDB4JXgpIiwgcmMpOwpAQCAtMTA5
MSw3ICsxMDk2LDcgQEAgdHBtMl9wcm90ZWN0b3Jfa2V5X2Zyb21fYnVmZmVyIChjb25zdCB0cG0y
X3Byb3RlY3Rvcl9jb250ZXh0X3QgKmN0eCwKICAgaWYgKGR1bXBfcGNyID09IHRydWUpCiAgICAg
ewogICAgICAgZ3J1Yl9wcmludGYgKCJQQ1IgTWlzbWF0Y2ghIENoZWNrIGZpcm13YXJlIGFuZCBi
b290bG9hZGVyIGJlZm9yZSB0eXBpbmcgcGFzc3BocmFzZSFcbiIpOwotICAgICAgdHBtMl9wcm90
ZWN0b3JfZHVtcF9wY3IgKGN0eC0+YmFuayk7CisgICAgICB0cG0yX3Byb3RlY3Rvcl9kdW1wX3Bj
ciAodHBtMl9kdW1wX2JhbmspOwogICAgIH0KIAogIGV4aXQyOgpAQCAtMTE1MSw3ICsxMTU2LDcg
QEAgdHBtMl9wcm90ZWN0b3JfbG9hZF9wZXJzaXN0ZW50IChjb25zdCB0cG0yX3Byb3RlY3Rvcl9j
b250ZXh0X3QgKmN0eCwgVFBNX0hBTkRMRV8KICAgaWYgKGR1bXBfcGNyID09IHRydWUpCiAgICAg
ewogICAgICAgZ3J1Yl9wcmludGYgKCJQQ1IgTWlzbWF0Y2ghIENoZWNrIGZpcm13YXJlIGFuZCBi
b290bG9hZGVyIGJlZm9yZSB0eXBpbmcgcGFzc3BocmFzZSFcbiIpOwotICAgICAgdHBtMl9wcm90
ZWN0b3JfZHVtcF9wY3IgKGN0eC0+YmFuayk7CisgICAgICB0cG0yX3Byb3RlY3Rvcl9kdW1wX3Bj
ciAodHBtMl9kdW1wX2JhbmspOwogICAgIH0KIAogIGV4aXQ6CkBAIC0xMjczLDYgKzEyNzgsOCBA
QCB0cG0yX3Byb3RlY3Rvcl9jaGVja19hcmdzICh0cG0yX3Byb3RlY3Rvcl9jb250ZXh0X3QgKmN0
eCkKICAgaWYgKGN0eC0+YmFuayA9PSBUUE1fQUxHX0VSUk9SKQogICAgIGN0eC0+YmFuayA9IFRQ
TV9BTEdfU0hBMjU2OwogCisgIHRwbTJfZHVtcF9iYW5rID0gY3R4LT5iYW5rOworCiAgIGlmIChj
dHgtPnBjcl9jb3VudCA9PSAwKQogICAgIHsKICAgICAgIGN0eC0+cGNyc1swXSA9IDc7Ci0tIAoy
LjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
