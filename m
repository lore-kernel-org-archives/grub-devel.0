Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D69CC369D2
	for <grub-devel@archiver.kernel.org>; Mon, 21 Apr 2025 15:56:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u6tVA-0008B7-Jb; Mon, 21 Apr 2025 11:56:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adrianox@gmail.com>)
 id 1u6t8P-0002WC-Jp
 for grub-devel@gnu.org; Mon, 21 Apr 2025 11:32:37 -0400
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adrianox@gmail.com>)
 id 1u6t8N-0004hE-LT
 for grub-devel@gnu.org; Mon, 21 Apr 2025 11:32:37 -0400
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-7376dd56eccso4185618b3a.0
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 08:32:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745249554; x=1745854354; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yMKKSB0Dp8eXV8l1e/ZBLXQFUckwbRYS4taof1lgpy8=;
 b=iGJu60NKHZ6NmmfW8t+UfaVleiIp8InZzji45FdrsUbKUOAUJCARIuFLcPbOTaoSmS
 kawPIrEv3IIeTMzPyNufZTcznObayediswAk4zs9zf5wAMvonjhJzgw97TsWV6N9VG3J
 clAjsR55jwVopTW94ro91D+1+ipQwWn8Pe0P1rBOFEM7FHU3gw/+t6ZyeKvvDkWB94cD
 VaXsvGj6SctavvHUPhCFhWuKkGzkXQq8VvTEgyRdU0Vdex+uGu8LNb0p52/QxnswmKoL
 rGnFitDkcbW9Lt5ds/8XwGjPCZ+YOyexr9VlB+VEPChZ7SWgkmcL5w1EN6HEKQronSR0
 7O5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745249554; x=1745854354;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=yMKKSB0Dp8eXV8l1e/ZBLXQFUckwbRYS4taof1lgpy8=;
 b=GMGy3ihHoNSpVs89vkUcWqT/NcKTJw42QNnjW2NbARmTEo9MzqyFzO9ajr8bBgmC4m
 eLivU/hwweZmqixY4Xud3SUfsZllrXy/iWmTmjEuow1jyBEjpdbByi97fcWCvxJK3C+1
 TEmxObbPtTbnTqd1AlICB/OoqsSXVKkIyiG7/dBWHP2WR3i+ftTDjWqatgTO4+9Vn1TR
 MFI5ysojs494z872BJY8DuC8d6ZlFgrhzSp6HeJxj/W392i5l4/6RVOivN3bc94Wkbkv
 X414PI6U/5uH3+gjhB2JyCO05Vzzxy7HUnSJ5+ITaxWJ6MWb7dlhbzfUPcUuVLLMVqFw
 sYWg==
X-Gm-Message-State: AOJu0Yy3Qg33ntW5h7owz7AOkpiOouzRuXqhh7HZeMq+TG3CyISqx3FI
 PnaFV1GaspmGQtbYttheD/nzd/zl0UfN0tLN77RjmrZfLKkgBAgS9J/YYA==
X-Gm-Gg: ASbGncvzYSSLj0KRQJUzjcIU8oahdEEgjqIvD9hOyR5LMpH5IuG6UX41jFrdvK1RRB7
 G+uWuLLtoNBUmOT6sxuI5R+niaCpvUBW0b98U+ksX2DIVzxhycobsBfhBKfV6Qa6zDsuDkbwTg7
 N2ukcpJ6ruNcOvSPyFuDbmu+api6m4+NsY/bnCHVGJJlIJZ8LUUQXemToOefjsquThN2Q0W/PPu
 V2Tu+fIBMkoSVHX6CntfIfl0Jo2AxkEPtvxsK2pyiyl0liEFqNxk5xA1r+DqrwgLFiZwEWgJbMW
 z5iL+dYuwjdZApWWQ/er98rAM16TT5ymCg/9QJY47ePfm550NQ==
X-Google-Smtp-Source: AGHT+IFZsbFz5Z+sUR6B3zjHoB8zCLXEe34JQWtUoyr/5UCTnqItIq3XqUmkC8uzVHVKs4NkvSRaTw==
X-Received: by 2002:a17:90b:2d0d:b0:2ee:8427:4b02 with SMTP id
 98e67ed59e1d1-3087bbbddc7mr17434639a91.28.1745249553777; 
 Mon, 21 Apr 2025 08:32:33 -0700 (PDT)
Received: from adriano.. ([190.215.87.40]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3087e224a06sm6715835a91.46.2025.04.21.08.32.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Apr 2025 08:32:33 -0700 (PDT)
From: Adriano Cordova <adrianox@gmail.com>
X-Google-Original-From: Adriano Cordova <adriano.cordova@canonical.com>
To: grub-devel@gnu.org
Cc: Adriano Cordova <adriano.cordova@canonical.com>
Subject: [PATCH 1/2] kern/efi/mm.c: Add optional range check
Date: Mon, 21 Apr 2025 11:33:09 -0400
Message-ID: <20250421153310.1639775-2-adriano.cordova@canonical.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20250421153310.1639775-1-adriano.cordova@canonical.com>
References: <20250421153310.1639775-1-adriano.cordova@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=adrianox@gmail.com; helo=mail-pf1-x429.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Apr 2025 11:56:07 -0400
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

QWRkIHRoZSBmbGFnIEdSVUJfTU1fQUREX1JFR0lPTl9JTl9SQU5HRSBmb3IgdGhlIGdydWIgbWVt
b3J5CmFsbG9jYXRvciBmb3IgaXQgdG8gYWxsb2NhdGUgbWVtb3J5IG9ubHkgaW4gYSBzcGFuIG9m
CkRFRkFVTFRfTUFYX0NPTUJJTkVEX1NJWkUgYXJvdW5kIHdoZXJlIEVGSSBsb2FkZWQgZ3J1Yi4K
ClNpZ25lZC1vZmYtYnk6IEFkcmlhbm8gQ29yZG92YSA8YWRyaWFuby5jb3Jkb3ZhQGNhbm9uaWNh
bC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMgfCA1NiArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKy0tLQogaW5jbHVkZS9ncnViL21tLmggICAgICAgfCAgMSAr
CiAyIGZpbGVzIGNoYW5nZWQsIDUzIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMgYi9ncnViLWNvcmUva2Vybi9lZmkvbW0u
YwppbmRleCBkZjIzOGIxNjUuLjQ3Y2QyOTdhNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4v
ZWZpL21tLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMKQEAgLTQxLDYgKzQxLDkgQEAK
IC8qIFRoZSBkZWZhdWx0IGhlYXAgc2l6ZSBmb3IgR1JVQiBpdHNlbGYgaW4gYnl0ZXMuICAqLwog
I2RlZmluZSBERUZBVUxUX0hFQVBfU0laRQkweDIwMDAwMDAKIAorLyogVGhlIGRlZmF1bHQgY29t
YmluZWQgc2l6ZSBvZiBpbWFnZSBhbmQgYWxsb2NhdGVkIG1lbW9yeSByZWdpb25zICovCisjZGVm
aW5lIERFRkFVTFRfTUFYX0NPTUJJTkVEX1NJWkUgMHg4MDAwMDAwMFVMTCAgLyogMiBHaUIgKi8K
Kwogc3RhdGljIHZvaWQgKmZpbmlzaF9tbWFwX2J1ZiA9IDA7CiBzdGF0aWMgZ3J1Yl9lZmlfdWlu
dG5fdCBmaW5pc2hfbW1hcF9zaXplID0gMDsKIHN0YXRpYyBncnViX2VmaV91aW50bl90IGZpbmlz
aF9rZXkgPSAwOwpAQCAtNDg3LDYgKzQ5MCwzOCBAQCBmaWx0ZXJfbWVtb3J5X21hcCAoZ3J1Yl9l
ZmlfbWVtb3J5X2Rlc2NyaXB0b3JfdCAqbWVtb3J5X21hcCwKICAgcmV0dXJuIGZpbHRlcmVkX2Rl
c2M7CiB9CiAKK3N0YXRpYyBncnViX2Vycl90CitjaGVja19yYW5nZSAoZ3J1Yl9lZmlfcGh5c2lj
YWxfYWRkcmVzc190IHJlZ2lvbl9zdGFydCwgZ3J1Yl9lZmlfdWludDY0X3QgcGFnZXMpCit7Cisg
IGdydWJfZWZpX2xvYWRlZF9pbWFnZV90ICppbWFnZTsKKyAgZ3J1Yl9lZmlfcGh5c2ljYWxfYWRk
cmVzc190IHJlZ2lvbl9lbmQ7CisgIGdydWJfZWZpX3BoeXNpY2FsX2FkZHJlc3NfdCByYW5nZV9z
dGFydCwgcmFuZ2VfZW5kOworICBzdGF0aWMgZ3J1Yl9lZmlfcGh5c2ljYWxfYWRkcmVzc190IGlt
YWdlX3N0YXJ0OworICBzdGF0aWMgZ3J1Yl9lZmlfcGh5c2ljYWxfYWRkcmVzc190IGltYWdlX2Vu
ZDsKKworICBpZiAoIWltYWdlX3N0YXJ0KQorICB7CisgICAgaW1hZ2UgPSBncnViX2VmaV9nZXRf
bG9hZGVkX2ltYWdlIChncnViX2VmaV9pbWFnZV9oYW5kbGUpOworICAgIGlmICghaW1hZ2UpCisg
ICAgICByZXR1cm4gMDsKKyAgICBpbWFnZV9zdGFydCA9IChncnViX2VmaV9waHlzaWNhbF9hZGRy
ZXNzX3QpIChncnViX2FkZHJfdCkgaW1hZ2UtPmltYWdlX2Jhc2U7CisgICAgaW1hZ2VfZW5kID0g
aW1hZ2Vfc3RhcnQgKyBpbWFnZS0+aW1hZ2Vfc2l6ZTsKKyAgfQorCisgIHJlZ2lvbl9lbmQgPSBy
ZWdpb25fc3RhcnQgKyBQQUdFU19UT19CWVRFUyhwYWdlcyk7CisKKyAgcmFuZ2Vfc3RhcnQgPSAo
aW1hZ2Vfc3RhcnQgPCByZWdpb25fc3RhcnQpID8gaW1hZ2Vfc3RhcnQgOiByZWdpb25fc3RhcnQ7
CisgIHJhbmdlX2VuZCA9IChpbWFnZV9lbmQgPiByZWdpb25fZW5kKSA/IGltYWdlX2VuZCA6IHJl
Z2lvbl9lbmQ7CisKKyAgaWYgKChyYW5nZV9lbmQgLSByYW5nZV9zdGFydCkgPiBERUZBVUxUX01B
WF9DT01CSU5FRF9TSVpFKQorICAgIHJldHVybiBHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZOworCisg
IGltYWdlX3N0YXJ0ID0gcmFuZ2Vfc3RhcnQ7CisgIGltYWdlX2VuZCA9IHJhbmdlX2VuZDsKKwor
ICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKK30KKwogLyogQWRkIG1lbW9yeSByZWdpb25zLiAgKi8K
IHN0YXRpYyBncnViX2Vycl90CiBhZGRfbWVtb3J5X3JlZ2lvbnMgKGdydWJfZWZpX21lbW9yeV9k
ZXNjcmlwdG9yX3QgKm1lbW9yeV9tYXAsCkBAIC00OTYsNiArNTMxLDcgQEAgYWRkX21lbW9yeV9y
ZWdpb25zIChncnViX2VmaV9tZW1vcnlfZGVzY3JpcHRvcl90ICptZW1vcnlfbWFwLAogCQkgICAg
dW5zaWduZWQgaW50IGZsYWdzKQogewogICBncnViX2VmaV9tZW1vcnlfZGVzY3JpcHRvcl90ICpk
ZXNjOworICBncnViX2Vycl90IGVycjsKIAogICBmb3IgKGRlc2MgPSBtZW1vcnlfbWFwOwogICAg
ICAgIGRlc2MgPCBtZW1vcnlfbWFwX2VuZDsKQEAgLTUxMiwxMCArNTQ4LDIyIEBAIGFkZF9tZW1v
cnlfcmVnaW9ucyAoZ3J1Yl9lZmlfbWVtb3J5X2Rlc2NyaXB0b3JfdCAqbWVtb3J5X21hcCwKIAlj
b250aW51ZTsKIAogICAgICAgaWYgKHBhZ2VzID4gcmVxdWlyZWRfcGFnZXMpCi0JewotCSAgc3Rh
cnQgKz0gUEFHRVNfVE9fQllURVMgKHBhZ2VzIC0gcmVxdWlyZWRfcGFnZXMpOwotCSAgcGFnZXMg
PSByZXF1aXJlZF9wYWdlczsKLQl9CisgICAgICB7CisgICAgICAgIHN0YXJ0ICs9IFBBR0VTX1RP
X0JZVEVTIChwYWdlcyAtIHJlcXVpcmVkX3BhZ2VzKTsKKyAgICAgICAgaWYgKChmbGFncyAmIEdS
VUJfTU1fQUREX1JFR0lPTl9JTl9SQU5HRSkgJiYgY2hlY2tfcmFuZ2Uoc3RhcnQsIHJlcXVpcmVk
X3BhZ2VzKSkKKyAgICAgICAgICB7CisgICAgICAgICAgICBzdGFydCAtPSBQQUdFU19UT19CWVRF
UyAocGFnZXMgLSByZXF1aXJlZF9wYWdlcyk7CisgICAgICAgICAgICBlcnIgPSBjaGVja19yYW5n
ZShzdGFydCwgcmVxdWlyZWRfcGFnZXMpOworICAgICAgICAgIH0KKyAgICAgICAgcGFnZXMgPSBy
ZXF1aXJlZF9wYWdlczsKKyAgICAgIH0gZWxzZSB7CisgICAgICAgIGlmICgoZmxhZ3MgJiBHUlVC
X01NX0FERF9SRUdJT05fSU5fUkFOR0UpKQorICAgICAgICAgIGVyciA9IGNoZWNrX3JhbmdlKHN0
YXJ0LCByZXF1aXJlZF9wYWdlcyk7CisgICAgICB9CisKKyAgICAgIGlmIChlcnIgIT0gR1JVQl9F
UlJfTk9ORSkKKyAgICAgICAgcmV0dXJuIGVycjsKKwogCiAgICAgICBhZGRyID0gZ3J1Yl9lZmlf
YWxsb2NhdGVfcGFnZXNfcmVhbCAoc3RhcnQsIHBhZ2VzLAogCQkJCQkgICBHUlVCX0VGSV9BTExP
Q0FURV9BRERSRVNTLApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL21tLmggYi9pbmNsdWRlL2dy
dWIvbW0uaAppbmRleCA1MWVjMGI4ZjkuLjlhMGM5OWI5OSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9n
cnViL21tLmgKKysrIGIvaW5jbHVkZS9ncnViL21tLmgKQEAgLTMxLDYgKzMxLDcgQEAKIAogI2Rl
ZmluZSBHUlVCX01NX0FERF9SRUdJT05fTk9ORSAgICAgICAgMAogI2RlZmluZSBHUlVCX01NX0FE
RF9SRUdJT05fQ09OU0VDVVRJVkUgKDEgPDwgMCkKKyNkZWZpbmUgR1JVQl9NTV9BRERfUkVHSU9O
X0lOX1JBTkdFICgxIDw8IDEpCiAKIC8qCiAgKiBGdW5jdGlvbiB1c2VkIHRvIHJlcXVlc3QgbWVt
b3J5IHJlZ2lvbnMgb2YgYGdydWJfc2l6ZV90YCBieXRlcy4gVGhlIHNlY29uZAotLSAKMi40OC4x
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
