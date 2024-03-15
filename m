Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0020FC54E67
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 19:03:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlCpG-0007B9-2F; Fri, 15 Mar 2024 15:02:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlCoy-0007AL-LF
 for grub-devel@gnu.org; Fri, 15 Mar 2024 15:02:25 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlCov-0005t9-Tb
 for grub-devel@gnu.org; Fri, 15 Mar 2024 15:02:24 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2d46dd8b0b8so30007581fa.2
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 12:02:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710529339; x=1711134139; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=fkILdaZXI4ntm2YhVCFabXJCAbps/4qtiKNwXXt5YUQ=;
 b=KMSzNkcIFcPOTAQHE37aLmNMagZbdGnd/J/vMgDiL3moLlaRbX/MYyTcA2PapwbUU4
 qZx4dZQ7GXffsVF4RBa76bHtA/AqTFNlNELlXy2VcilrD9v2pm/ASqYPyBfBOcrES2Dp
 BJBRpMxvFyotlh0/RMohO4JlLXuZxUO738UdLfUkLOw0jFtOaww5dazuIglRX21fDXIT
 V2IlNItIf5hAE3JBvqPRQY9Z9ExohNZpebf7AN48Qyx6/i+J4JUSgxSMa0GDW9EYg0ou
 2Iz618VPwkKjxUT0vUrT1NXRLO7CgghzN5+mtDUmzWMr5Y0hotq9bfVGZOdw3IRCNWbk
 eWiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710529339; x=1711134139;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=fkILdaZXI4ntm2YhVCFabXJCAbps/4qtiKNwXXt5YUQ=;
 b=B0a2heuPEjR4ae23MZpOaw7lJFnUQIJcuxhP6KKumkwI8Y7Md7pU5QL4sTdzNwUDBH
 wcdTrJisSM5Z+RgIXeAyx9geCpJLbMvXK6LYEkS4al1Pe7EyrmM8LdksL6PMNcgKQuNk
 BCc+jFWKStZObs+nlk1Y16Pme0KpcMIHO+su5K6lcxdAZBVvEyEMXQodgPSpcnR28Y0f
 JXHPx2tVFRRoYTXwtBlZPH934tcrVoaOoKy+41Tu8DxEwso1/jCdlwu1/sEItciu7OJp
 ADvpZPh4uq1CRNVlXCK5u0C97yEPEi3YKPL98IkBMkfJbfJasnHF3Glzb2Nnbpf4qcxp
 ph5A==
X-Gm-Message-State: AOJu0Yyzrd4OykkLYzY4JR76ZXdjFBlUdZdY3ICrb4+dIsJS9a7PjYv8
 tSo/tkpJzB6ne717JxSMasZDufTQw/UWOYN3tuKf+40zur30VkWbysdh96l9sa1d/YFgIFm7Fa2
 vrV+N8RwnSGo9POmqKawTd6MM9PubRCsgwbzBZthU
X-Google-Smtp-Source: AGHT+IHlLztVeM0KDcXCuPZrvxSb8KRdf89M6hCQ7LyT4TcUd+RvmOPvd2BvhYWc6lnY794t06ytBs/357qc5NCSmr4=
X-Received: by 2002:a05:651c:317:b0:2d4:6a6a:22bf with SMTP id
 a23-20020a05651c031700b002d46a6a22bfmr3838425ljp.23.1710529339071; Fri, 15
 Mar 2024 12:02:19 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Mar 2024 22:02:07 +0300
Message-ID: <CAEaD8JM6XnjXsSceTzd0N0L0-L6u5zgSaiAuPb0R7ByQERJVag@mail.gmail.com>
Subject: [PATCH v2] acpi: Mark MADT entries as packed.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000a29a390613b7a560"
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000a29a390613b7a560
Content-Type: text/plain; charset="UTF-8"

No alignment is guaranteed and in fact on my ia64 sapic is aligned
to 4 bytes instead of 8 and causes a trap. It affects only rarely used
lsacpi command and so went unnoticed.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--000000000000a29a390613b7a560
Content-Type: application/octet-stream; 
	name="0001-acpi-Mark-MADT-entries-as-packed.patch"
Content-Disposition: attachment; 
	filename="0001-acpi-Mark-MADT-entries-as-packed.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_ltt0zuno0>
X-Attachment-Id: f_ltt0zuno0

RnJvbSA5OTFhMzU5YThjYjEwMjBmNGEwOWNhNWU0ZTMwM2MxYjQyMGRlNGQ4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVHVlLCAzMSBPY3QgMjAyMyAxODoyNzoxOSArMDEwMApTdWJqZWN0OiBbUEFUQ0hd
IGFjcGk6IE1hcmsgTUFEVCBlbnRyaWVzIGFzIHBhY2tlZC4KCk5vIGFsaWdubWVudCBpcyBndWFy
YW50ZWVkIGFuZCBpbiBmYWN0IG9uIG15IGlhNjQgc2FwaWMgaXMgYWxpZ25lZAp0byA0IGJ5dGVz
IGluc3RlYWQgb2YgOCBhbmQgY2F1c2VzIGEgdHJhcC4gSXQgYWZmZWN0cyBvbmx5IHJhcmVseSB1
c2VkCmxzYWNwaSBjb21tYW5kIGFuZCBzbyB3ZW50IHVubm90aWNlZC4KClNpZ25lZC1vZmYtYnk6
IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGluY2x1ZGUvZ3J1
Yi9hY3BpLmggfCAxMiArKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMo
KyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2FjcGkuaCBiL2lu
Y2x1ZGUvZ3J1Yi9hY3BpLmgKaW5kZXggMTdhYWRiODAyLi5hNTNkN2VkOTEgMTAwNjQ0Ci0tLSBh
L2luY2x1ZGUvZ3J1Yi9hY3BpLmgKKysrIGIvaW5jbHVkZS9ncnViL2FjcGkuaApAQCAtODEsNiAr
ODEsOCBAQCBzdHJ1Y3QgZ3J1Yl9hY3BpX2ZhZHQKIAogI2RlZmluZSBHUlVCX0FDUElfTUFEVF9T
SUdOQVRVUkUgIkFQSUMiCiAKKy8qIE5vdGU6IGhlcmUgR1JVQl9QQUNLRUQgaXMgbm90IG5lZWRl
ZCBvbmx5IGJlY2F1c2Ugd2Ugb25seQorICAgaGF2ZSB1aW50OF90IGhlcmUuICAqLwogc3RydWN0
IGdydWJfYWNwaV9tYWR0X2VudHJ5X2hlYWRlcgogewogICBncnViX3VpbnQ4X3QgdHlwZTsKQEAg
LTExMiw3ICsxMTQsNyBAQCBzdHJ1Y3QgZ3J1Yl9hY3BpX21hZHRfZW50cnlfbGFwaWMKICAgZ3J1
Yl91aW50OF90IGFjcGlpZDsKICAgZ3J1Yl91aW50OF90IGFwaWNpZDsKICAgZ3J1Yl91aW50MzJf
dCBmbGFnczsKLX07Cit9IEdSVUJfUEFDS0VEOwogCiBzdHJ1Y3QgZ3J1Yl9hY3BpX21hZHRfZW50
cnlfaW9hcGljCiB7CkBAIC0xMjEsNyArMTIzLDcgQEAgc3RydWN0IGdydWJfYWNwaV9tYWR0X2Vu
dHJ5X2lvYXBpYwogICBncnViX3VpbnQ4X3QgcGFkOwogICBncnViX3VpbnQzMl90IGFkZHJlc3M7
CiAgIGdydWJfdWludDMyX3QgZ2xvYmFsX3N5c19pbnRlcnJ1cHQ7Ci19OworfSBHUlVCX1BBQ0tF
RDsKIAogc3RydWN0IGdydWJfYWNwaV9tYWR0X2VudHJ5X2ludGVycnVwdF9vdmVycmlkZQogewpA
QCAtMTQ4LDcgKzE1MCw3IEBAIHN0cnVjdCBncnViX2FjcGlfbWFkdF9lbnRyeV9zYXBpYwogICBn
cnViX3VpbnQ4X3QgcGFkOwogICBncnViX3VpbnQzMl90IGdsb2JhbF9zeXNfaW50ZXJydXB0X2Jh
c2U7CiAgIGdydWJfdWludDY0X3QgYWRkcjsKLX07Cit9IEdSVUJfUEFDS0VEOwogCiBzdHJ1Y3Qg
Z3J1Yl9hY3BpX21hZHRfZW50cnlfbHNhcGljCiB7CkBAIC0xNjAsNyArMTYyLDcgQEAgc3RydWN0
IGdydWJfYWNwaV9tYWR0X2VudHJ5X2xzYXBpYwogICBncnViX3VpbnQzMl90IGZsYWdzOwogICBn
cnViX3VpbnQzMl90IGNwdV91aWQ7CiAgIGdydWJfdWludDhfdCBjcHVfdWlkX3N0clswXTsKLX07
Cit9IEdSVUJfUEFDS0VEOwogCiBzdHJ1Y3QgZ3J1Yl9hY3BpX21hZHRfZW50cnlfcGxhdGZvcm1f
aW50X3NvdXJjZQogewpAQCAtMTcyLDcgKzE3NCw3IEBAIHN0cnVjdCBncnViX2FjcGlfbWFkdF9l
bnRyeV9wbGF0Zm9ybV9pbnRfc291cmNlCiAgIGdydWJfdWludDhfdCBzYXBpY192ZWN0b3I7CiAg
IGdydWJfdWludDMyX3QgZ2xvYmFsX3N5c19pbnQ7CiAgIGdydWJfdWludDMyX3Qgc3JjX2ZsYWdz
OwotfTsKK30gR1JVQl9QQUNLRUQ7CiAKIGVudW0KICAgewotLSAKMi4zOS4yCgo=
--000000000000a29a390613b7a560
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000a29a390613b7a560--

