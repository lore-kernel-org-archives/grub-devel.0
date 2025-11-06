Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A57A5CCF9F8
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 04:05:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGrEz-0002ff-Vj; Wed, 05 Nov 2025 23:04:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGrEx-0002fQ-Ua
 for grub-devel@gnu.org; Wed, 05 Nov 2025 23:04:51 -0500
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGrEw-0000gc-Jk
 for grub-devel@gnu.org; Wed, 05 Nov 2025 23:04:51 -0500
Received: by mail-qv1-xf35.google.com with SMTP id
 6a1803df08f44-88056cab4eeso4484036d6.2
 for <grub-devel@gnu.org>; Wed, 05 Nov 2025 20:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762401889; x=1763006689; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=VeSGa7rCNIVjwGu/5GqmDyLThTp/Dz0CG4DAWpmPXUM=;
 b=bQhtTSu2g33gWUeZSbcAbTbm+avrKBqfTPAYbyirh6GvTVcOWuKkCdhjw7e5ExXscq
 SJNcgHghKBZhWTWaEOrV+DbGfdHJcsZRoxr8Kz/MIAuCRSV2XOc5O8G5vriy4aQuqEHd
 Gylx0g/aXeYvHD5h/Z9WBXwhf9DOS6JHPo5G//JTSj59qsW3Mtlbcrt7EW9X2yBbTAwQ
 t5B+uYWDXpDr8J4+o7/h0FbZpBdwKwmmWNd0YIVna8qBNA1fh37zZOSYoef2ak88Qt9g
 QZTEM8eDBrcWU4kQtJG613w2uiTHZZAxAxMmyxxqLfTTttq6itS8ef8qAYU73Nid8TfO
 aw4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762401889; x=1763006689;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=VeSGa7rCNIVjwGu/5GqmDyLThTp/Dz0CG4DAWpmPXUM=;
 b=b8OkyZUHgf4L+6pr3VixN+YfhqOidJTZVMnsAZ70qwQl+deh+/qBQxtpyDq6jHjBXc
 FN1e5V0GF2q3zpBY54t7WiuECWvRMHRSmNi3tRgpt0N9x2RPUEDXS3l7VSx8MccuSNEV
 fr2HLpiQra1B9dY6G8lScUmYhvhsxfo2nAibCDI1Wk93/OBu8SqltjP4xma1UNGYBefy
 UoaAmhWPGZ4OCq5LsNPbKueRxSp2vuoDzIfkG0ir3YRHvEPc2tKiRTwmgNrQ93Q/wJ1B
 1rD7vYE6hfdcF2zlDKk68DF8WTCXekki70uLEjDMtFflfPrAQzoMyu42ljTT/jKTYVjh
 O5KA==
X-Gm-Message-State: AOJu0Yz1ETiI8qnN/nO0Um2Y9dIOkhxdgsKchYCViS2+7QaVYD9dr4ot
 h8g19AWc7G+uX5ySRQ9qGb5zrRTATk4C3ZnmvA7Oq/lg5QZaRByv7Mw3YC+KjUK+
X-Gm-Gg: ASbGncuQrn8fRwa4qupjGIAXHFR0T0IdxLLG/+DfhPzlwm1bXTRyQvzphrNUCTgw4V9
 yA+IPvd9LD+R2hnCKZDAuJ2vn2mQ44EDtM4zsDH+DU22nnV/zIv2YP0/J1n9fZ/cP+NqDZ+bd8E
 /a3VYb0LKcywpph6go/lsXwdtt5uusLtlawl3PrVfzAi0LMge8bkWpa2a3PikXamsz1Z5H1jrxX
 ArmxaWYCyALjv83AsiXdDM4ALvbZmUT7uBje13CKysR00uOzs1Q+4vhPSE3K42XMq2nx4pWFAJz
 Lg/xlmZu6cmLMww9hzcF8PlmCklf+YsponLkYKbR8MH5+M0LAsHdHemnee4+SZ7pO6Ob8mOkfpd
 3Q/4XqRNMvZF2Y0LXBXE1Z8PSTJQX8PIQr20W1etcgXStZojxPIV7nn2kYoAFpKkd9qcRGDU3dj
 hwJDV2kfw8mz3h0yMBa/lKq6m/Tw4ZSNYdWHCOugt5UnQgkRHYQfOMvkLS+HePajTnY6Q=
X-Google-Smtp-Source: AGHT+IF+qT6Sh3yWUzi26JMEbvWxsFbNoDVJQe3i2NsB3abvZUwfGUqmODypRksqbPBTVZqcZVcUTg==
X-Received: by 2002:a05:6214:ac6:b0:880:4e10:462b with SMTP id
 6a1803df08f44-88071097ee8mr83663836d6.10.1762401889014; 
 Wed, 05 Nov 2025 20:04:49 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-880829f7a3asm11293346d6.40.2025.11.05.20.04.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Nov 2025 20:04:48 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v4 0/3] Fix Several Test Failures
Date: Wed,  5 Nov 2025 22:04:24 -0600
Message-ID: <20251106040435.146539-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf35.google.com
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

Q29ycmVjdCBzZXZlcmFsIHRlc3QgZmFpbHVyZXMgb2JzZXJ2ZWQgd2hpbGUgcnVubmluZyBHUlVC
ICdtYWtlIGNoZWNrJwpvbiBEZWJpYW4gMTMuIFRoZSB0ZXN0IGZhaWx1cmVzIGZpeGVkIGhlcmUg
YXJlOgoKMS4gWkZTIFpTVEQgLSBUZXN0IHdhcyBmYWlsaW5nIHpmc190ZXN0IGR1ZSB0byBsYWNr
IG9mIHN1cHBvcnQgaW4KemZzLWZ1c2UgZm9yIHpzdGQgY29tcHJlc3Npb24uIFRoaXMgc3BlY2lm
aWMgdGVzdCBjYXNlIHdhcyBzcGxpdAppbnRvIGEgbmV3IHRlc3QgZmlsZSBhbGxvd2luZyBza2lw
cGluZyAvIGVycm9yaW5nIHRoZSB0ZXN0IGlmIHpzdGQgaXMKbm90IHN1cHBvcnRlZCB0byBhdm9p
ZCBtYXNraW5nIG90aGVyIHBvc3NpYmxlIChmdXR1cmUpIHpmcyB0ZXN0IGZhaWx1cmVzLgoyLiBD
b3JyZWN0IHRlc3QgZmFpbHVyZSBpbiBlcm9mc190ZXN0IGluIG5ld2VyIExpbnV4IGRpc3Ryb3Mg
Y2F1c2VkCmJ5IGEgY2hhbmdlIGluIG1rZnMuZXJvZnMgdG8gbGltaXQgdGhlIG1heGltdW0gZmls
ZSBzeXN0ZW0gbGFiZWwKbGVuZ3RoIHRvIDE1IGNoYXJhY3RlcnMuIFJlZHVjZSB0aGUgbGFiZWwg
dXNlZCBmb3IgdGVzdGluZyB0byB3b3JrCndpdGhpbiB0aGlzIGxpbWl0LgozLiBDb3JyZWN0IHRl
c3QgZmFpbHVyZSBpbiBleHQyMzRfdGVzdCBpbiBuZXdlciBMaW51eCBkaXN0cm9zIGNhdXNlZApi
eSBhIGNoYW5nZSBpbiBlMmZzcHJvZ3MgdGhhdCByZW1vdmVkIHRoZSBhYmlsaXR5IHRvIHNldCAi
dmVyc2lvbiAwIgpleHQyIGZpbGUgc3lzdGVtcyB1c2luZyB0aGUgIi1yIiBmbGFnLiBJbnN0ZWFk
IGEgbmV3IGZsYWcgaXMgYWRkZWQKdG8gc3VwcG9ydCB0aGlzLiBVcGRhdGUgdGhlIHRlc3QgdG8g
c3VwcG9ydCB0aGUgb2xkIG1ldGhvZCBpbiBvbGRlcgpkaXN0cm9zIGFuZCB0aGUgbmV3IG1ldGhv
ZCBpbiBuZXdlciBkaXN0cm9zLgoKQ2hhbmdlcyBzaW5jZSB2MzoKLSBSZWJhc2UgY2hhbmdlcyBh
Z2FpbnN0IGN1cnJlbnQgbWFzdGVyIGJyYW5jaC4KCkNoYW5nZXMgc2luY2UgdjI6Ci0gQ2hhbmdl
IHJldHVybiBjb2RlIGZyb20gNzcgdG8gOTkgaW4genN0ZCB0ZXN0CgpDaGFuZ2VzIHNpbmNlIHYx
OgotIFJlbW92ZSB1bnJlbGF0ZWQgY2hhbmdlcyB0byAuZ2l0aWdub3JlCgpBbmRyZXcgSGFtaWx0
b24gKDMpOgogIHRlc3RzOiBTcGxpdCBaRlMgWlNURCBUZXN0IEludG8gTmV3IEZpbGUKICB0ZXN0
czogQXZvaWQgVGVzdCBGYWlsdXJlIGluIGVyb2ZzIGZvciBsYWJlbCBsZW5ndGgKICB0ZXN0czog
U3VwcG9ydCBDaGFuZ2VkIG1rZnMuZXh0MiBCZWhhdmlvciBmb3IgLXIgRmxhZwoKIC5naXRpZ25v
cmUgICAgICAgICAgICAgICAgICAgfCAgMSArCiBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAgICAg
IHwgIDYgKysrKysrCiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgMTMgKysrKysrKysr
Ky0tLQogdGVzdHMvemZzX3Rlc3QuaW4gICAgICAgICAgICB8ICAxIC0KIHRlc3RzL3pmc196c3Rk
X3Rlc3QuaW4gICAgICAgfCAzMCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDUgZmls
ZXMgY2hhbmdlZCwgNDcgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2Rl
IDEwMDY0NCB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluCgotLSAKMi40My4wCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
