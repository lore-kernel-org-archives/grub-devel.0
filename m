Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 767DDC87FCB
	for <grub-devel@archiver.kernel.org>; Wed,  6 Aug 2025 07:17:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ujYOC-00010P-LZ; Wed, 06 Aug 2025 03:16:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYO5-0000yZ-PD
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:16:37 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYO3-0001Yw-Pe
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:16:37 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3b8de193b60so1902015f8f.0
 for <grub-devel@gnu.org>; Wed, 06 Aug 2025 00:16:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1754464593; x=1755069393; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=IjawepcBtSTFxDkGRpR2T4p+X2mcrmoUujCoyG1mGrA=;
 b=BP1GP+Elh0YSI7Y6yYZo1h71KBDQ3eDwYOpzOqMAGmlb1fev1kko3yiVD3HrKSSZ1b
 BgwQL685LkxrBPj+vZPCIFhn/QjwMQIjNNsA0tnYzy8akQnhFv64/HkC3EnVNS56k3c5
 1CEHKdgQLHPKv32kWogkpVGAR7QhkxB66ISoatSnk8hoIlKJIeti5lbO4JUGf+OuhxcE
 jqmwMb61gV8IHzNgEIt3jwmkjputAU448EwV2Rge/VogWF3b/UO0EAD3T0vIsHo4/bG9
 2GGXblNUoIOrqSj37gAMwt6VTOaWhD7cNlnQXatd55HcxPPk5oIM0Xj5BjqvUjamCpew
 crFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754464593; x=1755069393;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=IjawepcBtSTFxDkGRpR2T4p+X2mcrmoUujCoyG1mGrA=;
 b=wOh3fRshQ9RqyDaJ+XNx84H2B0aYZvsNATzEqSne4LLRGraCWLXPhlzPNtGM+ANHQI
 RF78EMaDN18k7096UCaNkC2qY5/PTbHAyO4Oc5DLYrbRb24tSnfQ0Kx19xUhBECAcBnu
 Fk96DD+nGEutZK+M5KBz2eoaeQzv3A9iydNGvamJgyxZJ7KR4CUx+3VbS4tLV9RWbC7x
 UfHn9DytZB4e3l2wI8NF4s3qE/C5ESSqdaX3uMxQ3MH8pvgF6/P0C71Zc/lz8ExxlG7u
 jw9hruxcGByFKcCUHjkPY0IZq7sZuZu45btzcOecLFbCPHhOyxm6ZDIIIUszKwiYygJ+
 cj0A==
X-Gm-Message-State: AOJu0Yy9wZj3+uglASIxFEILWimeSNRnKeT3V4P+AhvLYfyUxr+h+cUU
 Z2upXGcl3dPUpwfuVExBXX3QXYdLYyPVKHWKSPF4x9EPlekcaWI0FiwfppTWXhJ9iA1hByVeNJc
 +M4Fi
X-Gm-Gg: ASbGnct+I9GTIaWQZde6bx708vLawxF3tAL+jRbpWNX8lbqYmTJzFBxFMefWGHev/PC
 0rhpObVluGmFbegqYnxYRM4qu75Viih7UFGGpQIyzuIU7DmDbqtVJSlebbV/LS73IMpjhS1Vbjb
 a4K5gz7o0kFvdFLS2RegUHJZYwHSy+T/1drfeUVGS2Lq6aJWzAXhYANuVyvxPXIjHucCy+3OhqR
 BORjISU4Nmsn45vyg8CA5q4zBiZqYJI1Y6wHfFUqDFGB2fHOHyrelIwweQ3CMZtxZrbvDngBfFs
 nPUtueGRycA1Zmg16ULPWThij5Y7RZ1XzisGQwmjGcRBQSS92/DhY2o0gvQt1h8ON/9p2UCwbbJ
 pxBR6Smzem2KM9Wipo628ISWhE9T16+yTITo5hTySnXWTX2gl2Q==
X-Google-Smtp-Source: AGHT+IFJb/rQGQ0PezNnSBpObtqwR7Fu5RDEuFMqjQzrlNsqUgMUfJely6YBDr4duoVBlAf7Id2FCw==
X-Received: by 2002:a05:6000:2301:b0:3a5:2b75:56cc with SMTP id
 ffacd0b85a97d-3b8f41b2c3dmr1310680f8f.23.1754464593232; 
 Wed, 06 Aug 2025 00:16:33 -0700 (PDT)
Received: from localhost (111-240-130-25.dynamic-ip.hinet.net.
 [111.240.130.25]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-241e8975c03sm150346505ad.97.2025.08.06.00.16.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 06 Aug 2025 00:16:32 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 0/9] Support Argon2 KDF
Date: Wed,  6 Aug 2025 15:16:21 +0800
Message-ID: <20250806071630.23984-1-glin@suse.com>
X-Mailer: git-send-email 2.43.0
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

VGhpcyBwYXRjaCBzZXJpZXMgaW1wb3J0cyB0aGUgQXJnb24yIGNvZGUgYW5kIHRlc3RzIGZyb20g
bGliZ2NyeXB0IGFuZAphZGRzIEFyZ29uMiBzdXBwb3J0IHRvIExVS1MyLgoKLSBQYXRjaCAxfjMg
aW1wb3J0IGtkZi5jIGZyb20gbGliZ2NyeXB0IGFuZCBleHRyYWN0IHRoZSBBcmdvbjIgcmVsYXRl
ZAogIGZ1bmN0aW9ucy4gVGhlIF9nY3J5X2tkZl8qIGZ1bmN0aW9ucyBhcmUgYWxzbyBpbXBvcnRl
ZCB0byBtYWtlIGl0CiAgZWFzaWVyIHRvIHN1cHBvcnQgb3RoZXIgS0RGIGZ1bmN0aW9ucyB3aGVu
IG5lY2Vzc2FyeS4KLSBQYXRjaCA0IGludHJvZHVjZXMgZ3J1Yl9jcnlwdG9fYXJnb24yKCkuCi0g
UGF0Y2ggNSBhbmQgNiBpbnRlZ3JhdGVzIHRoZSBBcmdvbjIgdGVzdHMgZnJvbSBsaWJnY3J5cHQg
aW50bwogIGZ1bmN0aW9uYWxfdGVzdC4KLSBQYXRjaCA3IGxldmVyYWdlcyBncnViX2NyeXB0b19h
cmdvbjIoKSB0byBhZGQgQXJnb24yIHN1cHBvcnQgdG8gTFVLUzIuCi0gUGF0Y2ggOCBjaGFuZ2Vz
IHRoZSBkZWZhdWx0IEtERiBvZiB0aGUgTFVLUzIgdGVzdCB0byBBcmdvbjJpZC4KLSBQYXRjaCA5
IGRvY3VtZW50cyBhcmdvbjIgYW5kIGFyZ29uMl90ZXN0IG1vZHVsZXMuCgp2MjoKLSBJbXBvcnQg
QXJnb24yIGNvZGUgZGlmZmVyZW50bHkgdG8gaW1wcm92ZSBtYWludGFpbmFiaWxpdHkKICAqIFVw
ZGF0aW5nIGltcG9ydF9nY3J5LnB5IHRvIGltcG9ydCBBcmdvbjIgYW5kIF9nY3J5X2tkZl8qIGZ1
bmN0aW9ucwogICAgZnJvbSBrZGYuYyBpbnN0ZWFkIG9mIGV4dHJhY3RpbmcgdGhlIGNvZGUgbWFu
dWFsbHkKICAqIEltcGxlbWVudGluZyBncnViX2NyeXB0b19hcmdvbjIoKSB3aXRoIHRoZSBfZ2Ny
eV9rZGZfKiBmdW5jdGlvbnMgdG8KICAgIGF2b2lkIHRoZSBHQ1JZIGZsYWdzIHdoZW4gYnVpbGRp
bmcgYXJnb24yLmMKICAqIEJ1aWxkaW5nIGFyZ29uMi5jIGluc2lkZSBsaWJncnVia2VybmVsLmEg
c2luY2UgdGhlIEdDUlkgZmxhZ3MgYXJlIG5vdAogICAgbmVlZGVkIGFueW1vcmUKCkdhcnkgTGlu
ICg5KToKICB1dGlsL2ltcG9ydF9nY3J5OiBJbXBvcnQga2RmLmMgZm9yIEFyZ29uMgogIGNyeXB0
bzogVXBkYXRlIGNyeXB0by5oIGZvciBsaWJnY3J5cHQgS0RGIGZ1bmN0aW9ucwogIGtkZjogUmVz
b3ZsZSB0aGUgYnVpbGQgZXJyb3JzCiAgYXJnb24yOiBJbnRyb2R1Y2UgZ3J1Yl9jcnlwdG9fYXJn
b24yKCkKICBJbXBvcnQgQXJnb24yIHRlc3RzIGZyb20gbGliZ2NyeXB0CiAgSW50ZWdyYXRlIEFy
Z29uMiB0ZXN0cyBpbnRvIGZ1bmN0aW9uYWxfdGVzdAogIGRpc2svbHVrczI6IEFkZCBBcmdvbjIg
c3VwcG9ydAogIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXI6IFVzZSBBcmdvbjJpZCBmb3IgTFVL
UzIgdGVzdAogIGRvY3M6IERvY3VtZW50IGFyZ29uMiBhbmQgYXJnb24yX3Rlc3QKCiBNYWtlZmls
ZS51dGlsLmRlZiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMTkgKy0KIGNvbmYvTWFr
ZWZpbGUuZXh0cmEtZGlzdCAgICAgICAgICAgICAgICAgICAgICB8ICAgMSArCiBkb2NzL2dydWIu
dGV4aSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMTEgKwogZ3J1Yi1jb3JlL01h
a2VmaWxlLmNvcmUuZGVmICAgICAgICAgICAgICAgICAgIHwgIDEwICsKIGdydWItY29yZS9kaXNr
L2x1a3MyLmMgICAgICAgICAgICAgICAgICAgICAgICB8ICAzOCArKy0KIGdydWItY29yZS9saWIv
YXJnb24yLmMgICAgICAgICAgICAgICAgICAgICAgICB8ICA1MiArKysrCiAuLi4vbGliZ2NyeXB0
LXBhdGNoZXMvMDlfa2RmX2J1aWxkX2ZpeC5wYXRjaCAgfCAyMzAgKysrKysrKysrKysrKysrKysr
CiBncnViLWNvcmUvdGVzdHMvYXJnb24yX3Rlc3QuYyAgICAgICAgICAgICAgICAgfCAxMzkgKysr
KysrKysrKysKIGdydWItY29yZS90ZXN0cy9saWIvZnVuY3Rpb25hbF90ZXN0LmMgICAgICAgICB8
ICAgMSArCiBpbmNsdWRlL2dydWIvY3J5cHRvLmggICAgICAgICAgICAgICAgICAgICAgICAgfCAg
NDkgKysrKwogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiAgICAgICAgICAgICAgICAgIHwg
IDEwICstCiB1dGlsL2ltcG9ydF9nY3J5LnB5ICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAg
MjggKystCiAxMiBmaWxlcyBjaGFuZ2VkLCA1NzIgaW5zZXJ0aW9ucygrKSwgMTYgZGVsZXRpb25z
KC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9hcmdvbjIuYwogY3JlYXRlIG1v
ZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDlfa2RmX2J1aWxkX2Zp
eC5wYXRjaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS90ZXN0cy9hcmdvbjJfdGVzdC5j
CgotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
