Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C173C54ED0
	for <grub-devel@archiver.kernel.org>; Fri, 23 May 2025 10:46:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIPuQ-0004Dh-TY; Fri, 23 May 2025 06:45:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uIPuL-0004DW-Ab
 for grub-devel@gnu.org; Fri, 23 May 2025 06:45:47 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uIPuJ-0005sg-MC
 for grub-devel@gnu.org; Fri, 23 May 2025 06:45:45 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-ad5a11c2942so695814966b.3
 for <grub-devel@gnu.org>; Fri, 23 May 2025 03:45:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747997140; x=1748601940; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=iQ9oXnUv8QnCiD0sqVcl8SMsrh/xTPUB74F/yQD7d6Y=;
 b=X6SMteulBJDJ1eBzOqzPd7opkA2DmtW3yGFlE0n/es0FgmSQw4rEdIr9BKJHnUZunn
 qBzCZPWG7RyUB/ZDnppdsOnWmL/MjmGJ20GW8XgR6/qiD6+wBx2ewoRxs8wUhZsxaVzZ
 gdcqC7j8vkPhLMfszGolLIMuoA6LsF5DKGqoS/4ON7F+K3lWwNlLcddF/kIaFMzHPGcQ
 +12sAwP3MCRtnvVO+IiNJvXFUY0O7VY4LvbjoXEoRoPf6XiXeLFMV67vLf2ly1f4KJHY
 3XwDUujKK0gNoMDjwggo4PHuSd1Y1QcLpiJfcfco2t4773ozHTZz2kZCxB44PxS0Ser5
 P1fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747997140; x=1748601940;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=iQ9oXnUv8QnCiD0sqVcl8SMsrh/xTPUB74F/yQD7d6Y=;
 b=qaexJWH+E4U3Qg12BWoss2dYAFl+kn7SnDY6MXvYt7W+W46JLjRT+VZuZAzEGYLTHR
 NxPMnI6dwUOtI8WUb+JJxrzNq3TDyHfkS9Krf8mpO2S+SxagLnWZTguXLp/FL4fcwaPv
 UVFTsNBENO5nRqFekZIN/y+TcZCyINY6WaD+gyNNzu7JZbtTbXpZ3KZLiIAAzxgz5tRY
 0c3R/DjDWO2ALkh8bFAgmOOVZXb8t9aFSVj6fW7kP/oGve1U49vPGqY98tN0ZO7+dHFI
 7sxt1BF8dq+UGVLgm9yJ1M1LAyEgfZ11/CNzzccY4XOJjOkfRoJcqfDGUuEvGTiXd+iq
 y/BA==
X-Gm-Message-State: AOJu0YxUblHQZkYvve14+4QyYqrLT7FG95u4Ur4TfZkCt4j3WFgqxe3/
 GZ643EeJN0/MZMfnSs/g4VhaoYDTuTuK97AGdQYzSfWk7jDE6ju6vc2vKyAt5g==
X-Gm-Gg: ASbGncv+ZE0zhlsE10vaGvU6L56zaw8EQJqgtTzvzw8AbVn2pB5mdGF/ySsCCNE1zID
 wfHK/EiVTYP0J1tq5x69sGsA5h5+C+AqUF+Ot4VhoEsw1Xscoe3XzFP4iGDUvesx5pf1AUAvz3b
 zNMGGxRtCdUzOWC+Ctd9fE51XRWGq722e/m9eCwSrVrlrfnDGMOPbrHmQr4T9SIkC1kov98jAxH
 VE4WVUqV81IhfZKFmM1rWWe5cxnbCXHqBLKCPzDT8UQ0NAeLDRSp1+iwEMKnvEpw8iaWLsz+SRs
 e7vXCZyXO3T/6XzimmXw1Vk4FXCS6wmdy7/2H1Y0RgdDc6FSqAXp0+Pn2kBPtPjqpniuDCD+pvp
 F
X-Google-Smtp-Source: AGHT+IFg6hOpuepg01OhCkISET0L4YVWtkWo3XKYWPkX9sjRbPQKqNlyq8uTpCTj98HX2rvIgwg6Vw==
X-Received: by 2002:a17:906:4fd4:b0:ad1:a87d:3cd0 with SMTP id
 a640c23a62f3a-ad536bce621mr2621018766b.17.1747997140000; 
 Fri, 23 May 2025 03:45:40 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ad52d4cc7a8sm1222271566b.171.2025.05.23.03.45.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 23 May 2025 03:45:39 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: [PATCH] UEFI: Fix several memory leaks of UEFI handles
Date: Fri, 23 May 2025 10:44:54 +0000
Message-ID: <20250523104503.786-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x62a.google.com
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
