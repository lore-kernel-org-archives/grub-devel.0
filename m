Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B42EC25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:04:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gOA-0003Br-Eh; Thu, 16 May 2024 15:03:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gO8-0003Bf-Ni
 for grub-devel@gnu.org; Thu, 16 May 2024 15:03:36 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gO7-0000E9-3r
 for grub-devel@gnu.org; Thu, 16 May 2024 15:03:36 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-a59c448b44aso371909566b.2
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:03:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715886213; x=1716491013; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=8yunltnZUyViwNJTRgBMRuwZpwZEAXL82StzF9Kl2jc=;
 b=McxVL1FcXQkhrq8vttl+QiqkkWTpSTQYrYDUhF8UOk4JgvoMW+Q5J7YHK9xefudbbK
 uxqdK40UcsISzWuJs09Knr7TezfK5Fx1g418RCSCJVcZE+YeVGhKIoOpU3sdvqFARhOW
 W1z9GubbFi6xBDWRyu/bk9oNYA+TU65pJYNUgA6eF79os2y1nDmuZtjAu6mSoTtDklwh
 0MPQekDsyYaW5E+XJ0HfIyaBDAGGdfTCnVmbCxAb8Fh9V+J9lZcPplh2J16Pv5gVBiUH
 WGo6GMfugLhzUIGQ/cRnYCv9jcgiMFedgAq5Dr3S//Aj27xbZZ76fsNfVrdReh9GuXZy
 FYRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715886213; x=1716491013;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=8yunltnZUyViwNJTRgBMRuwZpwZEAXL82StzF9Kl2jc=;
 b=sh9WoZNlUkdByA0ua8d+ld0nkj9VhESFAYUxUVtlVko0G/0jtfZlNtsxUwMvsi1Jcq
 mP69yY4nU6ojE8BnGHk898r0TI4EhPPh9hwOC6z6EYLy2yGKGD3fmeb8IqBvMMhqizlx
 QKTWS8p9uNOTqT4RR8TyEagm6Rx8WwKGTY7Ift65TPmRyGxTXz95ddZIiiIbKlVvDXKS
 R4PcEISxnPTXKt0HWtI9g68CWcX6ZtX4meEZXXwcI2ph1ggqXyL8Ta27LkZMS1FKAWqr
 EyG1QpnEzlAayhjqaxoSteDCGlnQjWqehcIqSTSIiuge7s1RIMBD+CATOxOTgWp6II8B
 Wl1w==
X-Gm-Message-State: AOJu0YzjxZHUbQFWp2Z/7zS8JfSJBwr27P5tbcSjZTeeOGAX+e+QVr9O
 UXZy1UR8mbaY1/AZ9eYZ/CkMPYW2DxhuaOhHt9FP0Sjo4GV0HmvZgBJTxwyg
X-Google-Smtp-Source: AGHT+IEERdRLW98O7Zt/S9i24QLksT/WjyakbfKGFd6hD5LLof1uEPC3J/Kmeh1roXujs6ko6E4cog==
X-Received: by 2002:a17:907:7663:b0:a5c:df23:8c86 with SMTP id
 a640c23a62f3a-a5cdf238fdbmr257638166b.49.1715886212921; 
 Thu, 16 May 2024 12:03:32 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a17b17f0dsm1009946966b.211.2024.05.16.12.03.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 12:03:32 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] Add Fedora-specific font paths
Date: Thu, 16 May 2024 22:03:29 +0300
Message-Id: <20240516190329.3479-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x631.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogY29uZmlndXJlLmFjIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCsp
LCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5h
YwppbmRleCA4NGEyMDJjNmUuLmM3NmEyOWFmNCAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisr
KyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTg0Nyw3ICsxODQ3LDcgQEAgaWYgdGVzdCAieCR3aXRoX2Rl
amF2dWZvbnQiID0geDsgdGhlbgogICAjIHNlYXJjaCBpbiB3ZWxsLWtub3duIGRpcmVjdG9yaWVz
CiAgIGlmIHRlc3QgeCIkc3RhcmZpZWxkX2V4Y3VzZSIgPSB4OyB0aGVuCiAgICAgIGZvciBleHQg
aW4gcGNmIHBjZi5neiBiZGYgYmRmLmd6IHR0ZiB0dGYuZ3o7IGRvCi0gICAgICAgZm9yIGRpciBp
biAuIC91c3Ivc3JjIC91c3Ivc2hhcmUvZm9udHMvWDExL21pc2MgL3Vzci9zaGFyZS9mb250cy90
cnVldHlwZS90dGYtZGVqYXZ1IC91c3Ivc2hhcmUvZm9udHMvZGVqYXZ1IC91c3Ivc2hhcmUvZm9u
dHMvdHJ1ZXR5cGUgL3Vzci9wa2cvc2hhcmUvZm9udHMvWDExL1RURiAvdXNyL2xvY2FsL3NoYXJl
L2ZvbnRzL2RlamF2dSAvdXNyL1gxMVI2L2xpYi9YMTEvZm9udHMvVFRGOyBkbworICAgICAgIGZv
ciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUv
Zm9udHMvdHJ1ZXR5cGUvdHRmLWRlamF2dSAvdXNyL3NoYXJlL2ZvbnRzL2RlamF2dSAvdXNyL3No
YXJlL2ZvbnRzL3RydWV0eXBlIC91c3IvcGtnL3NoYXJlL2ZvbnRzL1gxMS9UVEYgL3Vzci9sb2Nh
bC9zaGFyZS9mb250cy9kZWphdnUgL3Vzci9YMTFSNi9saWIvWDExL2ZvbnRzL1RURiAvdXNyL3No
YXJlL2ZvbnRzL2RlamF2dS1zYW5zLWZvbnRzOyBkbwogICAgICAgICAgIGlmIHRlc3QgLWYgIiRk
aXIvRGVqYVZ1U2Fucy4kZXh0IjsgdGhlbgogICAgICAgICAgICAgREpWVV9GT05UX1NPVVJDRT0i
JGRpci9EZWphVnVTYW5zLiRleHQiCiAgICAgICAgICAgICBicmVhayAyCkBAIC0xODc1LDcgKzE4
NzUsNyBAQCBBQ19BUkdfV0lUSChbdW5pZm9udF0sCiAKIGlmIHRlc3QgIngkd2l0aF91bmlmb250
IiA9IHg7IHRoZW4KICAgIyBzZWFyY2ggaW4gd2VsbC1rbm93biBkaXJlY3RvcmllcwotICBmb3Ig
ZXh0IGluIHBjZiBwY2YuZ3ogYmRmIGJkZi5neiB0dGYgdHRmLmd6OyBkbworICBmb3IgZXh0IGlu
IHBjZiBwY2YuZ3ogYmRmIGJkZi5neiB0dGYgdHRmLmd6IG90ZiBvdGYuZ3o7IGRvCiAgICAgZm9y
IGRpciBpbiAuIC91c3Ivc3JjIC91c3Ivc2hhcmUvZm9udHMvWDExL21pc2MgL3Vzci9zaGFyZS9m
b250cy91bmlmb250IC91c3Ivc2hhcmUvZm9udHMvdW5pIC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5
cGUvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL21pc2MgL3Vzci9wa2cvc2hhcmUvZm9udHMvWDEx
L21pc2MgL3Vzci9sb2NhbC9zaGFyZS9mb250cy9nbnUtdW5pZm9udCAvdXNyL2xvY2FsL3NoYXJl
L2ZvbnRzL3VuaWZvbnQ7IGRvCiAgICAgICBpZiB0ZXN0IC1mICIkZGlyL3VuaWZvbnQuJGV4dCI7
IHRoZW4KICAgICAgICAgbWQ1PSIkKG1kNXN1bSAiJGRpci91bmlmb250LiRleHQifGF3ayAneyBw
cmludCAkMTsgfScpIgotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
