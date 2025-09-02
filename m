Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5AF8DCA1007
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 01:48:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utG7W-0003aY-Vy; Mon, 01 Sep 2025 21:47:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7V-0003Ze-7o
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:37 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utG7S-0007bv-KD
 for grub-devel@gnu.org; Mon, 01 Sep 2025 21:47:37 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-3da9ad0c1f4so29902f8f.3
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 18:47:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756777653; x=1757382453; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=9/NOWZM/BFtBITkqzZQgEqq0eq7IUGaIWv7n/ESxSJU=;
 b=NqVHYhVrKcRWHGkLb3aFYJwPPrCslqauSCZZfliUmU4RLFWZhdjBm2OcKKcOkcn/r6
 9gUG+C8uDl31EcYesRyJ9pIB8JEgVl/CTSNdS/BpeQ9T4Dray19Dz7oXPlpyq9eWT6Fv
 UueUifNyTAbLSgYmy8zLv1WyIqsTAtiasOoJilgIPvKh9rgVzm5F0gHzcPIxJokn2GUV
 cyF/8FePTDBwNq/chvf59n6r0Rq/CMB9Gx4kuvvnA7NhYZgx7OLfHtfo2iKpyzYE4MyK
 NIv7wqlQGvY89/hjt5pUevQ2Kp6EpnUHbVULmIfJuxvkemjtNPH9uGSZx5ltNPu/HYCS
 Fl9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756777653; x=1757382453;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=9/NOWZM/BFtBITkqzZQgEqq0eq7IUGaIWv7n/ESxSJU=;
 b=XQ7ChuudfykW5fzQ33zp1P6r96Rkx7ebvytcyauqRLpSadAdl7scj+ylqC6GpY+eIe
 ha+SFtQruGTEMrYs0l+gLN+qCGFy1uGGWMYi7Zsex8YhHnhbiFLMnF6WT3hl+iSNPC5x
 hmYhN+2K/5Ph3IhNQxA/qVPKbQo6+VTFBfSGR68WQUVVgUputnWBziamDFBgkm2IDZXd
 guEBR2veXspSrGi3PQyFlCKY0giej9ELCkADufnE1xj7TTSOaBG4f4nLfo4h2fdEmJUp
 Z7clTsOAnvVS2QOVvnpiRU3jf2TBkTogUJSTmXggVtzVaRTFnjP4q5zzy2t3FAxZFHlq
 8FUQ==
X-Gm-Message-State: AOJu0Yx6l5ElgNrynKI5BW/FwzB3ofD6+fIuGFpe2SgMKtC+B0pSMM7g
 z3dD18DKJfhDD/wQo1eMRC0y7qdWZ3Y0C9bmHZxekOncqq7BylqwT0UKi8MxEYSV6ixfDhqd1T+
 Q38EQ
X-Gm-Gg: ASbGncvc3PHCxDRJr01OLlsYDM1AxgrMomtVk2wQiJgCJGmnCYphGlsDn9roiX5gJPN
 BJpherkR6vcoVvOzp31LyA61x9Oiurbzlzq0sKwvCSfgxjDs6zBY9LRu/a4+cKq2on64idl3AP1
 3CLNSARBbOs6gvDuSFhmtrQdr0kmWCaEwiGhXKjqHiAaJWi24jtN7+fhEw+qrchplquggFFr/gw
 YQHHDJ5V+A+z+Q2Cls2ppc+CagxQPXY9BAvRCTsON0a5p3j+ZXb4HtlbZOXxJwZhSHi3SXBKAqS
 0SGwElt7vGvXzBCrYlKZnXFe8G/oD6LvsveHu5AHGv/vbjgQOldRWfBWa8Izi4sWwh9/zYf8u0X
 3NSHfbC51CphlFPOyUvOn+s0c9CTefy71Qj/22UoP8SbiMwwb5UrAa/JY1fNbGVI=
X-Google-Smtp-Source: AGHT+IEsmBsN/LV9AjQzt5FlZnql1t0WFxw7jSMyJ3VGojuWSlM9QQHN8ZOyDDVy8xUUgcbRaF8NkA==
X-Received: by 2002:a05:6000:2283:b0:3c8:e9d3:c392 with SMTP id
 ffacd0b85a97d-3d1de3bc74dmr6880874f8f.19.1756777652814; 
 Mon, 01 Sep 2025 18:47:32 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-77244d42b0esm7553462b3a.80.2025.09.01.18.47.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 18:47:32 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 2/7] tss2: Introduce grub_tcg2_cap_pcr()
Date: Tue,  2 Sep 2025 09:47:17 +0800
Message-ID: <20250902014722.27665-3-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902014722.27665-1-glin@suse.com>
References: <20250902014722.27665-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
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
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjb21taXQgaW50cm9kdWNlcyB0aGUgZGVmaW5pdGlvbiBvZiBncnViX3RjZzJfY2FwX3Bj
cigpLCBhIG5ldwpmdW5jdGlvbiBkZXNpZ25lZCB0byBlbmhhbmNlIHRoZSBzZWN1cml0eSBvZiBz
ZWFsZWQga2V5cy4gSXRzIHByaW1hcnkKcHVycG9zZSBpcyB0byAiY2FwIiBhIHNwZWNpZmljIFBD
UiBieSBleHRlbmRpbmcgaXQgd2l0aCBhbiBFVl9TRVBBUkFUT1IKZXZlbnQuIFRoaXMgYWN0aW9u
IGNyeXB0b2dyYXBoaWNhbGx5IGFsdGVycyB0aGUgUENSIHZhbHVlLCBtYWtpbmcgaXQKaW1wb3Nz
aWJsZSB0byB1bnNlYWwgYW55IGtleSB0aGF0IHdhcyBwcmV2aW91c2x5IHNlYWxlZCB0byB0aGUg
b3JpZ2luYWwKUENSIHN0YXRlLiBDb25zZXF1ZW50bHksIHRoZSBzZWFsZWQga2V5IHJlbWFpbnMg
cHJvdGVjdGVkIGFnYWluc3QKdW5hdXRob3JpemVkIHVuc2VhbGluZyBhdHRlbXB0cyB1bnRpbCB0
aGUgYXNzb2NpYXRlZCBQQ1JzIGFyZSByZXNldCB0bwp0aGVpciBpbml0aWFsIGNvbmZpZ3VyYXRp
b24sIHR5cGljYWxseSBvY2N1cnJpbmcgZHVyaW5nIGEgc3Vic2VxdWVudApzeXN0ZW0gYm9vdC4K
ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9saWIvdHNz
Mi90Y2cyLmggfCA1ICsrKysrCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzIuaCBiL2dydWItY29yZS9saWIvdHNzMi90
Y2cyLmgKaW5kZXggM2QyNjM3M2RkLi5jN2U4MGQzNTUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9s
aWIvdHNzMi90Y2cyLmgKKysrIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzIuaApAQCAtMjMsNiAr
MjMsOCBAQAogI2luY2x1ZGUgPGdydWIvZXJyLmg+CiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgog
CisjZGVmaW5lIEVWX1NFUEFSQVRPUiAweDA0CisKIGV4dGVybiBncnViX2Vycl90CiBncnViX3Rj
ZzJfZ2V0X21heF9vdXRwdXRfc2l6ZSAoZ3J1Yl9zaXplX3QgKnNpemUpOwogCkBAIC0zMiw0ICsz
NCw3IEBAIGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZCAoZ3J1Yl9zaXplX3QgaW5wdXRfc2l6ZSwK
IAkJCSAgZ3J1Yl9zaXplX3Qgb3V0cHV0X3NpemUsCiAJCQkgIGdydWJfdWludDhfdCAqb3V0cHV0
KTsKIAorZXh0ZXJuIGdydWJfZXJyX3QKK2dydWJfdGNnMl9jYXBfcGNyIChncnViX3VpbnQ4X3Qg
cGNyKTsKKwogI2VuZGlmIC8qICEgR1JVQl9UUE0yX1RDRzJfSEVBREVSICovCi0tIAoyLjUxLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
