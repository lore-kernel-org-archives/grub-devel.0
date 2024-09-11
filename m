Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 85889EE4983
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:42:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJqz-0002FX-A4; Wed, 11 Sep 2024 05:41:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqv-0001vI-82
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:34 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqs-0006Qu-5A
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:32 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2f752d9ab62so61968401fa.3
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:41:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047688; x=1726652488; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=bG35sRFTANCAXSgq8gDuwFhDAH7w6asgjfsdm7oJshU=;
 b=AY6rbmmM6So0qH1Bigo15oqtEG5e6KsjjRfc5zfu7hx8rS6vdXbDevE1PiPTJYpST/
 ljGrVPAg1Q2jB52aSfVZ0z65p8JNv2sonRXgD5kBAAcSdYGO/ZvF9RFeqy8iOB/iPHoM
 7KBlfhW4BYle4uJkwNoWtqYGNPRXSbvgLCFfyWpBjJ74xSbmhFWE8ayUfTAj19msHTe1
 Tsyvr9RDu/grGNYhGCztNEJbov9KFvRe+aBpK+QBwxYwB6suFnin+MSJ/Jc+6ftESANb
 SWp43q6Z1XyzSELxF+engoX/J4dfQGMu1Naui1c33tUDNZiYOL45G4SlqQpfvg9JJLo+
 iXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047688; x=1726652488;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=bG35sRFTANCAXSgq8gDuwFhDAH7w6asgjfsdm7oJshU=;
 b=Z5KzDafa2Q3kwgc8k+gpQCbUVSSrOD6LqiXiQWzbLWj7I4D6n3bsYSJmYMteWFUaMu
 7YE4h62Hj/1zsHprgB3SIX9RM48wfBuZCohjSWvzl2zONgDLBnwapSux7KtBTrtuONSA
 1TddrzzxD6XsGJXVI8Fv2MqdbydWDvy8xTX3UHiS+TR3DKjrByFvWqjyCqXBnt5PqaPK
 6c3EKEVPxGU0KDchsWvdud8qxrTDxPq05u2xBP1sLlW82YZMELIpO6LvZ3Zox1Ca0kXj
 ztEqxjl9xAyBXMyOUJ0OM/KeHQb/0/+4PC012hv4EkMEMqME73Rz775uHvK0XliQcIHj
 hp2g==
X-Gm-Message-State: AOJu0YzW3CPo7QfjKtq91ez1A+dBIA9cdCHOHs9Pk51P5WdIng3nkk5K
 bH9KBZhMlRF5ETJhLk023ovBZo2tS5u1SAgSBvURsc5X+SrvMGqhy/mB1Q==
X-Google-Smtp-Source: AGHT+IF5l67sw/yI3XpTCNpRPeSH7qugSbni2Gj7CQvnonV+yFSsPudXjwzKXhfnYJgOFqDxAqClng==
X-Received: by 2002:a05:651c:502:b0:2f5:487:e87a with SMTP id
 38308e7fff4ca-2f75b892283mr69060221fa.18.1726047687903; 
 Wed, 11 Sep 2024 02:41:27 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-2f75c0b203bsm14826141fa.136.2024.09.11.02.41.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:41:27 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 1/8] riscv64: Support riscv_align relocations
Date: Wed, 11 Sep 2024 12:41:18 +0300
Message-Id: <20240911094125.1813-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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

VGhleSBhcmUgcHVyZWx5IGZvciBvcHRpbWl6YXRpb24sIHNvIG5vIG5lZWQgdG8gZG8gYW55dGhp
bmcuCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KLS0tCiBncnViLWNvcmUva2Vybi9yaXNjdi9kbC5jIHwgMSArCiB1dGlsL2dydWItbWtpbWFn
ZXh4LmMgICAgIHwgMiArKwogMiBmaWxlcyBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUva2Vybi9yaXNjdi9kbC5jIGIvZ3J1Yi1jb3JlL2tlcm4vcmlzY3Yv
ZGwuYwppbmRleCA4OTY2NTNiYjQuLmM0N2RiNjk1OSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tl
cm4vcmlzY3YvZGwuYworKysgYi9ncnViLWNvcmUva2Vybi9yaXNjdi9kbC5jCkBAIC0zMjksNiAr
MzI5LDcgQEAgZ3J1Yl9hcmNoX2RsX3JlbG9jYXRlX3N5bWJvbHMgKGdydWJfZGxfdCBtb2QsIHZv
aWQgKmVoZHIsCiAJICBicmVhazsKIAogCWNhc2UgUl9SSVNDVl9SRUxBWDoKKwljYXNlIFJfUklT
Q1ZfQUxJR046CiAJICBicmVhazsKIAlkZWZhdWx0OgogCSAgewpkaWZmIC0tZ2l0IGEvdXRpbC9n
cnViLW1raW1hZ2V4eC5jIGIvdXRpbC9ncnViLW1raW1hZ2V4eC5jCmluZGV4IGU1MGIyOTUzMy4u
ZjkxNThlZGRhIDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtpbWFnZXh4LmMKKysrIGIvdXRpbC9n
cnViLW1raW1hZ2V4eC5jCkBAIC0xNDc3LDYgKzE0NzcsNyBAQCBTVUZGSVggKHJlbG9jYXRlX2Fk
ZHJzKSAoRWxmX0VoZHIgKmUsIHN0cnVjdCBzZWN0aW9uX21ldGFkYXRhICpzbWQsCiAJCSAgICAg
fQogCQkgICAgIGJyZWFrOwogCQkgICBjYXNlIFJfUklTQ1ZfUkVMQVg6CisJCSAgIGNhc2UgUl9S
SVNDVl9BTElHTjoKIAkJICAgICBicmVhazsKIAkJICAgZGVmYXVsdDoKIAkJICAgICBncnViX3V0
aWxfZXJyb3IgKF8oInJlbG9jYXRpb24gMHgleCBpcyBub3QgaW1wbGVtZW50ZWQgeWV0IiksCkBA
IC0xODkxLDYgKzE4OTIsNyBAQCB0cmFuc2xhdGVfcmVsb2NhdGlvbl9wZSAoc3RydWN0IHRyYW5z
bGF0ZV9jb250ZXh0ICpjdHgsCiAJICB9CiAJICBicmVhazsKIAljYXNlIFJfUklTQ1ZfUkVMQVg6
CisJY2FzZSBSX1JJU0NWX0FMSUdOOgogCSAgYnJlYWs7CiAJZGVmYXVsdDoKIAkgIGdydWJfdXRp
bF9lcnJvciAoXygicmVsb2NhdGlvbiAweCV4IGlzIG5vdCBpbXBsZW1lbnRlZCB5ZXQiKSwKLS0g
CjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
