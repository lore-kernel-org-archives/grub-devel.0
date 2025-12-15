Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3493AD5B84D
	for <grub-devel@archiver.kernel.org>; Mon, 15 Dec 2025 17:15:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vVC9g-0007Sh-2S; Mon, 15 Dec 2025 12:14:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1vVBxl-0000Hg-R6
 for grub-devel@gnu.org; Mon, 15 Dec 2025 12:02:23 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1vVBxh-0004nV-Fj
 for grub-devel@gnu.org; Mon, 15 Dec 2025 12:02:20 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-b736ffc531fso754617666b.1
 for <grub-devel@gnu.org>; Mon, 15 Dec 2025 09:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1765818127; x=1766422927; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=iQ9oXnUv8QnCiD0sqVcl8SMsrh/xTPUB74F/yQD7d6Y=;
 b=LfXSupemR0nmhlWreaOVZvVvbKgUVrxY9qwPw6zyemlzBniPE0H1yE6H32ROiaXCvP
 8/7rH3WSK4XCQ5j9kZzTRss2LZR44NdfCirKuNN8N4GK+eaSWgCYbLpEExTqp0kjLsrK
 nQSNZOMkZAKEThBt0TavvUQYgkYQ1oTTT5mMTjoCv2aW/s7Z68uZ/DoNIozNVabzNVHU
 C9oLSxP/5vt8wuv5L0bWpHfY12TE1gjEdJng1BkDy0Fmcq4xGZTFKLpCDpRDvt2RZ2XB
 eAGx0sROQ/nySbXOTE/sD/5jzXvpBhKGo3o5KSUQzFFNQF/6GC4wIy9blGQahj9noKHe
 DKoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765818127; x=1766422927;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=iQ9oXnUv8QnCiD0sqVcl8SMsrh/xTPUB74F/yQD7d6Y=;
 b=rAScCOVPbdMJLYWM4nAgnwlz1FR8oMe4ZsaZ2Ikc02HNZw2hJ7V1BrWHkE4rgo7E/U
 p1xP/kx7eatlv0K9wg6CY0Ds77aYhmtpLMCV3nd4uJ7WRjN2zKE34eGf+mD3fTa9+mue
 +w29h9+O/X+7GItYauZPT+ER4zqBfcVQ6I+TsZjPsPtqJw7W1ZUvI6J28CtySAAKANuD
 +Qn84vJCJ30EKHKtqIOZOOZpyiQSyqHgji4EkMAGiPd7mMK6Rq1EEbBgK+vMBvcaOkhC
 uGjHWHMLWC0BZ5NmWqWkRoyQ7413AqDT0ygh9zSUIhiRGXV1lpOUwZiUkau9Qw6kkmy5
 dk7A==
X-Gm-Message-State: AOJu0YwjmESZ9wpaYnTmBoIqOetgiDFgr3jfbnFDGnCWk2h7nTEZeDbR
 y+1NkF/EkEvDiRHBxtDL7SJVzjPZvILqbghfkFJd7yt6niUCSH066ZohEqpCS1IO3j4=
X-Gm-Gg: AY/fxX57B0OYzszKWJK932DJQtmYMjZ5zOenbFgtdalgsDnqY3exHLJj6yzSM1zIx8r
 +7BKR2x21yUrWeBdjvp3kYVKrN5w0qfSeqYQn4jwqOcO8c5kyYcBkgXQYDUQ0UxOlN5u2DcTw1+
 po/UozLZVRYcvSZYuX5CHM0mxf08G+Ul3SZ27C2ou1Uc89G7o21PuBN4CLlse4f7LeJfR6Bwnbj
 3dn9Wb87iOlrsVzNs1nyG5Fgpgx/+vNIUDEAPvftfxAy2DvtK4tvwBYm/oRWywJRHoq8ik9CXqq
 oc1fo/9NvzGqLQRe3MHHFvdXKZUbQkvr2igWDIuD4d4x+06LWL8Ssl3yIrIGaXcjIHkO12BjWyX
 Y1d7Y3p/xQ5VT2E4V4MSJvkC/VIL5HuYD8auNgdXBJn25tiKph8vUi1kLzKPDFRROCsPncucd81
 C0nVfHfm78rg==
X-Google-Smtp-Source: AGHT+IFiUqvhKyXssxODf56sPpsawKBgTyvVWB3fmHvBs7Av1O3jjd9DyvNm85A6C2wDwERnN6IIPA==
X-Received: by 2002:a17:907:7213:b0:b7c:e320:5244 with SMTP id
 a640c23a62f3a-b7d23a1c78fmr1237760466b.45.1765818126269; 
 Mon, 15 Dec 2025 09:02:06 -0800 (PST)
Received: from archlinux ([41.79.198.23]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b7cfa5d0b02sm1444009566b.63.2025.12.15.09.02.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Dec 2025 09:02:05 -0800 (PST)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: [RESEND PATCH] UEFI: Fix several memory leaks of UEFI handles
Date: Mon, 15 Dec 2025 16:59:46 +0000
Message-ID: <20251215165956.240152-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 15 Dec 2025 12:14:34 -0500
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
