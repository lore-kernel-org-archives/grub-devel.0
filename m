Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF4CAC369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:11:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7yN-0006MT-GQ; Sat, 03 May 2025 04:11:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7yF-0006KE-7O
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:41 -0400
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7yD-0001NP-K5
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:38 -0400
Received: by mail-lf1-x133.google.com with SMTP id
 2adb3069b0e04-549b116321aso3436916e87.3
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259895; x=1746864695; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8S8HjnfeeXCirhENp6B3oir+xIUGYdDUbY052D0vlhQ=;
 b=CLPKL9P1z671Iv2AI3TW3GQT25z5iv67HjIPAO3IZpMN2FJQZGGWhjAT6SZF4/QBz6
 Opfxt1LREp/3eua3+QdzxkZruNEKqiepc67L3kHA9tO2D/oD1IfdEW/24Ek8OxwdPD94
 Hc9ZPSzmvOr899txvFSXputp0R7zrfs0FWn9COXIapUXsZJLqeNQ5L+oG7bSjqWDDiw7
 tFQAlb6YJJqHi5aBTiNcHiUUfE6LAak/BDOXjcAiq/S9Rvd1iU2WsxYah3pv+2i6ja1W
 r3OTCtvHoB1R1KW+4Bc+MFcih7wcneBDZAytRSWGEAn1iWXruk+InUbNSsbElnrJox4X
 sPpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259895; x=1746864695;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8S8HjnfeeXCirhENp6B3oir+xIUGYdDUbY052D0vlhQ=;
 b=QHDyTp1H8tvudIRu+3ea3HTEX7fsO6KGNFFJZgS3gVaW2Tp/wgngUATGaYeFZcKNs8
 dPvjsqu9egz+eKZ/9Ufe6FH1Llh2UylCjEi6M+gH7ZBx5eWIOYw2HVYMSrh9nA2H8DDK
 cWsy1tFOJTCAjAVC95PNot4xEW30r3WaUaK9iXNzpozyjhRHSOWygEzZ2kbxrCDuCYjq
 0lID8DDboOwimM7zwpeUPAMZTXRdfJtZIrST8rT9pNmhp2GG82Q9M8v2SogrBJON71IM
 DwqAXTKZBIc6nK+9NVogj8yN60BAVbeHd1tVNQ0dmayKQvRMO2glmoOF2KOsrnhmDPP0
 Hy3Q==
X-Gm-Message-State: AOJu0YwAjXOxXJ63ETtUgiLV3nP8Y+K/Vkwk1s7y5FkXUSJi09Gnd8TA
 +uzk830ysqNxt4d/4At5qpneg2x3PXA5nZh2G4L+EB+Anj9eOxfe1mG1Hw==
X-Gm-Gg: ASbGncuC4dfye9wOD7JFXy6idU6tM/xV+O2yBr2/lYNqy6341VDwEX8ozcuuHNtkALg
 M08yB+HpmhyiN9hgRjfb7JTj7ocI2x68sSQ85aXbVP4MBTGlGIpP0cLR5mqaQ1w7X6PV9ZVenhF
 voAZjIC1UAfUuhcnT0p8Tunl8LZ7rvX3SSKz69ix3np4wepAwx/N0qABgUsQWXu3p0hTr4UY+TL
 bkF3rEV8EWQA9rcgKqrAT5zXzsmDio+TmJyVdkS56Q8T6f4i/vbCAdk/GsIRx9Z0khvlUeWVNmg
 TwGIdRj8TcJ4TbG7HHPKIGAKH61anOEcSw==
X-Google-Smtp-Source: AGHT+IEsyxsiflSuIU0/mZzaoS53c85LT1FEpA9jJZucId9zS1vSMWdd7CR9EIsdJYIgj5xyQjByYQ==
X-Received: by 2002:a05:6512:15a8:b0:549:8f06:8225 with SMTP id
 2adb3069b0e04-54fa4fa11fdmr97016e87.53.1746259895164; 
 Sat, 03 May 2025 01:11:35 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94bf082sm686646e87.58.2025.05.03.01.11.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:34 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 7/9] mkrescue: Fix compilation under cygwin.
Date: Sat,  3 May 2025 08:06:55 +0000
Message-ID: <20250503081104.13555-8-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::133;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x133.google.com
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

Q3lnd2luIGlzIGFuIGludGVyZXN0aW5nIGNhc2Ugd2hlcmUgZ3J1Yl91dGlsX2ZkX3N5bmMKbmVl
ZHMgYSBoYW5kbGUgYnV0IGZpbGVubyByZXR1cm5zIGFuIGZkLiBKdXN0IHVzZQpmc3luYyBkaXJl
Y3RseSBpbiB0aGlzIGNhc2UKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBo
Y29kZXJAZ21haWwuY29tPgotLS0KIHV0aWwvZ3J1Yi1ta3Jlc2N1ZS5jIHwgNCArKysrCiAxIGZp
bGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1rcmVz
Y3VlLmMgYi91dGlsL2dydWItbWtyZXNjdWUuYwppbmRleCA2ZGM3MWE4YTEuLjcyY2M2OTNmMiAx
MDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rcmVzY3VlLmMKKysrIGIvdXRpbC9ncnViLW1rcmVzY3Vl
LmMKQEAgLTY3MCw3ICs2NzAsMTEgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAkJ
CQkJCSAiaTM4Ni1wYyIsIDApOwogCSAgICAgIHN6ID0gZnRlbGxvIChzYSk7CiAJICAgICAgZmZs
dXNoIChzYSk7CisjaWZkZWYgX19DWUdXSU5fXworCSAgICAgIGZzeW5jIChmaWxlbm8gKHNhKSk7
CisjZWxzZQogCSAgICAgIGdydWJfdXRpbF9mZF9zeW5jIChmaWxlbm8gKHNhKSk7CisjZW5kaWYK
IAkgICAgICBmY2xvc2UgKHNhKTsKIAogCSAgICAgIGlmIChzeiA+IDMyNzY4KQotLSAKMi40OS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
