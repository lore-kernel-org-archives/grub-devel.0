Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 154F8C83F1B
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 17:54:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZvTU-0005Be-KV; Thu, 10 Jul 2025 13:54:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uZulP-0002Wy-6g
 for grub-devel@gnu.org; Thu, 10 Jul 2025 13:08:51 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uZulN-0008U5-Jh
 for grub-devel@gnu.org; Thu, 10 Jul 2025 13:08:50 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-450cb2ddd46so7531435e9.2
 for <grub-devel@gnu.org>; Thu, 10 Jul 2025 10:08:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1752167327; x=1752772127; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=iQ9oXnUv8QnCiD0sqVcl8SMsrh/xTPUB74F/yQD7d6Y=;
 b=VCFkq9zKliHYTh1Q4HT+cdR1Zp6ykZlapUi46rnIgTEiYvhPJyiOrE2WSsMXzdnxHt
 zTQxNrsTLWucXBHCufJBFUnin2W0k71S+ve+0aj4VbNxsseoeebbMIAdEJBfg3ed51NB
 wapxLpvMwT24pbQIydF56r+3YOUsgyQ9e1cE3JyQwMaC0VxbIW9Exa0Ok2EB+mzPeKde
 lARBp2txeKn9Xw4XjHmt6ZwKS8oBIaMaJkQQ2HFsdJty9Re0Vys4vehdWCcbBFKNrVcK
 pS54Aa+8AiN2z5peCmMmMiiiFlusNGc5aBlMfoUUUyKT24mo68xOqwrFL4DUeWFKTuUR
 WIBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752167327; x=1752772127;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=iQ9oXnUv8QnCiD0sqVcl8SMsrh/xTPUB74F/yQD7d6Y=;
 b=jpuz09kGgo0bqazZFsqH0ZrksF80Y9o0VjJ+4wOPYn9lsTKL2E5EL/3yRP3DykiiPV
 D9AizZveBjVXWSs+41vWmfetVWUkDGtPPln7dTwvRGYXeqgNVpU7px5/1ew+cFqx5MLg
 qgpinnjjCrwp4ImQ/C0V/4CXZlSaGwdNQ4y/bZ4x9w2nFtzSNHMykW9BPoWUf97c1Ygo
 RGe8WQi0bvFOu5eeFx8hCX1S9IXYc0WqHARS5uTeBfTiFC/Z6a9fDhYbCpoO1GhRiiTO
 CEuUnrMD5of6j5bitvjDDHrjrDGGRQzewMg9d6LpyK/Sgg0uOZcfxeWcnG9XTglJWj1e
 MxiA==
X-Gm-Message-State: AOJu0Yw9mpR5PCrCZkG8eRDwZ1+aZvypoC7gS/MP5CjcLBlij0O9oyak
 1Q6OM15asHOfFbeFdQAFYVE3m47JIRRhP5s5KjrR+WQZZ92FFVU8gs4nJ495wmoNLLQ=
X-Gm-Gg: ASbGnctxEuYdQblQxHO7bQlZ+HtqVghse2XVJMC9WxqWYcLLqKQTVJ5MG6cnDZN/kJ+
 oVfiDHicgyuJMlMwSKW93iUPP4i0PVXEj0JJeydt9DGr/QPZRAxoycpbyUGzjX8ruaQg+lUb6uM
 Y9E5YPt6xtZTeqt9uRvZ2IFOWNtv3+rCvwTQP5TmMEQ1jDy6YwmreC44HfXvY4Dgzm1meoq3cRi
 sJKTqf+BKyjAbDQo7CBtl8GWaDnUoad2l/Da+sm63dVA57J+fG2HN67IZSai2M8tXC6lyRNoYOx
 LfeRkP1qSUB1oBiuopHmplmboFj0IZNGrjBZTWGC+wb3NwMr/6x7F8NDwg6VuXcMwu7QYYsoXm1
 F
X-Google-Smtp-Source: AGHT+IE2TKl+3eBrXdr70n3byI5ztoKazdHMvtjditnjH4TBeiWcf9c+5bvqG2tOJin+42wSUlBv/A==
X-Received: by 2002:a05:600c:4f08:b0:442:dc75:5625 with SMTP id
 5b1f17b1804b1-454d530cb2amr75408215e9.5.1752167327100; 
 Thu, 10 Jul 2025 10:08:47 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.24])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b5e8e26ff9sm2323494f8f.93.2025.07.10.10.08.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Jul 2025 10:08:46 -0700 (PDT)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: [RESEND PATCH] UEFI: Fix several memory leaks of UEFI handles
Date: Thu, 10 Jul 2025 17:06:59 +0000
Message-ID: <20250710170754.668-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Rml4IHBvc3NpYmxlIGFuZCBhYnNvbHV0ZSBtZW1vcnkgbGVha3Mgb2YgImhhbmRsZXMiCnJldHVy
bmVkIGJ5IGdydWJfZWZpX2xvY2F0ZV9oYW5kbGUoKSB1c2luZyBncnViX21hbGxvYygpLgoKU2ln
bmVkLW9mZi1ieTogS2hhbGlkIEFsaSA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KLS0tCiBncnVi
LWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgfCAxICsKIGdydWItY29yZS9jb21tYW5kcy9lZmkv
dHBtLmMgICB8IDIgKysKIGdydWItY29yZS90ZXJtL2VmaS9zZXJpYWwuYyAgICB8IDQgKystLQog
Z3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYyAgICAgIHwgMiArLQogNCBmaWxlcyBjaGFuZ2VkLCA2
IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2VmaS9sc2VmaS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCmluZGV4
IDdiODMxNmQ0MS4uZjRjMTAzOTJkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZp
L2xzZWZpLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCkBAIC0xMjksNiAr
MTI5LDcgQEAgZ3J1Yl9jbWRfbHNlZmkgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9f
ICgodW51c2VkKSksCiAKICAgICB9CiAKKyAgZ3J1Yl9mcmVlIChoYW5kbGVzKTsKICAgcmV0dXJu
IDA7CiB9CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvdHBtLmMgYi9ncnVi
LWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCmluZGV4IGNiYWM2OTg2Ni4uY2IzOWI3YmJhIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCisrKyBiL2dydWItY29yZS9jb21t
YW5kcy9lZmkvdHBtLmMKQEAgLTExMiw2ICsxMTIsNyBAQCBncnViX3RwbV9oYW5kbGVfZmluZCAo
Z3J1Yl9lZmlfaGFuZGxlX3QgKnRwbV9oYW5kbGUsCiAgICAgICBncnViX3RwbV92ZXJzaW9uID0g
MTsKICAgICAgICpwcm90b2NvbF92ZXJzaW9uID0gMTsKICAgICAgIGdydWJfZHByaW50ZiAoInRw
bSIsICJUUE0gaGFuZGxlIEZvdW5kLCB2ZXJzaW9uOiAxXG4iKTsKKyAgICAgIGdydWJfZnJlZSAo
aGFuZGxlcyk7CiAgICAgICByZXR1cm4gMTsKICAgICB9CiAKQEAgLTEyNCw2ICsxMjUsNyBAQCBn
cnViX3RwbV9oYW5kbGVfZmluZCAoZ3J1Yl9lZmlfaGFuZGxlX3QgKnRwbV9oYW5kbGUsCiAgICAg
ICBncnViX3RwbV92ZXJzaW9uID0gMjsKICAgICAgICpwcm90b2NvbF92ZXJzaW9uID0gMjsKICAg
ICAgIGdydWJfZHByaW50ZiAoInRwbSIsICJUUE0gaGFuZGxlIEZvdW5kLCB2ZXJzaW9uOiAyXG4i
KTsKKyAgICAgIGdydWJfZnJlZSAoaGFuZGxlcyk7CiAgICAgICByZXR1cm4gMTsKICAgICB9CiAK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL2VmaS9zZXJpYWwuYyBiL2dydWItY29yZS90ZXJt
L2VmaS9zZXJpYWwuYwppbmRleCA1ZGZkMmQ4NmMuLmU0MDliOGQ1ZSAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL3Rlcm0vZWZpL3NlcmlhbC5jCisrKyBiL2dydWItY29yZS90ZXJtL2VmaS9zZXJpYWwu
YwpAQCAtMTY5LDEzICsxNjksMTMgQEAgZ3J1Yl9lZmlzZXJpYWxfaW5pdCAodm9pZCkKIAogICAg
ICAgcG9ydCA9IGdydWJfemFsbG9jIChzaXplb2YgKCpwb3J0KSk7CiAgICAgICBpZiAoIXBvcnQp
Ci0JcmV0dXJuOworCWJyZWFrOwogCiAgICAgICBwb3J0LT5uYW1lID0gZ3J1Yl9tYWxsb2MgKHNp
emVvZiAoImVmaVhYWFhYWFhYWFhYWFhYWFhYWFhYIikpOwogICAgICAgaWYgKCFwb3J0LT5uYW1l
KQogCXsKIAkgIGdydWJfZnJlZSAocG9ydCk7Ci0JICByZXR1cm47CisJICBicmVhazsKIAl9CiAg
ICAgICBncnViX3NucHJpbnRmIChwb3J0LT5uYW1lLCBzaXplb2YgKCJlZmlYWFhYWFhYWFhYWFhY
WFhYWFhYWCIpLAogCQkgICAgICJlZmklZCIsIG51bV9zZXJpYWwrKyk7CmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jIGIvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYwppbmRl
eCA5NDUyZjVlNTguLjFhZDJlNzA5ZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9n
b3AuYworKysgYi9ncnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jCkBAIC05NCw3ICs5NCw3IEBAIGNo
ZWNrX3Byb3RvY29sICh2b2lkKQogICBnb3BfaGFuZGxlID0gMDsKIAogICBncnViX2RwcmludGYg
KCJ2aWRlbyIsICJHT1A6IG5vIHVzYWJsZSBtb2RlXG4iKTsKLQorICBncnViX2ZyZWUgKGhhbmRs
ZXMpOwogICByZXR1cm4gMDsKIH0KIAotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
