Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CDEF6C369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:02:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7pT-0007Ph-LM; Sat, 03 May 2025 04:02:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7pP-00079O-V5
 for grub-devel@gnu.org; Sat, 03 May 2025 04:02:32 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7pN-0007D9-Ra
 for grub-devel@gnu.org; Sat, 03 May 2025 04:02:31 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-54993c68ba0so3492846e87.2
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:02:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259344; x=1746864144; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=kSHV28EHg75MOG+Iyh8YcxzReOUqm6w8ZmiXzxv97V4=;
 b=MS/aY/Zjgq6gzy69g86iXdxVuyWvIDi3mbG2qvTzYQltk9mGtnrnQgeNziy7jAbKAM
 atB9bnmo7Gc/GMLWxd7Ui84xVCbM1ckHPnK9Jsz2YicIIU9274PJo7kILw30vZHdBWRw
 GAC7ymNefcmQDpvOUjxWSJ41IUZS95OgG59JClzDsiEd7BE+w5rjeglA7LvOgLDmkxsN
 9Sq2KfHGSmTqIV5TM1iNUksxJ0/7INU5AZpa/DFmTGg+ZSH9LSSyRgxyWfWwBEJLdhCG
 qkVbre/ASwdakWRHYPQhEsbHU3rmiJiwusqc8/wgeqhDJHfW09fUyKOpAfMu5GL4TzS8
 G3tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259344; x=1746864144;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=kSHV28EHg75MOG+Iyh8YcxzReOUqm6w8ZmiXzxv97V4=;
 b=ortR/C5hwBxZsdObn7giiBP8DDKcByWPI8Jctg4Y2pmZ5i9DnD6U+XzoHQUhGo+C4T
 iHdTf3hj23rG+jC/GVQndKHk1EZJBiZdOm9XXwpfoQcx73wDtJl9JwitIY1uGZ0d3G/I
 MV5N392sCGIz8Kar3lJm3Tu6DTl8CY37WKBDJMdzQ7QMMmzHafY803Aai2MZaBTrltyf
 DZI3/+OrIKIai4EqduKtqD68WKdcT5fnorkF0aRfFQlmcbMeFejE9Gx1fY+zzCwPa2R3
 nWbEC04h9E96uNgWJlUjOMEAdAeenTOKXf/Al13g7O486VqYFjgqfZDPJ3cG7IHw3uTg
 kqFA==
X-Gm-Message-State: AOJu0YxYJR3X9pxrzLxPFa1wnzknUW2hyNVnqYDIRG/ldkJyaPKf3bo8
 bQLD7bjMJlTkmU8t4eeprUKb3orJMrvY3j1Qj794sGp3E5IDzK361jrV4w==
X-Gm-Gg: ASbGncusQWCCGeMHXDiCKqhh5Mnh+aLSiAFLZhkP0HoGnZGx0ArQRpElLKb796JZ1Z7
 23OVt4SzRFTMOE9KvZ807IJWzPtsAf5T1h87oW1dEp6NtElNlSlIGRo1BUsDeoT3zvSOfogXbId
 sd84/I9dpmnX6w+W9ihRwaa4EZdjG13yRVt4Umri5MVtp8QfnWZq70qOHPFOh/F0VeyUd006MOQ
 BPrA+BEsx/32W0zqHL64Y5uxGIjgQSjypmh4oGIWxpUiCQYf3EWGtAY0zL8+9ewBOunFmIK1oxU
 ZOgg79jYrFrBSc0WJZ+tnjlRDVuWC4s3bA==
X-Google-Smtp-Source: AGHT+IElbLPCUFagbTriR7oa3PgbXo5no0K/M3gsPHKAr85+HlrwcGeX817UF4D+A4YV9qoof6Xplg==
X-Received: by 2002:a05:6512:224c:b0:549:6451:7ea0 with SMTP id
 2adb3069b0e04-54eac2013b2mr1638000e87.19.1746259343884; 
 Sat, 03 May 2025 01:02:23 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94ee427sm686342e87.112.2025.05.03.01.02.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:02:23 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] ntfs: Fix attribute validation check
Date: Sat,  3 May 2025 08:02:07 +0000
Message-ID: <20250503080217.12785-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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

V2l0aG91dCB0aGlzIGZpeCBHUlVCIGRvZXNuJ3Qgc2VlIG1vc3Qgb2YgdGhlIGZpbGVzCm9uIE5U
RlMgcGFydGl0aW9uLgoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2Rl
ckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL250ZnMuYyB8IDIgKy0KIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9mcy9udGZzLmMgYi9ncnViLWNvcmUvZnMvbnRmcy5jCmluZGV4IGIzMTE3YmY5Mi4uMzkzYTc2
M2VlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvbnRmcy5jCisrKyBiL2dydWItY29yZS9mcy9u
dGZzLmMKQEAgLTE3NSw3ICsxNzUsNyBAQCB2YWxpZGF0ZV9hdHRyaWJ1dGUgKGdydWJfdWludDhf
dCAqYXR0ciwgdm9pZCAqZW5kKQogCSAgICogdGhlIG1pbmltdW0gc2l6ZS4KIAkgICAqLwogCSAg
bWluX3NpemUgKz0gKGF0dHJbY3Vycl0gJiAweDcpICsgKChhdHRyW2N1cnJdID4+IDQpICYgMHg3
KTsKLQkgIGN1cnIgKz0gbWluX3NpemU7CisJICBjdXJyID0gbWluX3NpemU7CiAJICBtaW5fc2l6
ZSsrOwogCSAgaWYgKG1pbl9zaXplID4gYXR0cl9zaXplKQogCSAgICBnb3RvIGZhaWw7Ci0tIAoy
LjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
