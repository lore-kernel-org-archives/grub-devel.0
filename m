Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A72CCF58D2
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 19:50:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLoBd-0007BF-0u; Wed, 19 Nov 2025 14:49:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLoBa-0007Ar-Tm
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:49:51 -0500
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLoBZ-0000GC-Cb
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:49:50 -0500
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6419e6dab7fso79023a12.2
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 11:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763581788;
 x=1764186588; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0stykOqcmzwoGWMfJX6u/PIoJdTYWwNLcUaSNjxB2C4=;
 b=gNC8u+V2euUgi0cgNyuxTiXiezP3ayWn3oUpQTBdHKHpJVjDS410/mDV9wBUtz1oOU
 qOJfGZLzSmi5yvom+Rhgrhzt37PYK9DBf0whL167HHGdStuOx53F6VKNkpDXCRShAU2Y
 YdV91EMLi5/2qdH0ODw8atboP0LCWuV685HC3pP834NqTOR0s7CKaHZlC3ZpVilvRfjn
 pg6ws5nEHXQcN9jbYPqUOMO7Qf/Wdyk6nLYLbwmlb/aTgwvyxJtkNroaiJjDjvdaRSWc
 9WLPnXlCtqS+b/G2y1fppROl2NDY+qr79ER/guEKm3Gpc3oPyVUjmnbfGci96VdIdQeS
 /dgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763581788; x=1764186588;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=0stykOqcmzwoGWMfJX6u/PIoJdTYWwNLcUaSNjxB2C4=;
 b=iRAxXf4StAcJVBJJuEhkWNPhqOjaZcaA6ipWjBn/3OGjLtLTix6CfeTvbMU5FdpmzA
 rzkSZy6UHeDPdzww7UMHHDOenIc3h7s3n5HM9tG1k+U1cFjxgXMRLzezpZjC/nHyIxMR
 gWObRtm7rOaJUs7GdXxs5RJ1NEgneRarCjRz2lDZtn+jqpNrZnTsEn1OdeKTsNHGZkbX
 Dh9Wewb/HZBYYSMkevNKHC8zqgsQFm8obmnc0EJ1323y2r+u1NZFE6sd56q+2s1O2Oza
 fZZVDDhp5dO7MeVNzjwXbCQxMsX1Aqy+K5n+5XfFUrkEmBC1tklRxzu5dTWHxoyBmrkU
 amoQ==
X-Gm-Message-State: AOJu0Yyvnh3rlpKsyq+2siZMdZFM2zCmt80VnJnjklX/WZ+5mIHYlLZM
 XTGJMZ90XUl+54PXgoKHt52A6N3m7HKM1XivZCRh074rRLBcrxMdJqE4jNnfQ/mb7bYaoqJ6IVF
 Ze+GolA==
X-Gm-Gg: ASbGncuCQyN7sruuTbjFGzpap3tREfD0TpXklt58ijed5xVjSIuuEn9EZjRfAeoRH4F
 wtCiqC3XTi2FbJJ7sGq164gpmuTUJfQmrugXrPcYhaiXhb1fUNbR8yhxQlbLbL1YZ2aB9rO0BZQ
 ZiP2Gb/j/BdjahAKv2x32bs+9Ib87/6PZDku+WnNXTNJzE8ubtHGnru2EAKKK0zoXf8rzErlRk3
 B2yTTU6NZugCO2P6LtKWi1P+DacPxN3rN+iWOxhX7NM77gDzWkDlQqd47y15YoO6JkFynMZnPdc
 xuIw3tUeIO8ZCbxsuisaLcp4pqLoL4wm3WkN3Wm6PGXBe8lxGPcdxYbBzrZj7rf8oGSbyXoZImV
 FiSaNWWtrShaiFZG9G3JyO5yOkTBQv65zcfM3x7NKnwVe+rZA4V4VDC/Z11D53MX5Xb7pcqg7q2
 7nQy7x60KazhDQPQgKsGFmWM9Pc9jPSB+3p6o=
X-Google-Smtp-Source: AGHT+IEgL6izqq2Ho6fOCOluWhECFJLnv1TDlgqAYlrIkIqV9szCMFScOJHxn/UP1YAcE8ddTjJTJQ==
X-Received: by 2002:a05:6402:1ece:b0:640:b497:bf71 with SMTP id
 4fb4d7f45d1cf-645363c865bmr503146a12.8.1763581787710; 
 Wed, 19 Nov 2025 11:49:47 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-645363c56a4sm358343a12.15.2025.11.19.11.49.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Nov 2025 11:49:47 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 4/4] INSTALL: Fix a grammatical error
Date: Wed, 19 Nov 2025 13:49:21 -0600
Message-Id: <c74c01d6fd8544407e59b07eab6de9a1334eb985.1763581254.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763581254.git.development@efficientek.com>
References: <cover.1763581254.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=development@efficientek.com; helo=mail-ed1-x531.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

QWxzbywgYWRkIG1vcmUgZG9jdW1lbnRhdGlvbiBtZW50aW9uaW5nIHRoYXQgdGhlIHRlc3RzIHJl
cXVpcmUgYQoic3BlY2lhbGx5IGNyYWZ0ZWQgZW52aXJvbm1lbnQiIHRvIHJ1bi4gSnVzdCBydW5u
aW5nIGFzIHJvb3QgaXMgbm90CmVub3VnaC4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJu
IDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogSU5TVEFMTCB8IDggKysrKy0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvSU5TVEFMTCBiL0lOU1RBTEwKaW5kZXggZjQ5YmZkZDJkMGM1Li44YjEwZTk1NDg3M2Yg
MTAwNjQ0Ci0tLSBhL0lOU1RBTEwKKysrIGIvSU5TVEFMTApAQCAtMTQyLDggKzE0Miw4IEBAIFRo
ZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6CiAKICAgMi4gVHlwZSBg
Li9ib290c3RyYXAnLgogCi0gICAgIFRoZSBhdXRvZ2VuLnNoIChjYWxsZWQgYnkgYm9vdHN0cmFw
KSB1c2VzIHB5dGhvbi4gQnkgZGVmYXVsdCBhdXRvZGV0ZWN0Ci0gICAgIGl0LCBidXQgaXQgY2Fu
IGJlIG92ZXJyaWRkZW4gYnkgc2V0dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxlLgorICAgICBUaGUg
YXV0b2dlbi5zaCAoY2FsbGVkIGJ5IGJvb3RzdHJhcCkgdXNlcyBweXRob24uIEJ5IGRlZmF1bHQg
aXQgaXMKKyAgICAgYXV0b2RldGVjdGVkLCBidXQgaXQgY2FuIGJlIG92ZXJyaWRkZW4gYnkgc2V0
dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxlLgogCiAgIDMuIFR5cGUgYC4vY29uZmlndXJlJyB0byBj
b25maWd1cmUgdGhlIHBhY2thZ2UgZm9yIHlvdXIgc3lzdGVtLgogICAgICBJZiB5b3UncmUgdXNp
bmcgYGNzaCcgb24gYW4gb2xkIHZlcnNpb24gb2YgU3lzdGVtIFYsIHlvdSBtaWdodApAQCAtMTU2
LDggKzE1Niw4IEBAIFRoZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6
CiAgIDQuIFR5cGUgYG1ha2UnIHRvIGNvbXBpbGUgdGhlIHBhY2thZ2UuCiAKICAgNS4gT3B0aW9u
YWxseSwgdHlwZSBgbWFrZSBjaGVjaycgdG8gcnVuIGFueSBzZWxmLXRlc3RzIHRoYXQgY29tZSB3
aXRoCi0gICAgIHRoZSBwYWNrYWdlLiBOb3RlIHRoYXQgbWFueSBvZiB0aGUgdGVzdHMgcmVxdWly
ZSByb290IHByaXZpbGVnZXMgaW4KLSAgICAgb3JkZXIgdG8gcnVuLgorICAgICB0aGUgcGFja2Fn
ZS4gTm90ZSB0aGF0IG1hbnkgb2YgdGhlIHRlc3RzIHJlcXVpcmUgcm9vdCBwcml2aWxlZ2VzIGFu
ZAorICAgICBhIHNwZWNpYWxseSBjcmFmdGVkIGVudmlyb25tZW50IGluIG9yZGVyIHRvIHJ1bi4K
IAogICA2LiBUeXBlIGBtYWtlIGluc3RhbGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBh
bnkgZGF0YSBmaWxlcyBhbmQKICAgICAgZG9jdW1lbnRhdGlvbi4KLS0gCjIuMzQuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
