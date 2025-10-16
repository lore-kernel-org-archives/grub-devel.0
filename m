Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C85BFCCD195
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:53:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hr5-0006U1-9v; Thu, 16 Oct 2025 02:52:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqs-0006Oc-LP
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:43 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqq-0007GH-0j
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:42 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-471076f819bso2942765e9.3
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597556; x=1761202356; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5EyP/rBLy5h3xUI0oEO7kE8OHrxSPzPtQD7XRpBrZSE=;
 b=UR/Pxv0cescsA+1Sjef9WrVjwX8nd3KueYNUT0fTJLtrwirx/Mech5qDkEY8b158NK
 gcqMcMq976FZGLfAMjWa6Aoy5leD9eBNBxB7gf+r/Cfr0A/sXUxfbn51NITOECWgqhp0
 km59UqFEVaASy4nM/xKGazBS2Bgsjuy8qr8tILIuPbRev8bP8QozwqDIBtMEb7q7h1ng
 nhBr8Aifh3bN/lJNTZWyNgxPmTLmhgf5+80DvexiGX+MZaPvEsYhjnboUu4CNCOpyY7J
 NKHuTxG06gkEov7aQEGongPpw9pGzTbxyrOm3rl3A1yx6iKEqwFtzkvp+XIwjQTbNOjp
 gdcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597556; x=1761202356;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5EyP/rBLy5h3xUI0oEO7kE8OHrxSPzPtQD7XRpBrZSE=;
 b=hw2UkDy5GwqUjCxT8APlJdmBxht5L0SjHXZbLPS2aYTNy0LVY63mUu2LNmrbMz4mBK
 RPD8n6h1HGrFE1/7lfyboc2SLQf2CzygdokT73bIKf1FvvDvZ9D61H4AtEppzY0GGnV3
 wWggtgo0VmI0lui6XA5BbtIxW51ulQhDpW/jsBlh6eDO2hWmlHD5jExIINv5vbFC8ax8
 usAbiZr3m6Q6K/O87CIVSixn5YYfSJiDpYxvpgRI/erK/uLv3nsO65phyUCSswKbVtiX
 P4RzhkX0vgMwjIUKuDU1LsPXuuDp09a7LKl0ZlupH+X7nliXbXjoAmgY+UoiMSA+YudS
 +Biw==
X-Gm-Message-State: AOJu0Yw9crPWAvIpffiS/vEGLRV+k32o+2Hg4f34njd+SdhF09j07qdv
 kwURjJjI6nsk3bWAdcrHuEMxZDsbxja6A3yFRXQTioP+kDyu9Yh4rV7wOe6iznkBA9YoC4M6eV3
 +Ve0D
X-Gm-Gg: ASbGncv6V9GyASpFz5RFTAv8+/NRKNpDRdr82Wi759qgcO2RZ7JCKSa73cKbmce9YQi
 m2Tz4Gcj3ze4G79TFmiia1Px7X+N9WNWXQ1uvSRpmJtvAfCzbwIyhezy93yzkc7exmnLxCDVv8t
 Otpc9fMpehR0Rw6fQMG0npwEbHC/hX3eXOkjo6JGilg6ztyrwdDEFt8p/zgyrQRSc6vrCVgWz9T
 PjM/9Gc7yuznJBfOo1gLtKvX+sA4/9or6uM1g5V9xY4HLLbsolGK5b6Um64/BNHJFZPDmjRsb55
 xKqSVpq7JMszaApfuKErG8FiIi8Ds4NfHbnmzFzLveXo9lzk+wd8TXXe0UfeacBAHq9cqRJAcFt
 aTSwG82NMCbrfG5NP6JW2jBwvzBo4yUmYrDlQty3BSn/rO2dLSI6DlWPBjm/uy3yC/grHC3h8Ep
 qSiCuo0sUa6jB+9n+l8fmDnKjSyzyjIxLH783hKaSqz5HiPzB7GYGVirRScJwR7zl9XDWl77I/k
 fhm9Vqlx9uYQlmRhQ==
X-Google-Smtp-Source: AGHT+IH556ehzshnXpOlXO7PDHgWWhgCwx5E+P3LAUzm8rg5UKl8Vm+QEvYqDIJDVl1a+S85JA0kLg==
X-Received: by 2002:a05:6000:1787:b0:425:75a0:36e2 with SMTP id
 ffacd0b85a97d-42666ab1aabmr16227024f8f.7.1760597556334; 
 Wed, 15 Oct 2025 23:52:36 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29099aba99asm17929575ad.87.2025.10.15.23.52.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:35 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 12/12] btrfs: update doc link for bootloader support
Date: Thu, 16 Oct 2025 14:51:57 +0800
Message-ID: <20251016065157.370313-13-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=mchang@suse.com; helo=mail-wm1-x331.google.com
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

VGhlIG9sZCB3aWtpIGxpbmsgaXMgb2Jzb2xldGUgYW5kIG5vIGxvbmdlciB1cGRhdGVkLCBjaGFu
Z2UgaXQgdG8gdGhlCmN1cnJlbnQgZG9jdW1lbnRhdGlvbi4KClNpZ25lZC1vZmYtYnk6IE1pY2hh
ZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21w
YTEzQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgfCAzICsrLQogMSBmaWxlIGNoYW5n
ZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9mcy9idHJmcy5jIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKaW5kZXggZmE1ZDg2MGViLi44OTI5
MzIwYTMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9idHJmcy5jCisrKyBiL2dydWItY29yZS9m
cy9idHJmcy5jCkBAIC0yMzM0LDcgKzIzMzQsOCBAQCBzdHJ1Y3QgZW1iZWRfcmVnaW9uIHsKIH07
CiAKIC8qCi0gKiBodHRwczovL2J0cmZzLndpa2kua2VybmVsLm9yZy9pbmRleC5waHAvTWFucGFn
ZS9idHJmcyg1KSNCT09UTE9BREVSX1NVUFBPUlQKKyAqIGh0dHBzOi8vYnRyZnMucmVhZHRoZWRv
Y3MuaW8vZW4vbGF0ZXN0L2J0cmZzLW1hbjUuaHRtbCNtYW4tYnRyZnM1LWJvb3Rsb2FkZXItc3Vw
cG9ydAorICogb3IgaW52b2tlICJtYW4gNSBidHJmcyIgYW5kIHZpc2l0IHRoZSAiYm9vdGxvYWRl
ciBzdXBwb3J0IiBzdWJzZWN0aW9uLgogICogVGhlIGZpcnN0IDEgTWlCIG9uIGVhY2ggZGV2aWNl
IGlzIHVudXNlZCB3aXRoIHRoZSBleGNlcHRpb24gb2YgcHJpbWFyeQogICogc3VwZXJibG9jayB0
aGF0IGlzIG9uIHRoZSBvZmZzZXQgNjQgS2lCIGFuZCBzcGFucyA0IEtpQi4KICAqCi0tIAoyLjUx
LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
