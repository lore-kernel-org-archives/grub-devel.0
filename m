Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8B0ACCD19A
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 08:05:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLGhv-0005Vy-AB; Tue, 18 Nov 2025 03:04:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vLGht-0005Vc-QY
 for grub-devel@gnu.org; Tue, 18 Nov 2025 03:04:58 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vLGhr-0003FW-S4
 for grub-devel@gnu.org; Tue, 18 Nov 2025 03:04:57 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4779cc419b2so27565495e9.3
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 00:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763453090; x=1764057890; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=neopYXHyzUKo5Son+bRgiRuUSM5VeMpXP1eqbEHDSSA=;
 b=Z98VNXmo7VnFON3smZL6NLwdTjBy5QK+cOtHi69G6wQGZWSep2V36luFldJARTcZLm
 drOzxlbLcq7/kD8cq9Zph/0y29N/oX8t3iSENfvkt07ZRhMWDQMLCYWHlkQL+KEtZBYw
 1Nv5OVZZdMzE08cwj8hDwCo9FuJjXcz87xAHAFrOLFOArkjkKGuXGsiwHlphVnaUPdg0
 qnOpkiN34EqvsB1vR7DwDkwQWzYOaivN7XtzomWG1Xohce/ozhQ/DlzOwfTK//PQ7Dgl
 FbvGegUws2pu3KHPh5wJgZxx0VvlM9bOciOZ1XlCGAxLr2ggQysqPAs2TQ2M8CdDMxQr
 08Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763453090; x=1764057890;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=neopYXHyzUKo5Son+bRgiRuUSM5VeMpXP1eqbEHDSSA=;
 b=EQrvJRA7Ps739v5tCZymd9Mo/dKFpZ0ZqHrHqns2M39AaZFHd5zMLYvXGHoohOwHBh
 xWIWKM8PgMhfK71bHXhIAhpSIbEtdPtEJ1hBii3y7I7nDgCccZkwQVuOsj1gq1kt4ASI
 qyTz4voO2/nn+ftPS+UUU0+QRTXMPP7Rr9Jn7A0mAg6fm/pL24HZkvhHHCYwPUSELHyw
 xN0tjwPZcjEnLGkYuj9vgJKUEX2OSD0JuPmokrCQbM/VOfZeN3Af5BQ5c+S5pkl5VlzZ
 xMvMkACsSeLgxUpnsf/WoIBSwjmJOnJN0Agd7E3z8U/TWNzipVEI54B5/mxyHBPG1GjO
 9sNA==
X-Gm-Message-State: AOJu0YycIFODjAEESUhhfEs7iy2WQYhwzR+wHWLEtj8wD8rQf1ArIkCL
 6QcySHbeCCWSe3mh1lH5r/GFNZbXNHu97eZ/1FH8FcthOrYPDxH7uUbqDbRR1NW3zfc/mR6QOTy
 pvQ4F
X-Gm-Gg: ASbGncszxNj9JXKBwfhUJ2s6YwSh9hmEOvxFaLFb3AWOsxcjW9A9l2Hw3xVTncUk986
 +zGPUUyy+0vJ3PuOYeW0U6+q9bV/hbhpfcZ7GJeVM093bXzYHWKCn+lUq7ap/Z5VyNQ9uuSaVhL
 0Rg0mxCcWGK59x2b87WK0kknWXXkqvVMqcr2ijnZ7PmHqkLH6SRuh7Zx9PM2+VA5yAqNGG3+9Mn
 zJ90jntTZKEPDlFhRuF3fEBNP+9URPR89NZwgsqSPVUPS28EwQsVHjXuniTlHtNpvf7mh1wHD8V
 Z8K3oAFk+ikhkh4UgQiEJC/Cs7qmAbBUEMzQdxmDCdLjJWxOWDjpT//879txSEGKWiDCm2rfDld
 LL5VH1rqR5xRUwIbXWf2FZiyOaRlf1VXLU+lrPac18wbfNOuunxf5oqkNt2ZrEiuRmwoSF2I6os
 xH8B+77+cToqmXdE2vA0/gWJb0KV18yiwElkqCN797d4sLZI1FUWr1azukXR+zrNaNqJBE2zp2K
 eQTSePo71bpqu38lw==
X-Google-Smtp-Source: AGHT+IEXmZvzOj/cod44SKwYO415z070Q+eOYZJ1m3AiXa7cBDGgqfiz767xj9VamhDObBaxpiF3Gw==
X-Received: by 2002:a05:600c:81e:b0:477:97c7:9be7 with SMTP id
 5b1f17b1804b1-47797c79dc4mr62998045e9.1.1763453090385; 
 Tue, 18 Nov 2025 00:04:50 -0800 (PST)
Received: from localhost
 (2001-b011-300c-d125-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:d125:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7b92772fa51sm15564284b3a.58.2025.11.18.00.04.49
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Nov 2025 00:04:49 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3] blsuki: Fix grub_errno leakage in blsuki_is_default_entry()
Date: Tue, 18 Nov 2025 16:04:48 +0800
Message-ID: <20251118080448.545999-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=mchang@suse.com; helo=mail-wm1-x336.google.com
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
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSgpIGNhbiBz
ZXQgZ3J1Yl9lcnJubwp0byBlaXRoZXIgR1JVQl9FUlJfQkFEX05VTUJFUiBvciBHUlVCX0VSUl9P
VVRfT0ZfUkFOR0UgaWYgdGhlIGlucHV0CnN0cmluZyBpcyBpbnZhbGlkIG9yIG91dCBvZiByYW5n
ZS4KClRoaXMgZXJybm8gdmFsdWUgaXMgY3VycmVudGx5IGxlZnQgdW5jbGVhcmVkLCB3aGljaCBj
YW4gbGVhZCB0bwp1bmV4cGVjdGVkIGJlaGF2aW9yIGluIHN1YnNlcXVlbnQgZnVuY3Rpb25zIHRo
YXQgcmVseSBvbiBjaGVja2luZwpjdXJyZW50IHN0YXRlIG9mIGdydWJfZXJybm8uCgpDbGVhciBn
cnViX2Vycm5vIGFuZCByZXR1cm4gZmFsc2Ugd2hlbiBncnViX3N0cnRvbCgpIHJlcG9ydHMgZXJy
b3IuIFRoaXMKZW5zdXJlcyB0aGF0IHRoZSBlcnJvciBpcyBoYW5kbGVkIGFuZCBubyBncnViX2Vy
cm5vIGxlYWthZ2UuCgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5j
b20+ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+ClJl
dmlld2VkLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KLS0tCiBncnVi
LWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCA2ICsrKysrKwogMSBmaWxlIGNoYW5nZWQsIDYgaW5z
ZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCAyMWQ3NjdmMDUuLjlhYmIzOWE3NCAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisrKyBiL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYwpAQCAtMTUxMCw2ICsxNTEwLDEyIEBAIGJsc3VraV9pc19kZWZhdWx0X2Vu
dHJ5IChjb25zdCBjaGFyICpkZWZfZW50cnksIGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5LCBp
bnQKICAgICByZXR1cm4gdHJ1ZTsKIAogICBkZWZfaWR4ID0gZ3J1Yl9zdHJ0b2wgKGRlZl9lbnRy
eSwgJmRlZl9lbnRyeV9lbmQsIDApOworICBpZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05F
KQorICAgIHsKKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworICAgICAgcmV0dXJu
IGZhbHNlOworICAgIH0KKwogICBpZiAoKmRlZl9lbnRyeV9lbmQgIT0gJ1wwJyB8fCBkZWZfaWR4
IDwgMCB8fCBkZWZfaWR4ID4gR1JVQl9JTlRfTUFYKQogICAgIHJldHVybiBmYWxzZTsKIAotLSAK
Mi41MS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
