Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73AF3C71136
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 01:59:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRi4d-0006vC-7l; Tue, 17 Jun 2025 21:58:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uRi4b-0006u7-7y
 for grub-devel@gnu.org; Tue, 17 Jun 2025 21:58:45 -0400
Received: from mail-io1-xd2f.google.com ([2607:f8b0:4864:20::d2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uRi4Z-0006Ih-2i
 for grub-devel@gnu.org; Tue, 17 Jun 2025 21:58:44 -0400
Received: by mail-io1-xd2f.google.com with SMTP id
 ca18e2360f4ac-87404493fd2so581659839f.3
 for <grub-devel@gnu.org>; Tue, 17 Jun 2025 18:58:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1750211921; x=1750816721; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Kv+AElNethbPp9vQxAfMoX9HMo5OUK/6iCL5OUOdshA=;
 b=Yq0gwkkE/91bXH5S+enN0uYe1oolz6S0AW0KLmWZL/yyriz43ysfkGvSSpDAFUCtqE
 KY0MDjVfqQ5LJwvCf3FbfkDkfPH0eTbR0EOb9PPpe6HJnwSVIia7ZCzBywR/bXBDK6Gs
 kYjXJSGeeKtKXz/xBy3ymPsK4jpOmGglb+SZqMAEuHYB/gVm/e1hP6AwKtgk166RDeXy
 kfk1XheKOLD/ScRsVUorZ8Aqh8x9j4InSR92N/7425hUuj9ryteT3uJtd8GPdTtf0tcT
 aHxPnd5kBOX/IBssx/hgnDuCIoyahhutc6otxia4QPYcmX7KQEiV0XvGdEW6KuNdzbET
 IEpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750211921; x=1750816721;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Kv+AElNethbPp9vQxAfMoX9HMo5OUK/6iCL5OUOdshA=;
 b=ssLiuWKAhGNMym4lMsoSQkBaKmQQWM7+xIN2H0UjC93wjOADv2mteK9sp+X2l45h6o
 8bR+M/PH/Dg3EllgkxBd0Z/F5ZnAM+J9CwVhieTvjVXO/NpgLRL+1IaEmgeAoibZqd/T
 PbZsEX8TdnprBek7nRLjnMBLBYOjwEQe2pwP4DODmXfOANdu+/GhBChUAHFlC4EG3d1w
 q+AiLfq3Vfcnf4C6F/NCUMQaY9stQhsGurvbf1k+Psl8XZeDyfX4VRdtTFDwxCwCz7aR
 tvv/T3qZw3gb+0euaHUQ5Q4NwMrihuyOmIvi7EZ14OriN+d9hpRjSmYOugTA8Rh9fnT7
 1bYQ==
X-Gm-Message-State: AOJu0YxEfxK3eNDzE3IoxGQ8zA6WkECVrnoTur87wk/sZ5FBij2fWnn8
 1r0A9/OPPk9Vab9APTw/ARlY0yvcYruLZ09FAuN/egzSvF6jDNwDJ3JW03Iu8z1B
X-Gm-Gg: ASbGncuqCEmlC+VtRnJlmJFNl/lAWtlMJANbjADFOFdapU5lRPrOU+MBVjcW7rdd8cu
 eW/FdoSqecYucgVkAw8K0N7MnSoHvFUY81HWHvR63mxF9r7KI2SjOowrOy1yqM0aG9XFZkqjz4P
 XmZBI9vzoVz6i3eM46bpp9Ec0mRbp8PsNlI3yO4b8XpDoP2inEprTP/bq6OTxiHpBvD0Pte+LIu
 zdfsNjmYL0VL2n1V4Bbti2uYbU5ERppbim1k23HJNqZysIqKY8hgR8F8LWnH38DSv/V3LMJDkH9
 3ZytbqBIhbcbp8mFgRz9Va2qu4AU1Xo3za2PAFYs70Otjw/jAfDpvlV3zHaIoi79USvlwmLtS3t
 Ig3rxB9dtbSwuF7TBNVKBuI5enNbqfnEsAzhnlj3F4iPoYto3mkBhs2IfQ/3HEg==
X-Google-Smtp-Source: AGHT+IFbhNgFr9cDgO6CkF5I2oXVqxy2ZNzWoZyz8ZW0NoeroPPQQt1QmkjUHa0okuUpSRvTOTEzvA==
X-Received: by 2002:a05:6602:2c89:b0:85c:96a5:dc2c with SMTP id
 ca18e2360f4ac-875dee15b42mr2038805639f.14.1750211921369; 
 Tue, 17 Jun 2025 18:58:41 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-50149b9da4bsm2464395173.34.2025.06.17.18.58.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Jun 2025 18:58:40 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, rudi@heitbaum.com, phcoder@gmail.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 1/2] gnulib: Add patch to allow GRUB w/GCC-15 compile
Date: Tue, 17 Jun 2025 20:58:25 -0500
Message-Id: <20250618015826.270234-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250618015826.270234-1-adhamilt@gmail.com>
References: <20250618015826.270234-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2f;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2f.google.com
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

UHVsbCBpbiBnbnVsaWIgZml4IHRvIGFsbG93IGJhc2U2NC5jIHRvIGNvbXBpbGUgdXNpbmcgR0ND
IDE1IG9yIG5ld2VyLgoKUHVsbGVkIGZyb206IEdOVUxJQiBjb21taXQgMjVkZjZkYzQyNTM0ODBh
MzQzZGRlMzM3NmNlNmZkOTljMzE2YTUzMgoKR0NDIDE1IGFkZHMgYSBuZXcgY29tcGlsZXIgd2Fy
bmluZyAiLVd1bnRlcm1pbmF0ZWQtc3RyaW5nLWluaXRpYWxpemF0aW9uIgp0aGF0IHdpbGwgdHJp
Z2dlciB3aGF0IGlzIGNvbnNpZGVyZWQgYSBmYWxzZS1wb3NpdGl2ZSBpbiBiYXNlNjQuYyBhcyB0
aGlzCmFycmF5IGlzIG5vdCB0cmVhdGVkIGFzIGEgc3RyaW5nIGJ1dCBhbiBhcnJheSBvZiBjaGFy
YWN0ZXJzIHNvIHRoZSBsYWNrCm9mIE5VTEwgc3RyaW5nIHRlcm1pbmF0b3IgaXMgZXhwZWN0ZWQu
CgpHQ0MgdGVhbSBoYXMgYWRkZWQgYWJpbGl0eSB0byBmbGFnIHN1Y2ggaW5zdGFuY2VzIG9mIGFy
cmF5cyB0aGF0IHRoZQpjb21waWxlciBtYXkgdGhpbmsgYXJlIHN0cmluZ3MgYXMgIm5vbnN0cmlu
ZyIgYXJyYXlzIHRvIGF2b2lkIHRoaXMKd2FybmluZzogX2F0dHJpYnV0ZV8oKG5vbnN0cmluZykp
LgoKRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NjQ3MAoKU2lnbmVkLW9m
Zi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogYm9vdHN0cmFw
LmNvbmYgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMyArKy0KIGdy
dWItY29yZS9saWIvZ251bGliLXBhdGNoZXMvZ2NjLTE1LWNvbXBpbGUtZml4LnBhdGNoIHwgMTEg
KysrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlv
bigtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvZ251bGliLXBhdGNoZXMvZ2Nj
LTE1LWNvbXBpbGUtZml4LnBhdGNoCgpkaWZmIC0tZ2l0IGEvYm9vdHN0cmFwLmNvbmYgYi9ib290
c3RyYXAuY29uZgppbmRleCA3Y2QzNzViYTkuLjQ2NTVjMjEyOCAxMDA2NDQKLS0tIGEvYm9vdHN0
cmFwLmNvbmYKKysrIGIvYm9vdHN0cmFwLmNvbmYKQEAgLTg2LDcgKzg2LDggQEAgYm9vdHN0cmFw
X3Bvc3RfaW1wb3J0X2hvb2sgKCkgewogICAjIGFkZCBuZXcgcGF0Y2hlcyBoZXJlLgogICBmb3Ig
cGF0Y2huYW1lIGluIGZpeC13aWR0aCBcCiAgICAgICBmaXgtcmVnY29tcC1yZXNvdXJjZS1sZWFr
IFwKLSAgICAgIGZpeC1yZWdleGVjLXJlc291cmNlLWxlYWs7IGRvCisgICAgICBmaXgtcmVnZXhl
Yy1yZXNvdXJjZS1sZWFrIFwKKyAgICAgIGdjYy0xNS1jb21waWxlLWZpeDsgZG8KICAgICBwYXRj
aCAtZCBncnViLWNvcmUvbGliL2dudWxpYiAtcDIgXAogICAgICAgIDwgImdydWItY29yZS9saWIv
Z251bGliLXBhdGNoZXMvJHBhdGNobmFtZS5wYXRjaCIKICAgZG9uZQpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9nY2MtMTUtY29tcGlsZS1maXgucGF0Y2ggYi9ncnVi
LWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2djYy0xNS1jb21waWxlLWZpeC5wYXRjaApuZXcgZmls
ZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjI4NzMzMmVhMAotLS0gL2Rldi9udWxsCisr
KyBiL2dydWItY29yZS9saWIvZ251bGliLXBhdGNoZXMvZ2NjLTE1LWNvbXBpbGUtZml4LnBhdGNo
CkBAIC0wLDAgKzEsMTEgQEAKKy0tLSBhL2xpYi9iYXNlNjQuYworKysrIGIvbGliL2Jhc2U2NC5j
CitAQCAtNjEsNyArNjEsNyBAQAorICAgcmV0dXJuIGNoOworIH0KKworLXN0YXRpYyBjb25zdCBj
aGFyIGI2NGNbNjRdID0KKytzdGF0aWMgY29uc3QgY2hhciBiNjRjWzY0XSBfR0xfQVRUUklCVVRF
X05PTlNUUklORyA9CisgICAiQUJDREVGR0hJSktMTU5PUFFSU1RVVldYWVphYmNkZWZnaGlqa2xt
bm9wcXJzdHV2d3h5ejAxMjM0NTY3ODkrLyI7CisKKyAvKiBCYXNlNjQgZW5jb2RlIElOIGFycmF5
IG9mIHNpemUgSU5MRU4gaW50byBPVVQgYXJyYXkuIE9VVCBuZWVkcwotLSAKMi4zOS41CgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
