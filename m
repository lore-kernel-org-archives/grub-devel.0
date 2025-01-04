Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7E89E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 20:17:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUAaC-0001No-1v; Sat, 04 Jan 2025 15:17:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAaB-0001NN-0L
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:17:15 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAa9-00009c-4E
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:17:14 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-43624b2d453so136471175e9.2
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 12:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736021831; x=1736626631; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ZgoFGwjLrUjaffWXYSXXzqvHkKGiZpmYZi9MRf5RJ0o=;
 b=YwMEmJBdq2nr5U2SMydXLXCe6DTa0OWDE0L/RZGT9mRXAhVxC82RJLvJHYnSyYUrRJ
 7klPn3jFF6RfZf55H5d12fOWtrFL5osLBz4mpLqh9ObmJdwGTNy1PsGMwQgihnK3IXB3
 e/T+p8xElPXMaUuctLqTKz8DYW7yV9RJ95l/l3f2TM8F2uDTaBBSeQapD6YmrEMOs3vy
 9owhyrBT5UOWMY+Xf32cGH1mCCfbxSngCU3Nc+KLSSIR93jqb9xoRTGgMdmA3lCOxARt
 d65bhBPfUCzjnCdjwkTcIcjO1qt4YQMcF4g3cA5HWkUeTmpk8CXMxH2VYQwAcQic2eaN
 gb4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736021831; x=1736626631;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ZgoFGwjLrUjaffWXYSXXzqvHkKGiZpmYZi9MRf5RJ0o=;
 b=tFT/V59HRY/fmBvsxnZbMfyupzdUoJcLEinyzqGxxVI5CSzH9d0afcNFQc+cwE0BsI
 hSbYrIUNFnWBzUb3LRifG1kpHuwFQKsYPmPZ8QmZJtTiHVTrSBD0NBYeqVRQ8fnibsMS
 kurYmrNeIwlUPML2UVbFD3puiAbVnEDJz774JhLWgJxloASMWqgD+ui4Cjqzvlq5oswv
 2TOIMjcp+3efZmhG3QHOdNTrBMvnkzZ0M3gOq6aHwUhj1vQPwCkuRiCpanMU/lUPR/1m
 uhtCt5nyjrO8vTUMPLVoWbYVs/HjDFAuWQbgji9A7QBHzrAjbaYUso43CCNBuNSIScIu
 +Obw==
X-Forwarded-Encrypted: i=1;
 AJvYcCV2K4gs5bXZaMMSaAuBl2dOTXojfjB5mI2VG/cCDJziW7Hu1FxDv57ivu7zog+Ra/1qT+wExEys8Oh+@gnu.org
X-Gm-Message-State: AOJu0Yzbm86C4IDGND/zI0eazPFGiOo3apvhf5SzyJRwFUf/D/Elszvx
 Dzg69lGSrZYiZkr67GmspNhY8NSiyZUUv9J1TX6UEjg1OWjHjveqvW1O/A54aR9vJIiKFDmIJAv
 JXmwEJKfj56NQAK+RLgTpkUtJRrY=
X-Gm-Gg: ASbGnct/eD7Tt/eWVuRPfLMkTKpGfwKvQpfQszE7kWeq6M9QYgbsP7XYnmKoXQrx0Bn
 VbGW3P54QCjH6HqXCEmCNENdWk1IUbEuir8v36v1OV3aryc1TsI99mJyHpbnL179x3GfU
X-Google-Smtp-Source: AGHT+IHfsZAZxw0NQeGxfx1l9xujubkKSbWI0PB7PwP8Wuw13RUnq7806dU9tkR5nXaAPQIISbsZ0iWibdk8B3D1U2o=
X-Received: by 2002:a5d:6d8b:0:b0:385:eb7c:5d0f with SMTP id
 ffacd0b85a97d-38a221f2fdemr49983998f8f.26.1736021830814; Sat, 04 Jan 2025
 12:17:10 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 4 Jan 2025 15:16:59 -0500
Message-ID: <CAOCpoWdfUe8XKdDTS6Eg6tSWH06yh32Y6ObDybfYxd0J=wmp5g@mail.gmail.com>
Subject: [PATCH 0/6 v13] LVM Cachevol and Integrity volumes break entire LVM VG
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x329.google.com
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

SW4gYW4gZWZmb3J0IHRvIHNvbHZlCmh0dHBzOi8vYnVncy5kZWJpYW4ub3JnL2NnaS1iaW4vYnVn
cmVwb3J0LmNnaT9idWc9MTA2MTE2OCBmb3IgbXlzZWxmLApJIGltcGxlbWVudGVkIGJhc2ljIHN1
cHBvcnQgZm9yIGNhY2hldm9sIGFuZCBpbnRlZ3JpdHkgdm9sdW1lcyBpbiBMVk0uCgpUaGlzIGlz
IGp1c3QgYW4gZXh0ZW5zaW9uIG9mIHRoZSBjYWNoZXBvb2wgc3VwcG9ydCB0aGF0IGFscmVhZHkK
ZXhpc3RlZCwgYW5kIGp1c3QgbGlrZSB0aGF0IHN1cHBvcnQsIEkgaWdub3JlIGFsbCBvZiB0aGUg
bWV0YWRhdGEgYW5kCmp1c3QgZ28gZm9yIHRoZSBkYXRhLiBUaGlzIG9idmlvdXNseSBtZWFucyB0
aGF0IHdyaXRpbmcgdG8gIndyaXRlYmFjayIKY2FjaGVwb29scywgYW5kIGFueSByYWlkaW50ZWdy
aXR5IHZvbHVtZXMgd2lsbCBjYXVzZSBjb3JydXB0aW9uIGFzCmJlZm9yZSwgYnV0IGFzIGdydWIg
b25seSByZWFkcyBmaWxlcywgSSB0aGluayB0aGF0IHNob3VsZCBiZSBmaW5lLgoKV2l0aG91dCB0
aGVzZSBwYXRjaGVzLCBhIHN5c3RlbSB3aXRoIC9ib290IG9uIGEgTFYgaW4gYSBWRyB0aGF0IGFs
c28KaGFzIGNhY2hldm9sIG9yIGludGVncml0eSB2b2x1bWVzIHdpbGwgZmFpbCB0byBib290LgoK
VGhlc2UgcGF0Y2hlcyBhcmUgYWxzbyBhdmFpbGFibGUgYXR0YWNoZWQgYW5kIGF0Cmh0dHBzOi8v
Z2l0aHViLmNvbS9ieXRlaXQxMDEvZ3J1YjIvY29tbWl0cy9ncnViLWx2bWludGVncml0eS8KClRo
aXMgaXMgaWRlbnRpY2FsIHRvIHRoZSBwcmV2aW91cyB2ZXJzaW9ucywgZXhjZXB0IGZvciBjaGFu
Z2VkIGNvbW1pdAptZXNzYWdlcyBvbiBwYXRjaCA1LgoKUGF0cmljayBQbGVuZWZpc2NoICg2KToK
ICBkaXNrL2x2bTogTWFrZSBjYWNoZV9sdiBtb3JlIGdlbmVyaWMgYXMgaWdub3JlZF9mZWF0dXJl
X2x2CiAgZGlzay9sdm06IFJlbW92ZSB1bnVzZWQgY2FjaGVfcG9vbAogIGx2bTogTWF0Y2ggYWxs
IGx2bSBzZWdtZW50cyBiZWZvcmUgdmFsaWRhdGlvbgogIGx2bTogQWRkIHN1cHBvcnQgZm9yIGlu
dGVncml0eSBsdgogIGx2bTogYWRkIGluZm9ybWF0aW9uYWwgbWVzc2FnZXMgaW4gZXJyb3IgY2Fz
ZXMgb2YgaWdub3JlZCBmZWF0dXJlcwogIGx2bTogQWRkIHN1cHBvcnQgZm9yIGNhY2hldm9sIGx2
CgogZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jIHwgICA2ICstCiBncnViLWNvcmUvZGlzay9s
dm0uYyAgICAgICAgfCAyNjcgKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0tCiAy
IGZpbGVzIGNoYW5nZWQsIDEzNiBpbnNlcnRpb25zKCspLCAxMzcgZGVsZXRpb25zKC0pCgotLSAK
Mi4zOS41CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
