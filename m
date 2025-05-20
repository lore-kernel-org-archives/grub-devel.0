Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B043EC2D0CD
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 02:04:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHCKM-0006gG-7z; Mon, 19 May 2025 22:03:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHCKL-0006fq-1s
 for grub-devel@gnu.org; Mon, 19 May 2025 22:03:33 -0400
Received: from mail-il1-x12d.google.com ([2607:f8b0:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHCKJ-00068M-AK
 for grub-devel@gnu.org; Mon, 19 May 2025 22:03:32 -0400
Received: by mail-il1-x12d.google.com with SMTP id
 e9e14a558f8ab-3dc73b1bd7aso6887675ab.1
 for <grub-devel@gnu.org>; Mon, 19 May 2025 19:03:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747706609; x=1748311409; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+Eu1HS4/gIptWIRfhm7pN3jAtVKMTZ7evzK6y9ZoH90=;
 b=MjOAlPqvCYwvwtFOOkiSMZo5g17qTa4KUpLxm2Yk7jlNqqRKpY6a2k/e5AI3dEFjCk
 esDTbMXwyT8Co02D4hcj6Iti36tMzQ9zP/Q72o2uJxVGdhE2SuFAi7oUSJstqSRlvvPd
 wdNrwehgZ3nKC2mgdQDRKJxejHXx4VX6wU1pv4zwOllQGqpMbe4kL14Mn5/+rR8pdIg2
 HPcjh8l7Kz7OEMr8k3r5FEGAQD5wOyzv8TtopnfUKyxFNsNRWyQ30aSedfpuJdM/IdjR
 /PuiHdq6kJr0ljUtRORXGF/SpH+2C/zBLACAn+GjtWasYkQtR90x3cHODm2m/UZrifBW
 r+6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747706609; x=1748311409;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+Eu1HS4/gIptWIRfhm7pN3jAtVKMTZ7evzK6y9ZoH90=;
 b=QTxwmtFNPULVA5T9faKqf70odlSvGOETeHgMS+riGm6yS4uMca43M/v1E7/OsNjraw
 OmlqJ4ACqs0wJVlX/0CHEEjsNWmTcxb4t6jDPiMg5iY1f7XhXPOIEBXmuvpM4Q/8IkBO
 8sAKLkfp7cnrv4sfWYTa8iyYWFIlIJY3/JFLYW/E69dFLXu90tOcx+FSGCNV6OWaJFRg
 /kvuX41dR5ycDCJdX0KKJVe24vJu5HlZm+ebcHQMnN4xbSyOsDWFkVtdZPiZEvurHhLk
 Cos8udFT8q8shFmjD5BZUwbiO20zJP5+wu2Jy5mzou6gXuxZKI+559n5Regfix/Eqffu
 5YwA==
X-Gm-Message-State: AOJu0YyslA9JYHjKHRGNTf7uzt8lFYmoCNmq1nI8XmHc819+KgGlTaEW
 X52RxY5E1hzO+VlkQgA/tcKuiCs7cQRE6m2RgkfwwaNhsr4yi4x1Xtlhf17jOujf
X-Gm-Gg: ASbGncv8OMTX0ZkmJhajVM0f5a7yw6Ubn5K3ClHfMXTQI85sotJlS7gQuBlAahKzaoO
 n4gjxcc1dfKxfe2i4yjfXITx+pOxX3KnJgTFIQiICRN4O7Q0WwGycRFI+nLQ0vNGgSVn25oy+s9
 JU9tmw1YImaIdxQXwLvQaGEuY89ljNXhkcQOWgrfgvnfZqC0qkquvn94VLa5HcYyYv5RAROegrR
 OZeWjfgh7GLu+NvWBl1Kgr8oRsAM1WhH7unpOGpkr0jvTloDsHqsrvtMyL2XvbS3pti/So6peYG
 RJ6b4YJfK4r5iSBB8K9e/POHAUC3kUXYQHGLEVf1HImZNCDrna3ZfvnlXbn1YYY/jmnc4otZiRj
 h+QcUpzs+71k3IW7gy3aR7Yq38enkFinxF0K1TAXaDf3OjYA6H3xVjRl8D0lFkQ==
X-Google-Smtp-Source: AGHT+IG2dbQ8btxq8nn8liCs54ikvyIJ3vLmMWKVrVQVcp0lQLoPLcS6aSR14hY45QWH0WFMx/0w2A==
X-Received: by 2002:a05:6e02:4:b0:3dc:7c13:bd56 with SMTP id
 e9e14a558f8ab-3dc7c13c0b4mr5999285ab.6.1747706609147; 
 Mon, 19 May 2025 19:03:29 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3db84449204sm22324065ab.69.2025.05.19.19.03.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 May 2025 19:03:28 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 1/4] fs/ntfs: Correct regression with run list calculation
Date: Mon, 19 May 2025 21:03:15 -0500
Message-Id: <20250520020318.24602-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250520020318.24602-1-adhamilt@gmail.com>
References: <20250520020318.24602-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12d;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12d.google.com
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

Q29ycmVjdCBudGZzX3Rlc3QgdGVzdCBmYWlsdXJlcyBhcm91bmQgYXR0ZW1wdGluZyB0byB2YWxp
ZGF0ZSBhdHRyaWJ1dGUKcnVuIGxpc3QgdmFsdWVzLiBUaGUgY2FsY3VsYXRpb24gd2FzIGluY29y
cmVjdCBmb3IgdGhlICdjdXJyJyB2YXJpYWJsZS4KV2l0aCBwcmV2aW91cyBjYWxjdWxhdGlvbiwg
c29tZSBmaWxlIHN5c3RlbXMgd291bGQgZmFpbCB2YWxpZGF0aW9uCmRlc3BpdGUgYmVpbmcgd2Vs
bC1mb3JtZWQgYW5kIHZhbGlkLiBUaGlzIHdhcyBjYXVzZWQgYnkgaW5jcmVtZW50aW5nCidjdXJy
JyBieSBtaW5fc2l6ZSB3aGljaCBpbmNsdWRlZCBib3RoIHRoZSAoYWxyZWFkeSBhY2NvdW50ZWQg
Zm9yKQptaW5fc2l6ZSBhcyB3ZWxsIGFzIHRoZSBzaXplIG9mIHRoZSBydW4gbGlzdC4gQ29ycmVj
dCBieSBtYWtpbmcgYSBuZXcKdmFyaWFibGUgJ3J1bl9zaXplJyB0byBkZW5vdGUgdGhlIGN1cnJl
bnQgcnVuIGxpc3Qgc2l6ZSB0byBpbmNyZW1lbnQKYm90aCAnY3VycicgYW5kICdtaW5fc2l6ZScg
c2VwYXJhdGVseS4KCkZpeGVzOiAwNjdiNmQyMjUgKGZzL250ZnM6IEltcGxlbWVudCBhdHRyaWJ1
dGUgdmVyaWZpY2F0aW9uKQoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWls
dEBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL250ZnMuYyB8IDcgKysrKystLQogMSBmaWxl
IGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZnMvbnRmcy5jIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwppbmRleCBiMzExN2JmOTIu
LjNlYjcwMTExYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL250ZnMuYworKysgYi9ncnViLWNv
cmUvZnMvbnRmcy5jCkBAIC04Myw2ICs4Myw3IEBAIHZhbGlkYXRlX2F0dHJpYnV0ZSAoZ3J1Yl91
aW50OF90ICphdHRyLCB2b2lkICplbmQpCiB7CiAgIGdydWJfc2l6ZV90IGF0dHJfc2l6ZSA9IDA7
CiAgIGdydWJfc2l6ZV90IG1pbl9zaXplID0gMDsKKyAgZ3J1Yl9zaXplX3QgcnVuX3NpemUgPSAw
OwogICBncnViX3NpemVfdCBzcGFyZSA9IChncnViX3VpbnQ4X3QgKikgZW5kIC0gYXR0cjsKICAg
LyoKICAgICogSnVzdCB1c2VkIGFzIGEgdGVtcG9yYXJ5IHZhcmlhYmxlIHRvIHRyeSBhbmQgZGVh
bCB3aXRoIGNhc2VzIHdoZXJlIHNvbWVvbmUKQEAgLTE3NCw4ICsxNzUsMTAgQEAgdmFsaWRhdGVf
YXR0cmlidXRlIChncnViX3VpbnQ4X3QgKmF0dHIsIHZvaWQgKmVuZCkKIAkgICAqIFRoZXNlIGRp
cmVjdGx5IGZvbGxvdyB0aGUgaGVhZGVyIGJ5dGUsIHNvIHdlIHVzZSB0aGVtIHRvIHVwZGF0ZQog
CSAgICogdGhlIG1pbmltdW0gc2l6ZS4KIAkgICAqLwotCSAgbWluX3NpemUgKz0gKGF0dHJbY3Vy
cl0gJiAweDcpICsgKChhdHRyW2N1cnJdID4+IDQpICYgMHg3KTsKLQkgIGN1cnIgKz0gbWluX3Np
emU7CisJICBydW5fc2l6ZSA9IChhdHRyW2N1cnJdICYgMHg3KSArICgoYXR0cltjdXJyXSA+PiA0
KSAmIDB4Nyk7CisJICBjdXJyICs9IHJ1bl9zaXplOworCSAgY3VycisrOworCSAgbWluX3NpemUg
Kz0gcnVuX3NpemU7CiAJICBtaW5fc2l6ZSsrOwogCSAgaWYgKG1pbl9zaXplID4gYXR0cl9zaXpl
KQogCSAgICBnb3RvIGZhaWw7Ci0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
