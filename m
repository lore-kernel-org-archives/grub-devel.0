Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F526CCD1A5
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:30:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNf9-0004j9-SB; Tue, 21 Oct 2025 21:29:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNf8-0004id-92
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:14 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNf6-0001e4-4N
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:14 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-47117e75258so30169305e9.2
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 18:29:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1761096550; x=1761701350; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ew7CaKRu3doRzxOcxAasLXu51f2MyNuaw8CPEM3ZMfI=;
 b=MkcKWL1u71JFvk4oSqhdtr1vRL1+BnAXI8xqNafJ0j/TAAd6tpXwrcUWx/gNXEb3PG
 Ya1TBSgpuzY6ZnIRxWvjDPsV8rDPOWqccLXfM48xWr0sG9zF/vC5OWTmoHKaNUoiZy/C
 e+M4uQgmSpHJliYieGnyC5PpSkAGKWyv5PO6DVB6N8wKP6RRIqY9mpEET+Vd381qR+A0
 BwZCl9t7bgyZA3s4LxZ/gXO6nCt7Xk3I2HU9gbri/xnXPHZs702/33OSgc6o2JHRNF1T
 QaykYf50zEhQYjYVMVtjwg5hYUvhk9x6yCJCOL6O1XchUOkFddQ7PSROBOkl+I6A2PoE
 QbiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761096550; x=1761701350;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ew7CaKRu3doRzxOcxAasLXu51f2MyNuaw8CPEM3ZMfI=;
 b=vqJoErptUZjkrZ+IBi2Gqfx1G9YfWz+WhXzqVhzBEJtM/KlmPP6OEmlBjjiItewdbH
 8pO3lxVNW4okHYc8wEgpXYaqc2pjX2xfxg/5tZYCwpPZcQx8M93OJGJD8NyMMwq9H65z
 qNQ8QmIbn9RriK7kzygnA1vaim3KR81yKkZzT+WI/CXLwg5gOBdcMghCU6iSPgmwVEh/
 DLIiYWRcV2raMlRHgTn9zT37cG+oYmt8c1me9z0a8THKeJ9xKFK9B/6WNgsG+RjeI98y
 TNuEBkYdfg/72+JeRd1fK/47S+tO9i5fXyEiGSG4GgQHywDhVLzk6iwtUF0aT48bMFS/
 wBMg==
X-Gm-Message-State: AOJu0YxQZQiyBDs+mzJGxyRSI1odLfpdRLc12wDLCZMVJppi/DgWdKNT
 Rw0XCF1wE+eSCPptDi2vTyziaZdN9KvDFjwH9BCVbo9xFLqMaVElYDfnDJI2NP9yBDMorY7Gwbh
 i2++p
X-Gm-Gg: ASbGncvl9ChSJujxmBn+/hdx1bX6MizqqZanX5m/ZS3YBqtUbH77ITNEI5JEGaBXWF9
 6n+XeVyjC/bZH7N4Rx/RTmlLLe8KXBhisUeCf8psllVo6Mjczp73CExc0K2hq5sXIALii7uKMVG
 AbbpqBi4xWeshomnrE/r0ORSJ38jT316Azb3fpJrHJzCMBYKWeiGqzZz5eNFnI7yS6m+T67HWOD
 zfMwAITOWtQ7ek3q/SXUxd2ckmjJCQN1VquQU50+wPd2bOrM2lL6z6beoMUpjgNBtZQUHY1x+RY
 azwMXetx16lbVRP2yP1KRnGvW+IaRheM9SyV4I+3eqQ90beuCfvg4swiM9pPHl0REOc3rA9yo+9
 a9I6rgGZnE21sOFzyQDLMFf3mnHh0YKc9WcYL3J1CT/9WIH8l8V+apdC3QnYm7NCm1eJmeKpvFM
 0bAOBwSJ7zX18w5IUlS9wemG+Afic=
X-Google-Smtp-Source: AGHT+IGU0UEYns5ai0frW+I7HwAAJjSJD776hDkaiaeiBO/8uHRS8JSrCFSDQY9J3hJSfPmskqCpiw==
X-Received: by 2002:a05:6000:4287:b0:427:4b0:b3f9 with SMTP id
 ffacd0b85a97d-42704d830camr12529584f8f.3.1761096550045; 
 Tue, 21 Oct 2025 18:29:10 -0700 (PDT)
Received: from localhost (111-240-153-41.dynamic-ip.hinet.net.
 [111.240.153.41]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b6a76b6f7absm11358227a12.39.2025.10.21.18.29.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Oct 2025 18:29:09 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 02/10] lib/hwfeatures-gcry: Introduce functions to manage
 hardware features
Date: Wed, 22 Oct 2025 09:28:52 +0800
Message-ID: <20251022012900.15861-3-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251022012900.15861-1-glin@suse.com>
References: <20251022012900.15861-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=glin@suse.com; helo=mail-wm1-x333.google.com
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
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjb21taXQgaW50cm9kdWNlcyB0aGUgZ2VuZXJpYyBmdW5jdGlvbnMgdG8gbWFuYWdlIHRo
ZSBoYXJkd2FyZQpmZWF0dXJlcyBpbiBsaWJnY3J5cHQuIFRoZXNlIGZ1bmN0aW9ucyBhcmUgc3R1
YnMgZm9yIGZ1dHVyZQpwbGF0Zm9ybS1zcGVjaWZpYyBpbXBsZW1lbnRhdGlvbnMuCgoqIGdydWJf
Z2NyeV9od2ZfZW5hYmxlZCgpIHJldHVybnMgJ19fZ2NyeV91c2VfaHdmJyB3aGljaCBpbmRpY2F0
ZXMgaWYKICB0aGUgaGFyZHdhcmUgZmVhdHVyZXMgYXJlIGVuYWJsZWQgc3BlY2lmaWNhbGx5IGJ5
CiAgZ3J1Yl9lbmFibGVfZ2NyeV9od2YoKS4KKiBncnViX2VuYWJsZV9nY3J5X2h3ZigpIGludm9r
ZXMgdGhlIGFyY2hpdGVjdHVyZSBzcGVjaWZpYyBlbmFibGVtZW50CiAgZnVuY3Rpb25zIGFuZCBz
ZXRzICdfX2djcnlfdXNlX2h3ZicgdG8gJ3RydWUnLgoqIGdydWJfcmVzZXRfZ2NyeV9od2YoKSBp
bnZva2VzIHRoZSBhcmNoaXRlY3R1cmUgc3BlY2lmaWMgcmVzZXQKICBmdW5jdGlvbnMgYW5kIHNl
dHMgJ19fZ2NyeV91c2VfaHdmJyB0byAnZmFsc2UnLgoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgotLS0KIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgICAgfCAgMSArCiBn
cnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgIHwgIDEgKwogZ3J1Yi1jb3JlL2xpYi9od2Zl
YXR1cmVzLWdjcnkuYyB8IDQzICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogaW5j
bHVkZS9ncnViL2h3ZmVhdHVyZXMtZ2NyeS5oICB8IDI2ICsrKysrKysrKysrKysrKysrKysrCiA0
IGZpbGVzIGNoYW5nZWQsIDcxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnVi
LWNvcmUvbGliL2h3ZmVhdHVyZXMtZ2NyeS5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9n
cnViL2h3ZmVhdHVyZXMtZ2NyeS5oCgpkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRpbC5kZWYgYi9N
YWtlZmlsZS51dGlsLmRlZgppbmRleCBmOGQ0YWU3ZDMuLjAxOTY5MTFlNiAxMDA2NDQKLS0tIGEv
TWFrZWZpbGUudXRpbC5kZWYKKysrIGIvTWFrZWZpbGUudXRpbC5kZWYKQEAgLTM2LDYgKzM2LDcg
QEAgbGlicmFyeSA9IHsKICAgY29tbW9uID0gZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jOwogICBjb21t
b24gPSBncnViLWNvcmUva2Vybi9wYXJ0aXRpb24uYzsKICAgY29tbW9uID0gZ3J1Yi1jb3JlL2xp
Yi9jcnlwdG8uYzsKKyAgY29tbW9uID0gZ3J1Yi1jb3JlL2xpYi9od2ZlYXR1cmVzLWdjcnkuYzsK
ICAgY29tbW9uID0gZ3J1Yi1jb3JlL2xpYi9qc29uL2pzb24uYzsKICAgY29tbW9uID0gZ3J1Yi1j
b3JlL2Rpc2svbHVrcy5jOwogICBjb21tb24gPSBncnViLWNvcmUvZGlzay9sdWtzMi5jOwpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxl
LmNvcmUuZGVmCmluZGV4IDJiODRkNzZkMi4uMzE3M2U2NmJlIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBA
IC0xNzIwLDYgKzE3MjAsNyBAQCBtb2R1bGUgPSB7CiBtb2R1bGUgPSB7CiAgIG5hbWUgPSBjcnlw
dG87CiAgIGNvbW1vbiA9IGxpYi9jcnlwdG8uYzsKKyAgY29tbW9uID0gbGliL2h3ZmVhdHVyZXMt
Z2NyeS5jOwogCiAgIGV4dHJhX2Rpc3QgPSBsaWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2NyeXB0
by5sc3Q7CiB9OwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9od2ZlYXR1cmVzLWdjcnkuYyBi
L2dydWItY29yZS9saWIvaHdmZWF0dXJlcy1nY3J5LmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5k
ZXggMDAwMDAwMDAwLi42NTJlNjdjNDMKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGli
L2h3ZmVhdHVyZXMtZ2NyeS5jCkBAIC0wLDAgKzEsNDMgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAyNSAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKgorICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91
IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CisgKiAg
dGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGlj
ZW5zZSwgb3IKKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorICoKKyAq
ICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWws
CisgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQg
d2FycmFudHkgb2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNV
TEFSIFBVUlBPU0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9y
IG1vcmUgZGV0YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJ
ZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCisgKi8KKworI2luY2x1
ZGUgPGdydWIvZGwuaD4KKworI2luY2x1ZGUgPGdydWIvaHdmZWF0dXJlcy1nY3J5Lmg+CisKK0dS
VUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKKworc3RhdGljIGJvb2wgX19nY3J5X3VzZV9od2Yg
PSBmYWxzZTsKKworYm9vbAorZ3J1Yl9nY3J5X2h3Zl9lbmFibGVkICh2b2lkKQoreworICByZXR1
cm4gX19nY3J5X3VzZV9od2Y7Cit9CisKK3ZvaWQKK2dydWJfZW5hYmxlX2djcnlfaHdmICh2b2lk
KQoreworICBfX2djcnlfdXNlX2h3ZiA9IHRydWU7Cit9CisKK3ZvaWQKK2dydWJfcmVzZXRfZ2Ny
eV9od2YgKHZvaWQpCit7CisgIF9fZ2NyeV91c2VfaHdmID0gZmFsc2U7Cit9CmRpZmYgLS1naXQg
YS9pbmNsdWRlL2dydWIvaHdmZWF0dXJlcy1nY3J5LmggYi9pbmNsdWRlL2dydWIvaHdmZWF0dXJl
cy1nY3J5LmgKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi4yODg0ZjA1NGEK
LS0tIC9kZXYvbnVsbAorKysgYi9pbmNsdWRlL2dydWIvaHdmZWF0dXJlcy1nY3J5LmgKQEAgLTAs
MCArMSwyNiBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCisg
KiAgQ29weXJpZ2h0IChDKSAyMDI1ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAq
CisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQv
b3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3VyIG9w
dGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4g
dGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FS
UkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5U
QUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAq
ICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZ
b3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3Lmdu
dS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaWZuZGVmIEhXRl9HQ1JZX0hFQURFUgorI2RlZmlu
ZSBIV0ZfR0NSWV9IRUFERVIgMQorCitleHRlcm4gYm9vbCBncnViX2djcnlfaHdmX2VuYWJsZWQg
KHZvaWQpOworZXh0ZXJuIHZvaWQgZ3J1Yl9lbmFibGVfZ2NyeV9od2YgKHZvaWQpOworZXh0ZXJu
IHZvaWQgZ3J1Yl9yZXNldF9nY3J5X2h3ZiAodm9pZCk7CisKKyNlbmRpZiAvKiBIV0ZfR0NSWV9I
RUFERVIgKi8KLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
