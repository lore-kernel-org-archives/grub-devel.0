Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46748C3064D
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 08:21:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sN6qJ-0005Kn-4B; Fri, 28 Jun 2024 04:20:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6q4-00057E-Gr
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:20:14 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sN6q2-0000XL-DZ
 for grub-devel@gnu.org; Fri, 28 Jun 2024 04:20:12 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2ec3f875e68so3175211fa.0
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 01:20:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719562809; x=1720167609; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lFF1YehLqQnuwqtFRzZbHzNTbODW1pWPr/8BIz1+oT8=;
 b=JJdwWV6uQvxv86Oa+DgZLJs62BwoP2tEBLlhlgDPQX+5c+Mu2xXFqX9Ras4ei50yxo
 xYc7gdfUwbGpHKm27jWNo1PnGXPas2555850XspfzGRvrz+4N+i0DyvvQhxm+qWW+UOQ
 UdeswnrMyUgvgwbOeh6stjMhYz/u2aq5TztOsKjL3irPYppaJDXqW7chdOA3T7F2FRr9
 IO7B0NJmJXuAZxFR9w5AUW9y/0ov9AakRLNXRhw/uokS94yQQJOWOscQL66ySsTx5DHx
 qYSLyWh9TfJDhPQ/pp1cytWWmWeRpWLuEsmVBQ0kCEOm2wxYth2ip+QT36LqKR3BrZ0W
 vr5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719562809; x=1720167609;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lFF1YehLqQnuwqtFRzZbHzNTbODW1pWPr/8BIz1+oT8=;
 b=tCH4VGhrXZwZEmPm86zExqGRp9HmVUZ4NnKrKwTxRgEvPZtUQES4N/EfvoHtWqq35o
 gS4CRfVC4UEV/rU7zYWwhoIsjGrWSHijeTBXOeypQgwoZRvJx8P1rmiKrDdiOFxlFeKP
 mQv5BmcA0II07j27BT01Tbq8LKhaaeDDwU4vOwnSN9HPaJDnLPgvEubt2rHror4QlCkd
 neF+u6lobp2OTaHdhK6Y+hb+qzNhJd0Nc996+w6+LDMjTBj4VinkwvHsYcuNleIECHeV
 KXD0GgCK7m0R+4GINEBLU7An4nGh8aJTLt0EIzO6actHbjBCg1IjrQNy3y1eC6L8IWpw
 365g==
X-Gm-Message-State: AOJu0Yw3NJzeZ0M851mXBALLaDcFSqAtuo7bXNDHkZZGeVGAfa2FV5km
 HrihfvXLwzCRMQwwGyRjNZswdpaAGF9j4CJUr2i/FkOTdxuM2xv2ILASMBXs7g20SNe04a49cQS
 o
X-Google-Smtp-Source: AGHT+IHmYVd9L5eaZOikpU2XK2RPrHFQZQPQJxGZoRAd2qwbx14usyVo74Ic02b6sw47dvwWgRWeFw==
X-Received: by 2002:a2e:7203:0:b0:2ec:2314:3465 with SMTP id
 38308e7fff4ca-2ec5b36b959mr93855631fa.11.1719562808487; 
 Fri, 28 Jun 2024 01:20:08 -0700 (PDT)
Received: from localhost (111-240-133-1.dynamic-ip.hinet.net. [111.240.133.1])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7080295961fsm1025315b3a.93.2024.06.28.01.20.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Jun 2024 01:20:08 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v18 20/25] tpm2_key_protector: Implement NV index
Date: Fri, 28 Jun 2024 16:19:03 +0800
Message-Id: <20240628081908.32502-21-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240628081908.32502-1-glin@suse.com>
References: <20240628081908.32502-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22e;
 envelope-from=glin@suse.com; helo=mail-lj1-x22e.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIGVjYyAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KLS0tCiAuLi4vY29tbWFuZHMvdHBtMl9rZXlf
cHJvdGVjdG9yL21vZHVsZS5jICAgICAgfCAyNyArKysrKysrKysrKysrKysrLS0tCiAxIGZpbGUg
Y2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwppbmRleCBhOTgxMDljNDMuLmFl
NDEyZTZmNCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rv
ci9tb2R1bGUuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21v
ZHVsZS5jCkBAIC05ODEsMTEgKzk4MSwzMCBAQCBncnViX3RwbTJfcHJvdGVjdG9yX3Nya19yZWNv
dmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0yX3Byb3RlY3Rvcl9jb250ZXh0ICpjdHgsCiB9CiAK
IHN0YXRpYyBncnViX2Vycl90Ci1ncnViX3RwbTJfcHJvdGVjdG9yX252X3JlY292ZXIgKGNvbnN0
IHN0cnVjdCBncnViX3RwbTJfcHJvdGVjdG9yX2NvbnRleHQgKmN0eCBfX2F0dHJpYnV0ZV9fICgo
dW51c2VkKSksCi0JCQkJZ3J1Yl91aW50OF90ICoqa2V5IF9fYXR0cmlidXRlX18gKCh1bnVzZWQp
KSwKLQkJCQlncnViX3NpemVfdCAqa2V5X3NpemUgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQor
Z3J1Yl90cG0yX3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0yX3By
b3RlY3Rvcl9jb250ZXh0ICpjdHgsCisJCQkJZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3NpemVf
dCAqa2V5X3NpemUpCiB7Ci0gIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9OT1RfSU1QTEVN
RU5URURfWUVULCBOXygiTlYgSW5kZXggbW9kZSBpcyBub3QgaW1wbGVtZW50ZWQgeWV0IikpOwor
ICBUUE1fSEFORExFIHNlYWxlZF9oYW5kbGUgPSBjdHgtPm52OworICB0cG0ya2V5X3BvbGljeV90
IHBvbGljeV9zZXEgPSBOVUxMOworICBncnViX2Vycl90IGVycjsKKworICAvKiBDcmVhdGUgYSBi
YXNpYyBwb2xpY3kgc2VxdWVuY2UgYmFzZWQgb24gdGhlIGdpdmVuIFBDUiBzZWxlY3Rpb24gKi8K
KyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl9zaW1wbGVfcG9saWN5X3NlcSAoY3R4LCAmcG9s
aWN5X3NlcSk7CisgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICBnb3RvIGV4aXQ7CisK
KyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl91bnNlYWwgKHBvbGljeV9zZXEsIHNlYWxlZF9o
YW5kbGUsIGtleSwga2V5X3NpemUpOworCisgIC8qIFBvcCBlcnJvciBtZXNzYWdlcyBvbiBzdWNj
ZXNzICovCisgIGlmIChlcnIgPT0gR1JVQl9FUlJfTk9ORSkKKyAgICB3aGlsZSAoZ3J1Yl9lcnJv
cl9wb3AgKCkpOworCisgZXhpdDoKKyAgVFBNMl9GbHVzaENvbnRleHQgKHNlYWxlZF9oYW5kbGUp
OworCisgIGdydWJfdHBtMmtleV9mcmVlX3BvbGljeV9zZXEgKHBvbGljeV9zZXEpOworCisgIHJl
dHVybiBlcnI7CiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
